mod compilationengine;
mod tokenizer;
mod types;
use std::{
    env, fs,
    io::Write,
    path::{Path, PathBuf},
};

use crate::{compilationengine::CompilationEngine, tokenizer::Tokenizer};
fn main() {
    let path_arg = PathBuf::from(&env::args().collect::<Vec<String>>()[1]);
    let mut fpaths: Vec<PathBuf> = vec![];
    if Path::is_file(&path_arg) {
        fpaths.push(path_arg);
    } else {
        for fpath in fs::read_dir(path_arg).unwrap() {
            let fpath = fpath.unwrap().path();
            if fpath.extension().is_some_and(|ext| ext == "jack") {
                fpaths.push(fpath);
            }
        }
    }

    for fpath in fpaths {
        println!("Compiling {:?}", fpath);
        let parent_dir = fpath.parent().unwrap();
        let file_name = fpath.file_stem().unwrap();

        let mut tokenizer_output_file =
            fs::File::create(parent_dir.join(file_name.to_str().unwrap().to_string() + "T.xml"))
                .unwrap();
        let mut analyzer_output_file =
            fs::File::create(parent_dir.join(file_name.to_str().unwrap().to_string() + ".xml"))
                .unwrap();

        let tokenizer = Tokenizer::new(&fpath);
        tokenizer_output_file
            .write(tokenizer.get_xml().as_bytes())
            .unwrap();

        let mut compilationengine = CompilationEngine::new(tokenizer);
        let compiled = compilationengine.compile();
        for mut line in compiled.lines() {
            line = line.trim();
            if line.len() > 0 {
                analyzer_output_file.write(line.as_bytes()).unwrap();
                analyzer_output_file.write(b"\n").unwrap();
            }
        }
    }
}
