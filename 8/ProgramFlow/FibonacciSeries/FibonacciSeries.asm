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
//pop pointer 1

@SP
M=M-1
A=M
D=M

@4

M=D
//push constant 0

@0
D=A
@SP
M=M+1
A=M-1
M=D
//pop that 0

@SP
M=M-1
A=M
D=M

@R13
M=D

@0
D=A
@THAT
D=D+M

@R14
M=D
@R13
D=M
@R14
A=M

M=D
//push constant 1

@1
D=A
@SP
M=M+1
A=M-1
M=D
//pop that 1

@SP
M=M-1
A=M
D=M

@R13
M=D

@1
D=A
@THAT
D=D+M

@R14
M=D
@R13
D=M
@R14
A=M

M=D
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
//push constant 2

@2
D=A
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
//pop argument 0

@SP
M=M-1
A=M
D=M

@R13
M=D

@0
D=A
@ARG
D=D+M

@R14
M=D
@R13
D=M
@R14
A=M

M=D
//label LOOP
(i0)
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
//if-goto COMPUTE_ELEMENT

@SP
M=M-1
A=M
D=M
@i1

D;JNE
//goto END
@i2

    0;JMP
    //label COMPUTE_ELEMENT
(i1)
//push that 0


@0
D=A
@THAT
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//push that 1


@1
D=A
@THAT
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
//pop that 2

@SP
M=M-1
A=M
D=M

@R13
M=D

@2
D=A
@THAT
D=D+M

@R14
M=D
@R13
D=M
@R14
A=M

M=D
//push pointer 1


@4

D=M
@SP
M=M+1
A=M-1
M=D
//push constant 1

@1
D=A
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
//pop pointer 1

@SP
M=M-1
A=M
D=M

@4

M=D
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
//push constant 1

@1
D=A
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
//pop argument 0

@SP
M=M-1
A=M
D=M

@R13
M=D

@0
D=A
@ARG
D=D+M

@R14
M=D
@R13
D=M
@R14
A=M

M=D
//goto LOOP
@i0

    0;JMP
    //label END
(i2)
