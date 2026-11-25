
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
@5
D=A
@ARG
A=M
M=D
@THIS
D=M
@ARG
A=M+1
M=D
//push constant 10

@10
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
//push constant 21

@21
D=A
@SP
M=M+1
A=M-1
M=D
//push constant 22

@22
D=A
@SP
M=M+1
A=M-1
M=D
//pop argument 2

@SP
M=M-1
A=M
D=M

@R13
M=D

@2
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
//pop argument 1

@SP
M=M-1
A=M
D=M

@R13
M=D

@1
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
//push constant 36

@36
D=A
@SP
M=M+1
A=M-1
M=D
//pop this 6

@SP
M=M-1
A=M
D=M

@R13
M=D

@6
D=A
@THIS
D=D+M

@R14
M=D
@R13
D=M
@R14
A=M

M=D
//push constant 42

@42
D=A
@SP
M=M+1
A=M-1
M=D
//push constant 45

@45
D=A
@SP
M=M+1
A=M-1
M=D
//pop that 5

@SP
M=M-1
A=M
D=M

@R13
M=D

@5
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
//push constant 510

@510
D=A
@SP
M=M+1
A=M-1
M=D
//pop temp 6

@SP
M=M-1
A=M
D=M

@11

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
//push that 5


@5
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
//push this 6


@6
D=A
@THIS
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//push this 6


@6
D=A
@THIS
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
//push temp 6


@11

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
