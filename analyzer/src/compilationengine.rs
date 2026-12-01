use std::sync::LazyLock;

use quick_xml::escape::escape;

use crate::tokenizer::Tokenizer;
use crate::types::{TokenType::*, *};

macro_rules! compile_primitive {
    ($self:ident, $token_type:ident, $value:literal) => {{
        let token = $self.tokenizer.get_token();
        assert!(matches!(token.token_type, $token_type) && token.value == $value);
        $self.tokenizer.advance();
        format!("<{}> {} </{}>\n", $token_type, $value, $token_type)
    }};
    ($self:ident, $token_type:ident, $value:literal, $msg:literal, $vargs:ident) => {{
        let token = $self.tokenizer.get_token();
        assert!(
            matches!(token.token_type, $token_type) && token.value == $value,
            $msg,
            $vargs
        );
        $self.tokenizer.advance();
        concat!("<keyword> ", $value, "</keyword>\n")
    }};
}

static UNARY_OPS: LazyLock<Vec<&str>> = LazyLock::new(|| vec!["-", "~"]);
static BINARY_OPS: LazyLock<Vec<&str>> =
    LazyLock::new(|| vec!["+", "-", "*", "/", "&", "|", "<", ">", "="]);
static KEYWORD_CONSTANTS: LazyLock<Vec<&str>> =
    LazyLock::new(|| vec!["true", "false", "null", "this"]);

pub struct CompilationEngine {
    tokenizer: Tokenizer,
}
impl CompilationEngine {
    pub fn new(tokenizer: Tokenizer) -> Self {
        Symbol;
        return Self {
            tokenizer: tokenizer,
        };
    }

    pub fn compile(&mut self) -> String {
        self.compile_class()
    }

    fn assert_token(token: &Token, token_type: &TokenType, values: Vec<&str>) {
        let mut in_values = values.contains(&token.value.as_str());
        if values.len() == 0 {
            in_values = true
        }
        assert!(
            matches!(token.token_type, token_type) && in_values,
            "Token {} not in {:?}",
            token.value,
            values
        );
    }

