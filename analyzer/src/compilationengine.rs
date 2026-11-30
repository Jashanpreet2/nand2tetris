use crate::tokenizer::Tokenizer;
use crate::types::{TokenType::*, *};

struct CompilationEngine {
    tokenizer: Tokenizer,
}
impl CompilationEngine {
    fn new(tokenizer: Tokenizer) -> Self {
        return Self {
            tokenizer: tokenizer,
        };
    }

    fn assert_token(token: &Token, token_type: &TokenType, values: Vec<&str>) {
        let mut in_values = values.contains(&token.value.as_str());
        if values.len() == 0 {
            in_values = true
        }
        assert!(matches!(token.token_type, token_type) && in_values);
    }

    fn compileClass(&mut self) -> String {
        // 'class' className '{' classVarDec* subroutineDec* '}'

        // Eat 'class'
        let mut token = self.tokenizer.get_token();
        Self::assert_token(&token, &Keyword, vec!["class"]);

        // Get className
        self.tokenizer.advance();
        Self::assert_token(&token, &Keyword, vec!["class"]);
        let class_name = self.tokenizer.get_token().value;

        // Eat {
        self.tokenizer.advance();
        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Symbol, vec!["{"]);

        // classVarDec*
        self.tokenizer.advance();
        token = self.tokenizer.get_token();
        let mut class_var_decs_xml = String::new();
        while matches!(token.token_type, Keyword)
            && (token.value != "field" || token.value != "static")
        {
            class_var_decs_xml += self.compile_class_var_dec().as_str();
            class_var_decs_xml += "\n";
            self.tokenizer.advance();
            token = self.tokenizer.get_token();
        }
        if class_var_decs_xml.len() > 0 {
            class_var_decs_xml.pop();
        }

        // subroutineDec*
        let mut subroutine_decs: Vec<String> = vec![];
        while matches!(token.token_type, Keyword)
            && (vec!["constructor", "function", "method"].contains(&token.value.as_str()))
        {
            subroutine_decs.push(self.compile_subroutine_dec());
            self.tokenizer.advance();
            token = self.tokenizer.get_token();
        }
        let subroutine_xml = subroutine_decs.join("\n");

        // Eat }
        self.tokenizer.advance();
        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Keyword, vec!["}"]);
        if !matches!(&token.token_type, Symbol) || token.value != "}" {
            panic!("Expected: }}, Found: {}", token.value);
        }
        return format!(
            "
<class>
    <keyword> class </keyword>
    <identifier> {class_name} </identifier>
    <symbol> {{ </symbol>
    {class_var_decs_xml}
    {subroutine_xml}
    <symbol> }} </symbol>
</class>"
        );
    }

    fn compile_var_type (&mut self) -> String{
        let token = self.tokenizer.get_token();
        if (matches!(token.token_type, Keyword) && vec!["int", "char", "boolean"].contains(&token.value.as_str()) || matches!(token.token_type, Identifier)){
            let var_type = token.value;
            return format!("{var_type}");
        } else {
            panic!("Invalid var type");
        }
    }

    fn compile_class_var_dec(&mut self) -> String {
        // ('static'|'field') type varName (',' varName)*;
        // ('static'|'field')
        let mut token = self.tokenizer.get_token();
        Self::assert_token(&token, &Keyword, vec!["static", "field"]);
        let keyword_value = token.value;
        let keyword_xml = format!("<keyword> {keyword_value} </keyword>");

        // type
        self.tokenizer.advance();
        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Identifier, vec![]);
        let type_xml = format!("<keyword>{}</keyword>", token.value);

        // varName
        self.tokenizer.advance();
        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Identifier, vec![]);
        let mut identifier_xml = format!("<keyword> {} </keyword", token.value);

        // (',' varName)*
        self.tokenizer.advance();
        token = self.tokenizer.get_token();
        while (matches!(token.token_type, Symbol) && token.value == ",") {
            identifier_xml += format!("\n<Symbol>{}</Symbol>", token.value).as_str();
            self.tokenizer.advance();
            token = self.tokenizer.get_token();
            Self::assert_token(&token, &Identifier, vec![]);
            identifier_xml += format!("\n<identifier>{}</identifier>", token.value).as_str();
            self.tokenizer.advance();
            token = self.tokenizer.get_token();
        }

        // ;
        Self::assert_token(&token, &Symbol, vec![";"]);
        return format!(
            "<classVarDec>
{keyword_xml}
{type_xml}
{identifier_xml}
</classVarDec>"
        );
    }

    fn compile_subroutine_dec(&self) -> String {
        return String::new();
    }
    fn compile_parameter_list(&self) -> String {
        return String::new();
    }
    fn compile_subroutine_body(&self) -> String {
        return String::new();
    }
    fn compile_var_dec(&self) -> String {
        return String::new();
    }
    fn compile_statements(&self) -> String {
        return String::new();
    }
    fn compile_let(&self) -> String {
        return String::new();
    }
    fn compile_if(&self) -> String {
        return String::new();
    }
    fn compile_while(&self) -> String {
        return String::new();
    }
    fn compile_do(&self) -> String {
        return String::new();
    }
    fn compile_return(&self) -> String {
        return String::new();
    }
    fn compile_expression(&self) -> String {
        return String::new();
    }
    fn compile_term(&self) -> String {
        return String::new();
    }
    fn compile_expression_list(&self) -> String {
        return String::new();
    }
}
