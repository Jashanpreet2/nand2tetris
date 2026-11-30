#[derive(Clone, Copy, Debug)]
pub enum TokenType {
    Keyword,
    Symbol,
    IntegerConstant,
    StringConstant,
    Identifier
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
    KeywordConstant
}

#[derive(Debug)]
pub struct Token {
    pub token_type: TokenType,
    pub value: String
}