    fn compile_class(&mut self) -> String {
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
            && (token.value == "field" || token.value == "static")
        {
            class_var_decs_xml += self.compile_class_var_dec().as_str();
            class_var_decs_xml += "\n";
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
            token = self.tokenizer.get_token();
        }
        let subroutine_xml = subroutine_decs.join("\n");

        // Eat }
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
</class>
"
        );
    }

    fn compile_type(&mut self) -> String {
        let token = self.tokenizer.get_token();
        let var_type = token.value;
        self.tokenizer.advance();
        if matches!(token.token_type, Keyword)
            && vec!["int", "char", "boolean"].contains(&var_type.as_str())
        {
            return format!("<keyword> {var_type} </keyword>\n");
        } else if matches!(token.token_type, Identifier) {
            return format!("<identifier> {var_type} </identifier>\n");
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
        let keyword_xml = format!("<keyword> {keyword_value} </keyword>\n");
        self.tokenizer.advance();

        // type
        let type_xml = self.compile_type(); // type

        // varName
        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Identifier, vec![]);
        let mut identifier_xml = format!("<identifier> {} </identifier>\n", token.value);

        // (',' varName)*
        self.tokenizer.advance();
        token = self.tokenizer.get_token();
        while (matches!(token.token_type, Symbol) && token.value == ",") {
            identifier_xml += format!("\n<symbol> {} </symbol>\n", token.value).as_str();
            self.tokenizer.advance();
            token = self.tokenizer.get_token();
            Self::assert_token(&token, &Identifier, vec![]);
            identifier_xml += format!("<identifier>{}</identifier>\n", token.value).as_str();
            self.tokenizer.advance();
            token = self.tokenizer.get_token();
        }

        // ;
        Self::assert_token(&token, &Symbol, vec![";"]);
        self.tokenizer.advance();
        return format!(
            "<classVarDec>
{keyword_xml}
{type_xml}
{identifier_xml}
<symbol> ; </symbol>
</classVarDec>
"
        );
    }

    fn compile_subroutine_dec(&mut self) -> String {
        // ('constructor'|'function'|'method') ('void'|type) subroutineName
        // '(' parameterList ')' subroutineBody
        let mut token = self.tokenizer.get_token();
        Self::assert_token(&token, &Keyword, vec!["constructor", "function", "method"]);
        let introducer_xml = format!("<keyword> {} </keyword>\n", token.value);
        self.tokenizer.advance();

        token = self.tokenizer.get_token();
        let return_type_xml: String;
        if matches!(token.token_type, Keyword) && token.value == "void" {
            return_type_xml = format!("<keyword> void </keyword>\n");
            self.tokenizer.advance();
        } else {
            return_type_xml = self.compile_type();
        }

        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Identifier, vec![]);
        let subroutine_name_xml = format!("<identifier> {} </identifier>\n", token.value);
        self.tokenizer.advance();

        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Symbol, vec!["("]);
        self.tokenizer.advance();

        let parameter_list_xml = self.compile_parameter_list();

        token = self.tokenizer.get_token();
        Self::assert_token(&token, &Symbol, vec![")"]);
        self.tokenizer.advance();

        let subroutine_body_xml = self.compile_subroutine_body();

        return format!(
            "<subroutineDec>
{introducer_xml}
{return_type_xml}
{subroutine_name_xml}
<symbol> ( </symbol>
{parameter_list_xml}
<symbol> ) </symbol>
{subroutine_body_xml}
</subroutineDec>
"
        );
    }

    fn compile_parameter_list(&mut self) -> String {
        let mut parameter_list_xml = String::from("<parameterList>\n");
        let mut token = self.tokenizer.get_token();
        loop {
            if !matches!(token.token_type, Keyword) && !matches!(token.token_type, Identifier) {
                break;
            }
            parameter_list_xml += self.compile_type().as_str();
            parameter_list_xml += self.compile_identifier().as_str();

            token = self.tokenizer.get_token();
            if !matches!(token.token_type, Symbol) || token.value != "," {
                break;
            } else {
                parameter_list_xml += "<symbol> , </symbol>\n";
                self.tokenizer.advance();
                token = self.tokenizer.get_token();
            }
        }
        parameter_list_xml + "</parameterList>" + "\n"
    }

    fn compile_subroutine_body(&mut self) -> String {
        // '{' varDec* statements '}'
        let mut subroutine_body_xml = String::from("<subroutineBody>\n");

        // '{'
        subroutine_body_xml += compile_primitive!(self, Symbol, "{").as_str();

        // varDec*
        let mut token = self.tokenizer.get_token();
        while matches!(token.token_type, Keyword) && token.value == "var" {
           subroutine_body_xml += self.compile_var_dec().as_str();
            token = self.tokenizer.get_token();
        }

        // statements
        subroutine_body_xml += self.compile_statements().as_str();

        // '}'
        subroutine_body_xml += compile_primitive!(self, Symbol, "}").as_str();
        subroutine_body_xml + "</subroutineBody>\n"
    }
    fn compile_var_dec(&mut self) -> String {
        let mut var_dec_xml = String::from("<varDec>\n");
        let mut token = self.tokenizer.get_token();
        Self::assert_token(&token, &Keyword, vec!["var"]);
        var_dec_xml += "<keyword> var </keyword>\n";
        self.tokenizer.advance();

        var_dec_xml += self.compile_type().as_str();

        token = self.tokenizer.get_token();
        loop {
            Self::assert_token(&token, &Identifier, vec![]);
            var_dec_xml += format!("<identifier> {} </identifier>\n", token.value).as_str();
            self.tokenizer.advance();

            token = self.tokenizer.get_token();
            if matches!(token.token_type, Symbol) && token.value == "," {
                var_dec_xml += "<symbol> , </symbol>\n";
                self.tokenizer.advance();
                token = self.tokenizer.get_token();
            } else {
                break;
            }
        }

        // ';'
        var_dec_xml += compile_primitive!(self, Symbol, ";").as_str();

        var_dec_xml += "</varDec>\n";
        return var_dec_xml;
    }

    fn compile_statements(&mut self) -> String {
        let mut statements_xml = String::from("<statements>\n");
        loop {
            let token = self.tokenizer.get_token();
            if !matches!(token.token_type, Keyword) {
                break;
            }
            match token.value.as_str() {
                "let" => statements_xml += self.compile_let().as_str(),
                "if" => statements_xml += self.compile_if().as_str(),
                "while" => statements_xml += self.compile_while().as_str(),
                "do" => statements_xml += self.compile_do().as_str(),
                "return" => statements_xml += self.compile_return().as_str(),
                _ => break,
            }
        }
        statements_xml + "</statements>\n"
    }
    fn compile_let(&mut self) -> String {
        let mut let_xml = String::from("<letStatement>\n");
        let_xml += compile_primitive!(self, Keyword, "let").as_str();

        let_xml += self.compile_identifier().as_str();

        let token = self.tokenizer.get_token();
        // ('[' expression ']')?
        if matches!(token.token_type, Symbol) && token.value == "[" {
            // '['
            let_xml += compile_primitive!(self, Symbol, "[").as_str();

            // expression
            let_xml += self.compile_expression().as_str();

            // ']'
            let_xml += compile_primitive!(self, Symbol, "]").as_str();
        }

        // '='
        let_xml += compile_primitive!(self, Symbol, "=").as_str();
        // expression
        let_xml += self.compile_expression().as_str();
        //;
        let_xml += compile_primitive!(self, Symbol, ";").as_str();

        let_xml + "</letStatement>\n"
    }

    fn compile_identifier(&mut self) -> String {
        let token = self.tokenizer.get_token();
        Self::assert_token(&token, &Identifier, vec![]);
        self.tokenizer.advance();
        return format!("<identifier> {} </identifier>\n", token.value);
    }
    fn compile_if(&mut self) -> String {
        // 'if' '(' expression ')' '{' statements '}' ('else' '{' statements '}')?
        let mut if_xml = String::from("<ifStatement>\n");

        if_xml += compile_primitive!(self, Keyword, "if").as_str(); // 'if'
        if_xml += compile_primitive!(self, Symbol, "(").as_str(); // '('
        if_xml += self.compile_expression().as_str(); // expression
        if_xml += compile_primitive!(self, Symbol, ")").as_str(); // ')'
        if_xml += compile_primitive!(self, Symbol, "{").as_str(); // '{'
        if_xml += self.compile_statements().as_str(); // statements
        if_xml += compile_primitive!(self, Symbol, "}").as_str(); // '}'

        // (else '{' statements '}')?
        let token = self.tokenizer.get_token();
        if matches!(token.token_type, Keyword) && token.value == "else" {
            if_xml += "<keyword> else </keyword>\n"; // 'else'
            self.tokenizer.advance();
            if_xml += compile_primitive!(self, Symbol, "{").as_str(); // '{'
            if_xml += self.compile_statements().as_str(); // statements
            if_xml += compile_primitive!(self, Symbol, "}").as_str(); // '}'
        }

        if_xml += "</ifStatement>\n";
        return if_xml;
    }

    fn compile_while(&mut self) -> String {
        // 'while' '(' expression ')' '{' statements '}'
        let mut while_xml = String::from("<whileStatement>\n");
        while_xml += compile_primitive!(self, Keyword, "while").as_str(); // 'while'
        while_xml += compile_primitive!(self, Symbol, "(").as_str(); // '('
        while_xml += self.compile_expression().as_str(); // expression
        while_xml += compile_primitive!(self, Symbol, ")").as_str(); // ')'
        while_xml += compile_primitive!(self, Symbol, "{").as_str(); // '{
        while_xml += self.compile_statements().as_str(); // statements
        while_xml += compile_primitive!(self, Symbol, "}").as_str(); // '}'
        while_xml += "</whileStatement>\n";
        while_xml
    }

    fn compile_do(&mut self) -> String {
        // 'do' subroutineCall ';'
        let mut do_xml = String::from("<doStatement>\n");
        do_xml += compile_primitive!(self, Keyword, "do").as_str(); // 'do'

        // subroutineCall
        do_xml += self.compile_subroutine_call().as_str();
        do_xml += compile_primitive!(self, Symbol, ";").as_str(); // ';'
        do_xml + "</doStatement>\n"
    }
    fn compile_subroutine_call(&mut self) -> String {
        // ((className | varName) '.')?
        // 'subroutineName' '(' expressionList ')'
        let mut call_xml = String::new();
        call_xml += self.compile_identifier().as_str();
        let token = self.tokenizer.get_token();

        // Should be . or (, both symbols
        assert!(matches!(token.token_type, Symbol));
        if token.value == "." {
            call_xml += compile_primitive!(self, Symbol, ".").as_str();
            call_xml += self.compile_identifier().as_str();
        }
        call_xml += compile_primitive!(self, Symbol, "(").as_str();
        call_xml += self.compile_expression_list().as_str();
        call_xml + compile_primitive!(self, Symbol, ")").as_str()
    }
    fn compile_return(&mut self) -> String {
        // return (expression)? ;
        let mut return_xml = String::from("<returnStatement>\n");
        return_xml += compile_primitive!(self, Keyword, "return").as_str();
        let token = self.tokenizer.get_token();
        if !matches!(token.token_type, Symbol) || token.value != ";" {
            return_xml += self.compile_expression().as_str();
        }
        return_xml += compile_primitive!(self, Symbol, ";").as_str();
        return_xml + "</returnStatement>\n"
    }
    fn compile_expression(&mut self) -> String {
        let mut expression_xml = String::from("<expression>\n");
        expression_xml += self.compile_term().as_str();
        let mut token = self.tokenizer.get_token();
        while matches!(token.token_type, Symbol) && BINARY_OPS.contains(&token.value.as_str()) {
            expression_xml += format!("<symbol> {} </symbol>\n", escape(token.value)).as_str();
            self.tokenizer.advance();
            expression_xml += self.compile_term().as_str();
            token = self.tokenizer.get_token();
        }
        println!(
            "expression_xml: {}, token: {}",
            expression_xml,
            self.tokenizer.get_token().value
        );
        expression_xml + "</expression>\n"
    }
    fn compile_term(&mut self) -> String {
        // integerConstant | stringConstant | keywordConstant | varName |
        // varName '[' expression ']' | '(' expression ')' | (unaryOp term)
        // | subroutineCall
        let term_xml = String::from("<term>\n");
        let token = self.tokenizer.get_token();
        self.tokenizer.advance();
        println!("Cur token: {:?}", token.token_type);
        let temp = match token.token_type {
            // integerConstant
            IntegerConstant => format!("<integerConstant> {} </integerConstant>\n", token.value),
            // stringConstant
            StringConstant => format!("<stringConstant> {} </stringConstant>\n", token.value),
            Symbol => {
                if UNARY_OPS.contains(&token.value.as_str()) {
                    let xml = format!("<symbol> {} </symbol>\n", token.value);
                    xml + self.compile_term().as_str()
                } else if token.value == "(" {
                    let mut xml = String::from("<symbol> ( </symbol>\n");
                    xml += self.compile_expression().as_str();
                    xml + compile_primitive!(self, Symbol, ")").as_str()
                } else {
                    panic!("Invalid symbol: {}", token.value)
                }
            }
            Keyword => {
                if (KEYWORD_CONSTANTS).contains(&token.value.as_str()) {
                    return format!("<term>\n<keyword> {} </keyword>\n</term>\n", token.value);
                } else {
                    panic!("Invalid keyword: {}", token.value)
                }
            }
            // varName[], varName, (classname|varname).subroutine()
            Identifier => {
                let token2 = self.tokenizer.get_token();
                println!("token2: {:?}", token2);
                if matches!(token2.token_type, Symbol)  // (classname|varname).subroutine()
                    && vec![".", "("].contains(&token2.value.as_str())
                {
                    self.tokenizer.backward();
                    self.compile_subroutine_call()
                // varName[expr]
                } else if matches!(token2.token_type, Symbol) && token2.value == "[" {
                    let mut xml = format!("<identifier> {} </identifier>\n", token.value);
                    xml += compile_primitive!(self, Symbol, "[").as_str();
                    xml += self.compile_expression().as_str();
                    xml += compile_primitive!(self, Symbol, "]").as_str();
                    xml
                // varName
                } else {
                    format!("<identifier> {} </identifier>\n", token.value)
                }
            }
            _ => {
                panic!("Invalid token type")
            }
        };

        term_xml + temp.as_str() + "</term>\n"
    }
    fn compile_expression_list(&mut self) -> String {
        let mut xml = String::from("<expressionList>\n");
        let mut token = self.tokenizer.get_token();
        while !matches!(token.token_type, Symbol) || token.value != ")" {
            xml += self.compile_expression().as_str();
            token = self.tokenizer.get_token();
            if matches!(token.token_type, Symbol) && token.value == "," {
                xml += compile_primitive!(self, Symbol, ",").as_str();
                token = self.tokenizer.get_token();
            } else {
                break;
            }
        }
        xml + "</expressionList>\n"
    }
}