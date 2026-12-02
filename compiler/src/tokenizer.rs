use quick_xml::escape::escape;
use std::fs;
use std::path::Path;

use crate::types::Token;
use crate::types::TokenType::*;
use regex::Regex;

const PAT: &str = "(?:\
(?<comment>(?://.*)|(?s:/\\*(.*?)\\*/))|\
(?<keyword>class|constructor|function|method|field|static|\
var|int|char|boolean|void|true|false|null|this|let|do|if|else|while|\
return)|\
(?<symbol>\\{|\\}|\\(|\\)|\\[|\\]|\\.|,|;|\\+|-|\\*|/|&|\\||<|>|=|~)|\
(?<integerConstant>3[0-1][0-9][0-9][0-9]|\
32[0-6][0-9][0-9]|327[0-5][0-9]|3276[0-7]|\
[0-2]?[0-9]?[0-9]?[0-9]?[0-9])|\
\"(?<stringConstant>[^\"\n]*)\"|\
(?<identifier>[a-zA-Z][a-zA-Z0-9]*))|\
(?<whiteSpace>\\s+)|\
(?<invalidToken>.*)\
";

pub struct Tokenizer {
    cur_index: usize,
    length: usize,
    tokens: Vec<Token>,
    xml: String,
}

impl Tokenizer {
    pub fn new(file_path: &Path) -> Self {
        let input = fs::read_to_string(file_path).unwrap();
        let mut tokens: Vec<Token> = vec![];
        let re = Regex::new(PAT).unwrap();
        for m in re.captures_iter(input.as_str()) {
            if m.name("invalidToken") != None {
                panic!(
                    "Found invalid token, {}\nCurrent parsed:{:?}",
                    m.get_match().as_str(),
                    tokens
                );
            }
            let mut token: Option<Token> = None;
            if m.name("keyword") != None {
                let s: String = m.get_match().as_str().to_string();
                token = Some(Token {
                    token_type: Keyword,
                    value: s,
                });
            } else if m.name("symbol") != None {
                let s: String = m.get_match().as_str().to_string();
                token = Some(Token {
                    token_type: Symbol,
                    value: s,
                });
            } else if m.name("integerConstant") != None {
                let s: String = m.get_match().as_str().to_string();
                token = Some(Token {
                    token_type: IntegerConstant,
                    value: s,
                });
            } else if m.name("stringConstant") != None {
                let s: String = m.name("stringConstant").unwrap().as_str().to_string();
                println!("Found stringconstant: {:?}", s);
                token = Some(Token {
                    token_type: StringConstant,
                    value: s,
                });
            } else if m.name("identifier") != None {
                let s: String = m.get_match().as_str().to_string();
                token = Some(Token {
                    token_type: Identifier,
                    value: s,
                });
            } else if m.name("whiteSpace") != None {
                //                 let s: String = m.get_match().as_str().to_string();
                // println!("Found whitespace: {}", s);
            } else if let Some(s) = m.name("comment") {
                println!("Found comment: {}", s.as_str());
            } else {
                let s: String = m.get_match().as_str().to_string();
                panic!("Found something else: {}", s);
            }
            if !token.is_none() {
                tokens.push(token.unwrap());
            }
        }
        let mut xml: String = String::from("<tokens>\n");
        for token in &tokens {
            let token_value = escape(token.value.clone());
            let token_type_str = match token.token_type {
                Keyword => "keyword",
                Symbol => "symbol",
                Identifier => "identifier",
                IntegerConstant => "integerConstant",
                StringConstant => "stringConstant",
            };
            xml += format!("<{token_type_str}> {token_value} </{token_type_str}>\n").as_str();
        }
        xml += "</tokens>";
        return Tokenizer {
            cur_index: 0,
            length: tokens.len(),
            tokens: tokens,
            xml: xml,
        };
    }

    pub fn has_more_tokens(&self) -> bool {
        return self.cur_index < self.length - 1;
    }

    pub fn advance(&mut self) {
        if self.cur_index >= self.tokens.len()-1 {
            panic!("Advance called on exhausted tokenizer");
        }
        self.cur_index += 1;
        println!()
    }

    pub fn backward(&mut self) {
        if self.cur_index == 0 {
            panic!("Advance called on exhausted tokenizer");
        }
        self.cur_index -= 1;
    }

    pub fn get_token(&self) -> Token {
        let t = &self.tokens[self.cur_index];
        println!("index: {}, value: {}", self.cur_index, t.value);
        return Token {
            token_type: t.token_type.clone(),
            value: t.value.clone(),
        };
    }

    pub fn get_xml(&self) -> String {
        return self.xml.clone();
    }
}
