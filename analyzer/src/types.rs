use std::fmt;

#[derive(Clone, Copy, Debug)]

pub enum TokenType {
    Keyword,
    Symbol,
    IntegerConstant,
    StringConstant,
    Identifier,
}

impl fmt::Display for TokenType {
    fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
        match self {
            TokenType::Keyword => write!(f, "keyword"),
            TokenType::Symbol => write!(f, "symbol"),
            TokenType::IntegerConstant => write!(f, "integerConstant"),
            TokenType::StringConstant => write!(f, "stringConstant"),
            TokenType::Identifier => write!(f, "identifier"),
        }
    }
}

pub enum ElementType {
    //Program Structure
    Class,
    ClassVarDec,
    Type,
    SubroutineDec,
    ParameterList,
    SubroutineBody,
    VarDec,
    ClassName,
    SubroutineName,
    VarName,

    //Statements
    Statements,
    Statement,
    LetStatement,
    IfStatement,
    WhileStatement,
    DoStatement,
    ReturnStatement,

    // Expressions
    Expression,
    Term,
    SubroutineCall,
    ExpressionList,
    Op,
    UnaryOp,
    KeywordConstant,
}

#[derive(Debug)]
pub struct Token {
    pub token_type: TokenType,
    pub value: String,
}
