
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
    
@111
D=A
@SP
M=M+1
A=M-1
M=D

@333
D=A
@SP
M=M+1
A=M-1
M=D

@888
D=A
@SP
M=M+1
A=M-1
M=D

@SP
M=M-1
A=M
D=M

    @24
    
M=D

@SP
M=M-1
A=M
D=M

    @19
    
M=D

@SP
M=M-1
A=M
D=M

    @17
    
M=D


    @19
    
D=M
@SP
M=M+1
A=M-1
M=D


    @17
    
D=M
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


    @24
    
D=M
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
