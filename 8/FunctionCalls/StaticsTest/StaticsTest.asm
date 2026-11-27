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
    //push constant 6

@6
D=A
@SP
M=M+1
A=M-1
M=D
//push constant 8

@8
D=A
@SP
M=M+1
A=M-1
M=D
//call Class1.set 2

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
    @2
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


//pop temp 0

@SP
M=M-1
A=M
D=M

@5

M=D
//push constant 23

@23
D=A
@SP
M=M+1
A=M-1
M=D
//push constant 15

@15
D=A
@SP
M=M+1
A=M-1
M=D
//call Class2.set 2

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
    @2
    D=A
    @SP
    D=M-D
    @R14
    M=D
    
    //*SP = retaddr
    @i5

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
    @i4

    0;JMP
    (i5)


//pop temp 0

@SP
M=M-1
A=M
D=M

@5

M=D
//call Class1.get 0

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
    @i7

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
    @i6

    0;JMP
    (i7)


//call Class2.get 0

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
    @i9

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
    @i8

    0;JMP
    (i9)


//label END
(i10)
//goto END
@i10

    0;JMP
    //function Class1.set 0
(i2)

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
//pop static 1

@SP
M=M-1
A=M
D=M

@17

M=D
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
//pop static 2

@SP
M=M-1
A=M
D=M

@18

M=D
//push constant 0

@0
D=A
@SP
M=M+1
A=M-1
M=D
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
    //function Class1.get 0
(i6)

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
    //push static 1


@17

D=M
@SP
M=M+1
A=M-1
M=D
//push static 2


@18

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
    //function Class2.set 0
(i4)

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
//pop static 3

@SP
M=M-1
A=M
D=M

@19

M=D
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
//pop static 4

@SP
M=M-1
A=M
D=M

@20

M=D
//push constant 0

@0
D=A
@SP
M=M+1
A=M-1
M=D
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
    //function Class2.get 0
(i8)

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
    //push static 3


@19

D=M
@SP
M=M+1
A=M-1
M=D
//push static 4


@20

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
    