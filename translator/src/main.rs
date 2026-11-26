mod commands;
use commands::*;
use std::collections::HashMap;
use std::fs;
use std::io::BufRead;
use std::io::BufReader;
use std::io::Read;
use std::io::Write;
use std::path::Path;
use std::sync::atomic;
use std::sync::atomic::AtomicU16;
use std::sync::atomic::Ordering::Relaxed;

use crate::SegmentType::ARG;
use crate::SegmentType::CONSTANT;
use crate::SegmentType::LCL;
use crate::SegmentType::POINTER;
use crate::SegmentType::STATIC;
use crate::SegmentType::TEMP;
use crate::SegmentType::THAT;
use crate::SegmentType::THIS;

enum SegmentType {
    SP,  // Need to to sp first
    LCL, // Need to go lcl first
    ARG,
    THIS,
    THAT,
    TEMP,    // Always 5-12
    POINTER, // Always 3-4
    STATIC,  // Always 16-255
    CONSTANT,
}

const POINTER_ADDR: u16 = 3;
const POINTER_MAX_ADDR: u16 = 4;
const TEMP_ADDR: u16 = 5;
const TEMP_MAX_ADDR: u16 = 12;
const STATIC_ADDR: u16 = 16;
const STATIC_MAX_ADDR: u16 = 255;

fn get_segment_addr(preserve_d: bool, segment_type: &SegmentType, index: u16) -> String {
    if matches!(segment_type, SegmentType::TEMP) {
        let addr = TEMP_ADDR + index;
        if addr > TEMP_MAX_ADDR {
            panic!("Temp index out of range")
        }
        return format!(
            "
@{addr}
"
        )
        .to_string();
    } else if matches!(segment_type, SegmentType::POINTER) {
        let addr = POINTER_ADDR + index;
        if addr > POINTER_MAX_ADDR {
            panic!("Pointer index out of range")
        }
        return format!(
            "
@{addr}
"
        )
        .to_string();
    } else if matches!(segment_type, SegmentType::STATIC) {
        let addr = STATIC_ADDR + index;
        if addr > STATIC_MAX_ADDR {
            panic!("STATIC index out of range")
        }
        return format!(
            "
@{addr}
"
        )
        .to_string();
    }

    let mut res: String = match preserve_d {
        true => "
@R13
M=D
"
        .to_string(),
        false => "".to_string(),
    };
    res += &match segment_type {
        SegmentType::SP => panic!("Pushing to SP"),
        SegmentType::LCL => format!(
            "
@{index}
D=A
@LCL
D=D+M
"
        ),
        SegmentType::ARG => format!(
            "
@{index}
D=A
@ARG
D=D+M
"
        ),
        SegmentType::THIS => format!(
            "
@{index}
D=A
@THIS
D=D+M
"
        ),
        SegmentType::THAT => format!(
            "
@{index}
D=A
@THAT
D=D+M
"
        ),
        _ => {
            panic!("Impossible. No segment types matched")
        }
    };

    res += &match preserve_d {
        true => "
@R14
M=D
@R13
D=M
@R14
A=M
"
        .to_string(),
        false => "
A=D
"
        .to_string(),
    };
    return res;
}

fn parse_push(line: &str) -> String {
    //   "@seg+i
    //   D=M

    // // Store at sp
    // @SP
    // M=M+1
    // A=M-1
    // M=D
    // "
    let parts: Vec<&str> = line.split(" ").collect();
    let segment_type = match parts[1] {
        "local" => LCL,
        "argument" => ARG,
        "this" => THIS,
        "that" => THAT,
        "temp" => TEMP,
        "static" => STATIC,
        "constant" => CONSTANT,
        "pointer" => POINTER,
        _ => panic!("Segment type does not match"),
    };

    let index = parts[2].parse::<u16>().expect("to parse to u16");

    if matches!(segment_type, CONSTANT) {
        return CONST_PUSH.replace("{index}", &index.to_string());
    }

    let mut res = get_segment_addr(false, &segment_type, index);
    res += "D=M\n";
    res += &get_segment_addr(false, &segment_type, index);

    let get_seg_addr = get_segment_addr(
        false,
        &segment_type,
        parts[2].parse::<u16>().expect("to parse to u16"),
    );
    return PUSH.replace("{getSegAddr}", &get_seg_addr);
}

fn parse_pop(line: &str) -> String {
    let parts: Vec<&str> = line.split(" ").collect();
    let segment_type = match parts[1] {
        "local" => LCL,
        "argument" => ARG,
        "this" => THIS,
        "that" => THAT,
        "temp" => TEMP,
        "static" => STATIC,
        "constant" => panic!("Popping to constant segment"),
        "pointer" => POINTER,
        _ => panic!("Segment type does not match"),
    };

    println!("({:?})", parts);
    let get_seg_addr = get_segment_addr(
        true,
        &segment_type,
        parts[2].parse::<u16>().expect("to parse to u16"),
    );
    return POP.replace("{getSegAddrPreserved}", &get_seg_addr);
}

