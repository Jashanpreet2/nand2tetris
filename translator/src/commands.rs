pub const ADD: &str = "
// Stack pointer is located at SP
@SP
// Go to sp_1
M=M-1
A=M
// Store value of sp_1
D=M
// Go to sp_2
A=A-1
// Store sp_1+sp_2 at sp_2
M=D+M
";

pub const SUB: &str = r"// Stack pointer is located at SP
@SP
// Go to sp_1
M=M-1
A=M
// Store value of sp_1
D=M
// Go to sp_2
A=A-1
// Store sp_1-sp_2 at sp_2
D=-D
M=D+M
";

pub const NEG: &str = r"@SP
A=M-1
M=-M
";

pub const EQ: &str = r"@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@eq{index}
D;JEQ
@SP
A=M-1
M=0
(eq{index})
";

pub const GT: &str = r"@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@gt{index}
D;JLT
@SP
A=M-1
M=0
(gt{index})
";

pub const LT: &str = r"@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@lt{index}
D;JGT
@SP
A=M-1
M=0
(lt{index})
";

pub const AND: &str = r"@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
//SP_2&SP_1
M=D&M
";

pub const OR: &str = r"@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
//SP_2|SP_1
M=D|M
";

pub const NOT: &str = r"@SP
A=M-1
// SP_1=!SP_1
M=!M
";

pub const CONST_PUSH: &str = "
@{index}
D=A
@SP
M=M+1
A=M-1
M=D
";

pub const PUSH: &str = "
{getSegAddr}
D=M
@SP
M=M+1
A=M-1
M=D
";

pub const POP: &str = "
@SP
M=M-1
A=M
D=M
{getSegAddrPreserved}
M=D
";