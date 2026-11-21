// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.

// Runs an infinite loop that listens to the keyboard input. 
// When a key is pressed (any key), the program blackens the screen,
// i.e. writes "black" in every pixel. When no key is pressed, 
// the screen should be cleared.

//// Replace this comment with your code.
@24575
D=A
@SCREENEND
M=D
@INDEX
M=0
@8191
D=A
@MAXINDEX
M=D

(turnwhite)
@KBD
D=M
@turnblack
D;JNE

@SCREEN
D=A
@INDEX
D=D+M
A=D
M=0
@INDEX
D=M
@turnwhite
D;JEQ
@INDEX
M=M-1

@turnwhite
0;JMP


(turnblack)
@KBD
D=M

// Go to turning white if no key pressed
@turnwhite
D;JEQ

// Set the pixels to black
@SCREEN
D=A
@INDEX
D=D+M
A=D
M=-1

@INDEX
D=M
@MAXINDEX
D=D-M
@turnblack
D;JGT
@INDEX
M=M+1

// Restart
@turnblack
0;JMP
