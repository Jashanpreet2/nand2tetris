mod types;
mod tokenizer;
mod compilationengine;
use std::{env, fs, io::Write, path::Path};

use quick_xml::escape::escape;
use regex::Regex;

use crate::tokenizer::Tokenizer;
fn main() {
    let in_file_path_str = &env::args().collect::<Vec<String>>()[1];
    let in_file_path = Path::new(in_file_path_str);
    let parent_dir = in_file_path.parent().unwrap();
    let file_name = in_file_path.file_stem().unwrap();

    let mut tokenizer_output_file =
        fs::File::create(parent_dir.join(file_name.to_str().unwrap().to_string() + "Tmy.xml"))
            .unwrap();

    let tokenizer = Tokenizer::new(&in_file_path);
    // let captures = re.captures("42AVD").unwrap();
    // let invalid = captures.get(6);
    // if invalid != None {
    //     panic!("Invalid token found: {:?}", invalid.unwrap())
    // }
    tokenizer_output_file.write(tokenizer.get_xml().as_bytes()).unwrap();
}

// fn main() { 
//     let PAT = "(?<whiteSpace>\\s)";
//     let RE = Regex::new(PAT).unwrap();
//     for m in RE.captures_iter("\r\r\r") {
//         if m.name("whiteSpace") != None {
//             let s = m.get_match();
//             println!("Found whitespace: {:?}", s);
//         } else {
//             let s = m.get_match();
//             println!("Found non whitespace: {:?}", s);
//         }
//     }
// }