//push constant 0

@0
D=A
@SP
M=M+1
A=M-1
M=D
//pop local 0

@SP
M=M-1
A=M
D=M

@R13
M=D

@0
D=A
@LCL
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
//pop local 0

@SP
M=M-1
A=M
D=M

@R13
M=D

@0
D=A
@LCL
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
//if-goto LOOP

@SP
M=M-1
A=M
D=M
@i0

D;JNE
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
