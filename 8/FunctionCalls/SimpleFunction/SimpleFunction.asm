//function SimpleFunction.test 2
(i2)

    @SP
    D=M
    @LCL
    M=D

    @2
    D=A
    @SP
    M=D+M

    @LCL
    A=M-1
    A=A+1
M=0
    A=A+1
M=0
    //push local 0


@0
D=A
@LCL
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//push local 1


@1
D=A
@LCL
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//add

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
//not
@SP
A=M-1
// SP_1=!SP_1
M=!M
//push argument 0


@0
D=A
@ARG
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//add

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
//push argument 1


@1
D=A
@ARG
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//sub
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
//return

    //arg
    //arg
    //ret addr
    //saved lcl
    //saved arg
    //saved this
    //saved that
    //lcl
    //lcl
    //sp

    // local = saved lcl
    // Save ret address in R13
    @5
    D=A
    @LCL
    A=M-D
    D=M
    @R13
    M=D
    
    // arg = ret value
    @SP
    A=M-1
    D=M
    @ARG
    A=M
    M=D

    //sp = *arg+1
    @ARG
    D=M+1
    @SP
    M=D

    @5008
    //arg = saved arg
    @3
    D=A
    @LCL
    A=M-D
    D=M
    @ARG
    M=D

    //this = saved this
    @2
    D=A
    @LCL
    A=M-D
    D=M
    @THIS
    M=D

    //that = saved that
    D=1
    @LCL
    A=M-D
    D=M
    @THAT
    M=D

    // Change lcl address to the initial
    @4
    D=A
    @LCL
    A=M-D
    D=M
    @LCL
    M=D

    @R13
    A=M
    0;JMP
    