// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)
// The algorithm is based on repetitive addition.

//// Replace this comment with your code.
@curMask
M=1 		//Init mask to 1
@R2
M=0		    //Init sum to 0

(loop)
@curMask
D=M
@done
D;JEQ		//Exit, curMask==0
@curMask
D=M		//D=curMask
M=D+M		//curMask *= 2

@R0
D=D&M
@add
D;JNE		//curMask & A !=0, jump to add
@incB
0;JMP	
(add)
@R1
D=M
@R2
M=D+M		//Sum += B
(incB)
@R1
D=M
M=D+M
@loop
0;JMP
(done)