const LABEL_ACCESS_TEMPLATE: &str = "@i{label_index}
";
const LABEL_CREATE_TEMPLATE: &str = "(i{label_index})
";

fn get_label_access_cmd(label_index: &u16) -> String {
    return LABEL_ACCESS_TEMPLATE.replace("{label_index}", &label_index.to_string());
}

fn get_label_create_cmd(label_index: &u16) -> String {
    return LABEL_CREATE_TEMPLATE.replace("{label_index}", &label_index.to_string());
}

fn cmd_to_label_name(s: &str) -> String {
    return s.split(" ").collect::<Vec<&str>>()[1].to_string();
}

fn get_next_labelindex() -> u16 {
    static LABEL_INDEX: AtomicU16 = atomic::AtomicU16::new(0);
    return LABEL_INDEX.fetch_add(1, Relaxed);
}

fn write_label(s: &str, label_to_labelindex: &mut HashMap<String, u16>) -> String {
    let label_name = cmd_to_label_name(s);

    let label_index: u16;
    if label_to_labelindex.contains_key(&label_name) {
        label_index = label_to_labelindex
            .get(&label_name)
            .expect("to find key")
            .clone();
    } else {
        label_index = get_next_labelindex();
        label_to_labelindex.insert(label_name.to_string(), label_index);
    }

    return get_label_create_cmd(&label_index);
}

fn write_goto(s: &str, label_to_labelindex: &mut HashMap<String, u16>) -> String {
    let label_name = cmd_to_label_name(s);
    let label_index: u16;

    if label_to_labelindex.contains_key(&label_name) {
        label_index = label_to_labelindex
            .get(&label_name)
            .expect("to find key")
            .clone();
    } else {
        label_index = get_next_labelindex();
        label_to_labelindex.insert(label_name.to_string(), label_index);
    }
    let access_cmd = get_label_access_cmd(&label_index);
    return format!(
        "{access_cmd}
    0;JMP
    "
    );
}

fn write_if_goto(s: &str, label_to_labelindex: &mut HashMap<String, u16>) -> String {
    let label_name = cmd_to_label_name(s);
    let label_index: u16;
    if label_to_labelindex.contains_key(&label_name) {
        label_index = label_to_labelindex
            .get(&label_name)
            .expect("to find key")
            .clone();
    } else {
        label_index = get_next_labelindex();
        label_to_labelindex.insert(label_name.to_string(), label_index);
    }
    let access_asm = get_label_access_cmd(&label_index);
    let asm = format!(
        "
@SP
M=M-1
A=M
D=M
{access_asm}
D;JNE
"
    );
    return asm;
}

fn write_function(s: &str, label_to_labelindex: &mut HashMap<String, u16>) -> String {
    // function name 2
    let mut asm = String::new();
    let parts = s.split(" ").collect::<Vec<&str>>();
    let function_name = parts[1];
    let n_locals = parts[2].parse::<u16>().expect("to parse to u16");
    let label_index: u16;
    if label_to_labelindex.contains_key(function_name) {
        label_index = label_to_labelindex
            .get(function_name)
            .expect("To get the labelindex")
            .clone();
    } else {
        label_index = get_next_labelindex();
        label_to_labelindex.insert(function_name.to_string(), label_index);
    }
    asm += get_label_create_cmd(&label_index).as_str();

    asm += format!(
        "
    @SP
    D=M
    @LCL
    M=D

    @{n_locals}
    D=A
    @SP
    M=D+M

    @LCL
    A=M-1
    "
    )
    .as_str();
    for _ in 0..n_locals {
        asm += "A=A+1
M=0
    ";
    }

    return asm;
}

fn write_call(s: &str, label_to_labelindex: &mut HashMap<String, u16>) -> String {
    let mut asm = String::new();
    let parts = s.split(" ").collect::<Vec<&str>>();
    let function_name = parts[1];
    let function_label_index: u16;
    if label_to_labelindex.contains_key(function_name) {
        function_label_index = label_to_labelindex
            .get(function_name)
            .expect("To get the labelindex")
            .clone();
    } else {
        function_label_index = get_next_labelindex();
        label_to_labelindex.insert(function_name.to_string(), function_label_index);
    }
    let n_args = parts[2].parse::<u16>().expect("to parse to u16");
    let access_function_asm = get_label_access_cmd(&function_label_index);
    let return_label_index = &get_next_labelindex();
    let ret_label_create = get_label_create_cmd(return_label_index);
    let ret_label_access = get_label_access_cmd(return_label_index);
    return format!(
        "
    //arg <- sp right now
    //arg
    //ret addr
    //saved lcl
    //saved arg
    //saved this
    //saved that
    //lcl
    //lcl
    //sp

    // ARG=SP
    //SP=arg+nargs
    //SP = retaddr
    //SP+1=LCL
    //SP+2=ARG
    //SP+3=this
    //SP+4=THAT
    //sp=sp+5
    
    // TEMP FOR LATER R14=SP
    @{n_args}
    D=A
    @SP
    D=M-D
    @R14
    M=D
    
    //*SP = retaddr
    {ret_label_access}
    D=A
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    //*SP=LCL
    @LCL
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=ARG
    @ARG
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=this
    @THIS
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=THAT
    @THAT
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1 
    
    // Arg = temp at R14
    @R14
    D=M
    @ARG
    M=D
    {access_function_asm}
    0;JMP
    {ret_label_create}

"
    );
}

