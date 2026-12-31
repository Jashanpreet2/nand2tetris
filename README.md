# nand2tetris

My work for [nand2tetris](https://www.nand2tetris.org), a course where you build a computer from scratch. You start with NAND gates, build a CPU out of them, then write the software that lets it run programs in a high-level language.

The computer is called Hack. It's a 16-bit machine with its own assembly language. The high-level language is called Jack.

## How a program gets to the hardware

```
Jack code  ->  VM code  ->  Hack assembly  ->  binary  ->  CPU
       compiler    VM translator       assembler
```

## What's here

| Folder | What it is | Written in |
| --- | --- | --- |
| `1` | Basic logic gates: And, Or, Not, Xor, Mux, DMux | HDL |
| `2` | Adders and the ALU | HDL |
| `3` | Registers, RAM and the program counter | HDL |
| `4` | Two small programs: multiply two numbers, and fill the screen while a key is pressed | Hack assembly |
| `5` | Memory, CPU and the full computer | HDL |
| `6` | Assembler: turns Hack assembly into binary | Go |
| `translator` | VM translator: turns VM code into Hack assembly (projects 7 and 8) | Rust |
| `analyzer` | Syntax parser for Jack (project 10) | Rust |
| `compiler` | Copy of the parser that I'm turning into the full compiler | Rust |

Folders `7`, `8`, `10` and `11` hold the course's test programs for these tools. Folder `9` has the course's example Jack programs and the start of a Snake game.

## Status

Projects 1 to 8 and 10 are done. The compiler (project 11) is in progress: it parses Jack but doesn't generate VM code yet. The operating system (project 12) isn't started, so folder `12` only has the course's starter files.

## Running the tools

**Assembler**

```
cd 6
go run assembler.go max/Max.asm
```

Writes `max/Max.myhack`.

**VM translator**

```
cd translator
cargo run -- ../8/FunctionCalls/FibonacciElement
```

Takes a `.vm` file or a folder of them and writes one `.asm` file.

**Syntax parser**

See [compiler/README.md](compiler/README.md).

**Chips**

Open the `.hdl` files in the [nand2tetris web IDE](https://nand2tetris.github.io/web-ide/) and run the matching `.tst` script.
