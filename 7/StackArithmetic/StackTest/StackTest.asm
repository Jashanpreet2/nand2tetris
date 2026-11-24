
    @256
    D=A
    @0
    M=D
    @300
    D=A
    @LCL
    M=D
    @400
    D=A
    @ARG
    M=D
    @3000
    D=A
    @THIS
    M=D
    @3010
    D=A
    @THAT
    M=D
    
@17
D=A
@SP
M=M+1
A=M-1
M=D

@17
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@eq0
D;JEQ
@SP
A=M-1
M=0
(eq0)

@17
D=A
@SP
M=M+1
A=M-1
M=D

@16
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@eq1
D;JEQ
@SP
A=M-1
M=0
(eq1)

@16
D=A
@SP
M=M+1
A=M-1
M=D

@17
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@eq2
D;JEQ
@SP
A=M-1
M=0
(eq2)

@892
D=A
@SP
M=M+1
A=M-1
M=D

@891
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@lt3
D;JGT
@SP
A=M-1
M=0
(lt3)

@891
D=A
@SP
M=M+1
A=M-1
M=D

@892
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@lt4
D;JGT
@SP
A=M-1
M=0
(lt4)

@891
D=A
@SP
M=M+1
A=M-1
M=D

@891
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@lt5
D;JGT
@SP
A=M-1
M=0
(lt5)

@32767
D=A
@SP
M=M+1
A=M-1
M=D

@32766
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@gt6
D;JLT
@SP
A=M-1
M=0
(gt6)

@32766
D=A
@SP
M=M+1
A=M-1
M=D

@32767
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@gt7
D;JLT
@SP
A=M-1
M=0
(gt7)

@32766
D=A
@SP
M=M+1
A=M-1
M=D

@32766
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
// SP_1-SP_2
D=D-M
// If D==0, write -1 to M else 0
M=-1
@gt8
D;JLT
@SP
A=M-1
M=0
(gt8)

@57
D=A
@SP
M=M+1
A=M-1
M=D

@31
D=A
@SP
M=M+1
A=M-1
M=D

@53
D=A
@SP
M=M+1
A=M-1
M=D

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

@112
D=A
@SP
M=M+1
A=M-1
M=D
// Stack pointer is located at SP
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
@SP
A=M-1
M=-M
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
//SP_2&SP_1
M=D&M

@82
D=A
@SP
M=M+1
A=M-1
M=D
@SP
M=M-1
A=M
// SP_1
D=M
A=A-1
//SP_2|SP_1
M=D|M
@SP
A=M-1
// SP_1=!SP_1
M=!M