fn write_return() -> String {
    // function name 2
    return "
    //arg
    //arg
    //ret addr
    //saved lcl
    //saved arg
    //saved this
    //saved that
    //lcl
    //lcl
    //sp
    
    // arg = ret value
    @SP
    A=M-1
    D=M
    @ARG
    A=M
    M=D

    //sp = *arg+1
    @ARG
    D=M+1
    @SP
    M=D

    @5008
    //arg = saved arg
    @3
    D=A
    @LCL
    A=M-D
    D=M
    @ARG
    M=D+1

    //this = saved this
    @2
    D=A
    @LCL
    A=M-D
    D=M
    @THIS
    M=D

    //that = saved that
    D=1
    @LCL
    A=M-D
    D=M
    @THAT
    M=D

    // local = saved lcl
    // Save ret address in R13
    @5
    D=A
    @LCL
    A=M-D
    D=M

    @R13
    M=D

    // Change lcl address to the initial
    @4
    D=A
    @LCL
    A=M-D
    D=M
    @LCL
    M=D

    @R13
    A=M
    0;JMP
    "
    .to_string();
}

fn get_path_contents(path: &Path) -> String {
    if !Path::is_dir(path) {
        return fs::read_to_string(path).expect("To read successfully");
    }
    let mut res = String::new();
    for file in fs::read_dir(path).expect("To read") {
        let fpath = file.expect("To be okay").path();
        if !fpath.extension().is_some_and(|ext| ext =="vm") {
            println!("{} does not end in .vm", fpath.into_string().expect(""));
            continue;
        }
        res += fs::read_to_string(fpath).expect("To read").as_str();
        res += "\n"
    }
    return res;
}

fn main() {
    let mut label_to_labelindex: HashMap<String, u16> = HashMap::new();
    let path_arg = std::env::args().collect::<Vec<String>>()[1].clone();
    let path = Path::new(&path_arg);

    let file_name_without_ext = path
        .file_name()
        .expect("to get file name")
        .to_str()
        .expect("to get str")
        .split(".")
        .collect::<Vec<&str>>()[0];
    let parent_dir;
    if path.is_dir() {
        parent_dir = path
    } else {
        parent_dir = path.parent().expect("To give parent");
    }
    let mut out_file =
        fs::File::create(parent_dir.join(file_name_without_ext.to_string() + ".asm"))
            .expect("To create out_file");
    let code = get_path_contents(path);
    println!("code: {}", code);
    for l in code.split("\n") {
        // Preprocessing
        let mut s = l.split("//").collect::<Vec<&str>>()[0];
        s = s.trim();
        if s.len() == 0 {
            continue;
        }
        let temp: String;
        let add = match s {
            // Arithemeti/Logical
            "add" => ADD,
            "sub" => SUB,
            "neg" => NEG,
            "eq" => &EQ.replace("{index}", &get_next_labelindex().to_string()),
            "gt" => &GT.replace("{index}", &get_next_labelindex().to_string()),
            "lt" => &LT.replace("{index}", &get_next_labelindex().to_string()),
            "and" => AND,
            "or" => OR,
            "not" => NOT,

            // Memory access
            s if s.starts_with("push") => &parse_push(s),
            s if s.starts_with("pop") => &parse_pop(s),

            // Control flow
            s if s.starts_with("label") => {
                temp = write_label(&s, &mut label_to_labelindex);
                temp.as_str()
            }
            s if s.starts_with("goto") => {
                temp = write_goto(&s, &mut label_to_labelindex);
                temp.as_str()
            }
            s if s.starts_with("if-goto") => {
                temp = write_if_goto(&s, &mut label_to_labelindex);
                temp.as_str()
            }

            // Functions
            s if s.starts_with("function") => {
                temp = write_function(&s, &mut label_to_labelindex);
                temp.as_str()
            }
            s if s.starts_with("return") => {
                temp = write_return();
                temp.as_str()
            }
            s if s.starts_with("call") => {
                temp = write_call(&s, &mut label_to_labelindex);
                temp.as_str()
            }
            _ => panic!("{} {}", s, " Does not match any type"),
        };
        println!("Translate:\n {}\n\nTo:{}\n\n", l, add);
        out_file.write(b"//").expect("write successfully");
        out_file.write(s.as_bytes()).expect("write successfully");
        out_file.write(b"\n").expect("write successfully");
        out_file.write(add.as_bytes()).expect("write successfully");
    }
}
