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
    //push constant 4

@4
D=A
@SP
M=M+1
A=M-1
M=D
//call Main.fibonacci 1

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


//label END
(i4)
//goto END
@i4

    0;JMP
    //function Main.fibonacci 0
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
//push constant 2

@2
D=A
@SP
M=M+1
A=M-1
M=D
//lt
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
//if-goto N_LT_2

@SP
M=M-1
A=M
D=M
@i6

D;JNE
//goto N_GE_2
@i7

    0;JMP
    //label N_LT_2
(i6)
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
    //label N_GE_2
(i7)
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
//call Main.fibonacci 1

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
    @i8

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
    (i8)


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
//call Main.fibonacci 1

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
    @i2

    0;JMP
    (i9)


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
    