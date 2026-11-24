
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
    
@3030
D=A
@SP
M=M+1
A=M-1
M=D

@SP
M=M-1
A=M
D=M

      @3
      
M=D

@3040
D=A
@SP
M=M+1
A=M-1
M=D

@SP
M=M-1
A=M
D=M

      @4
      
M=D

@32
D=A
@SP
M=M+1
A=M-1
M=D

@SP
M=M-1
A=M
D=M

  @R13
  M=D
  
    @2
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

@46
D=A
@SP
M=M+1
A=M-1
M=D

@SP
M=M-1
A=M
D=M

  @R13
  M=D
  
    @6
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


      @3
      
D=M
@SP
M=M+1
A=M-1
M=D


      @4
      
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


    @2
    D=A
    @THIS
    D=D+M
    
        A=D
        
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


    @6
    D=A
    @THAT
    D=D+M
    
        A=D
        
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
