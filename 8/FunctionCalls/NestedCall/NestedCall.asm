@256
    D=A
    @SP
    M=D
    
    //arg <- sp right now
    //arg
    //ret addr
    //saved lcl
    //saved arg
    //saved this
    //saved that
    //lcl
    //lcl
    //sp

    // ARG=SP
    //SP=arg+nargs
    //SP = retaddr
    //SP+1=LCL
    //SP+2=ARG
    //SP+3=this
    //SP+4=THAT
    //sp=sp+5
    
    // TEMP FOR LATER, R14=SP
    @0
    D=A
    @SP
    D=M-D
    @R14
    M=D
    
    //*SP = retaddr
    @i1

    D=A
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    //*SP=LCL
    @LCL
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=ARG
    @ARG
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=this
    @THIS
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=THAT
    @THAT
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1 
    
    // Arg = temp at R14
    @R14
    D=M
    @ARG
    M=D
    @i0

    0;JMP
    (i1)


//function Sys.init 0
(i0)

    @SP
    D=M
    @LCL
    M=D

    @0
    D=A
    @SP
    M=D+M

    @LCL
    A=M-1
    //push constant 4000

@4000
D=A
@SP
M=M+1
A=M-1
M=D
//pop pointer 0

@SP
M=M-1
A=M
D=M

@3

M=D
//push constant 5000

@5000
D=A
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
//call Sys.main 0

    //arg <- sp right now
    //arg
    //ret addr
    //saved lcl
    //saved arg
    //saved this
    //saved that
    //lcl
    //lcl
    //sp

    // ARG=SP
    //SP=arg+nargs
    //SP = retaddr
    //SP+1=LCL
    //SP+2=ARG
    //SP+3=this
    //SP+4=THAT
    //sp=sp+5
    
    // TEMP FOR LATER, R14=SP
    @0
    D=A
    @SP
    D=M-D
    @R14
    M=D
    
    //*SP = retaddr
    @i3

    D=A
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    //*SP=LCL
    @LCL
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=ARG
    @ARG
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=this
    @THIS
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=THAT
    @THAT
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1 
    
    // Arg = temp at R14
    @R14
    D=M
    @ARG
    M=D
    @i2

    0;JMP
    (i3)


//pop temp 1

@SP
M=M-1
A=M
D=M

@6

M=D
//label LOOP
(i4)
//goto LOOP
@i4

    0;JMP
    //function Sys.main 5
(i2)

    @SP
    D=M
    @LCL
    M=D

    @5
    D=A
    @SP
    M=D+M

    @LCL
    A=M-1
    A=A+1
M=0
    A=A+1
M=0
    A=A+1
M=0
    A=A+1
M=0
    A=A+1
M=0
    //push constant 4001

@4001
D=A
@SP
M=M+1
A=M-1
M=D
//pop pointer 0

@SP
M=M-1
A=M
D=M

@3

M=D
//push constant 5001

@5001
D=A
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
//push constant 200

@200
D=A
@SP
M=M+1
A=M-1
M=D
//pop local 1

@SP
M=M-1
A=M
D=M

@R13
M=D

@1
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
//push constant 40

@40
D=A
@SP
M=M+1
A=M-1
M=D
//pop local 2

@SP
M=M-1
A=M
D=M

@R13
M=D

@2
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
//push constant 6

@6
D=A
@SP
M=M+1
A=M-1
M=D
//pop local 3

@SP
M=M-1
A=M
D=M

@R13
M=D

@3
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
//push constant 123

@123
D=A
@SP
M=M+1
A=M-1
M=D
//call Sys.add12 1

    //arg <- sp right now
    //arg
    //ret addr
    //saved lcl
    //saved arg
    //saved this
    //saved that
    //lcl
    //lcl
    //sp

    // ARG=SP
    //SP=arg+nargs
    //SP = retaddr
    //SP+1=LCL
    //SP+2=ARG
    //SP+3=this
    //SP+4=THAT
    //sp=sp+5
    
    // TEMP FOR LATER, R14=SP
    @1
    D=A
    @SP
    D=M-D
    @R14
    M=D
    
    //*SP = retaddr
    @i6

    D=A
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    //*SP=LCL
    @LCL
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=ARG
    @ARG
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=this
    @THIS
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1

    // *SP=THAT
    @THAT
    D=M
    @SP
    A=M
    M=D
    // SP += 1
    @SP
    M=M+1 
    
    // Arg = temp at R14
    @R14
    D=M
    @ARG
    M=D
    @i5

    0;JMP
    (i6)


//pop temp 0

@SP
M=M-1
A=M
D=M

@5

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
//push local 2


@2
D=A
@LCL
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//push local 3


@3
D=A
@LCL
D=D+M

A=D

D=M
@SP
M=M+1
A=M-1
M=D
//push local 4


@4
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
    //function Sys.add12 0
(i5)

    @SP
    D=M
    @LCL
    M=D

    @0
    D=A
    @SP
    M=D+M

    @LCL
    A=M-1
    //push constant 4002

@4002
D=A
@SP
M=M+1
A=M-1
M=D
//pop pointer 0

@SP
M=M-1
A=M
D=M

@3

M=D
//push constant 5002

@5002
D=A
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
//push constant 12

@12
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
    