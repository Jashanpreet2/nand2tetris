package main

import (
	"bytes"
	"fmt"
	"log"
	"os"
	"regexp"
	"strconv"
	"strings"
)

func isACmd(line []byte) bool {
	return len(line) > 0 && line[0] == '@'
}

func parseA(line []byte) uint16 {
	symbolOrAddress := string(bytes.TrimSpace(bytes.Split(line, []byte{'@'})[1]))
	if isAsciiLetter(symbolOrAddress[0]) {
		// It is a symbol
		if address, found := symbolToAddress[symbolOrAddress]; found {
			return address
		} else {
			address := nextAddress
			nextAddress += 1
			symbolToAddress[symbolOrAddress] = address
			return address
		}
	}
	// It is an address
	address, err := strconv.Atoi(symbolOrAddress)
	if err != nil {
		log.Fatal(err)
	}
	return uint16(address)
}

var jmpToBinary map[string]uint16 = map[string]uint16{
	"JGT": uint16(0b001),
	"JEQ": uint16(0b010),
	"JGE": uint16(0b011),
	"JLT": uint16(0b100),
	"JNE": uint16(0b101),
	"JLE": uint16(0b110),
	"JMP": uint16(0b111),
}

var symbolToAddress map[string]uint16 = map[string]uint16{
	"SP":     0,
	"LCL":    1,
	"ARG":    2,
	"THIS":   3,
	"THAT":   4,
	"R0":     0,
	"R1":     1,
	"R2":     2,
	"R3":     3,
	"R4":     4,
	"R5":     5,
	"R6":     6,
	"R7":     7,
	"R8":     8,
	"R9":     9,
	"R10":    10,
	"R11":    11,
	"R12":    12,
	"R13":    13,
	"R14":    14,
	"R15":    15,
	"SCREEN": 16384,
	"KBD":    24576,
}
var nextAddress uint16 = 16

func insertJmp(cmd *uint16, jmp []byte) {
	*cmd = *cmd | jmpToBinary[string(jmp)]
}

func insertDest(cmd *uint16, dest []byte) {
	dest = bytes.TrimSpace(dest)
	if *cmd&uint16(0b111_000) != 0 {
		log.Fatalf("cmd already has dest set\n")
	}
	if bytes.Contains(dest, []byte("M")) {
		*cmd = *cmd | uint16(0b001_000)
	}
	if bytes.Contains(dest, []byte("D")) {
		*cmd = *cmd | uint16(0b010_000)
	}
	if bytes.Contains(dest, []byte("A")) {
		*cmd = *cmd | uint16(0b100_000)
	}
}

func insertComp(cmd *uint16, comp []byte) {
	comp = bytes.TrimSpace(comp)
	if *cmd&uint16(0b1111111_000_000) != 0 {
		log.Fatalf("Cmd already has computation set")
	}
	s := string(comp)
	if s == "0" {
		*cmd = *cmd | 0b0101010_000_000
		return
	} else if s == "1" {
		*cmd = *cmd | 0b0111111_000_000
		return
	} else if s == "-1" {
		*cmd = *cmd | 0b0111010_000_000
		return
	} else if s == "D" {
		*cmd = *cmd | 0b0001100_000_000
		return
	}
	if strings.Contains(s, "A") && strings.Contains(s, "M") {
		log.Fatalf("Comp contains both A and M:\n %s", comp)
	}
	if strings.Contains(s, "M") {
		*cmd = *cmd | 0b1000000_000_000
	}

	if matched, err := regexp.MatchString("^[AM]$", s); matched {
		*cmd = *cmd | 0b110000_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if s == "!D" {
		*cmd = *cmd | 0b001101_000_000
	} else if matched, err := regexp.MatchString("^![AM]$", s); matched {
		*cmd = *cmd | 0b110001_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if s == "-D" {
		*cmd = *cmd | 0b001111_000_000
	} else if matched, err := regexp.MatchString("^-[AM]$", s); matched {
		*cmd = *cmd | 0b110011_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if s == "D+1" {
		*cmd = *cmd | 0b011111_000_000
	} else if matched, err := regexp.MatchString("^[AM]\\+1$", s); matched {
		*cmd = *cmd | 0b110111_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if s == "D-1" {
		*cmd = *cmd | 0b001110_000_000
	} else if matched, err := regexp.MatchString("^[AM]-1$", s); matched {
		*cmd = *cmd | 0b110010_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if matched, err := regexp.MatchString("^D\\+[AM]$", s); matched {
		*cmd = *cmd | 0b000010_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if matched, err := regexp.MatchString("^D-[AM]$", s); matched {
		*cmd = *cmd | 0b010011_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if matched, err := regexp.MatchString("^[AM]-D$", s); matched {
		*cmd = *cmd | 0b000111_000_000
	} else if err != nil {
		log.Fatal(err)
	} else if matched, err := regexp.MatchString("^D&[AM]$", s); matched {
		*cmd = *cmd | 0b000000_000_000 // Kept for symmetry
	} else if err != nil {
		log.Fatal(err)
	} else if matched, err := regexp.MatchString("^D\\|[AM]$", s); matched { // Potentially erroneous
		*cmd = *cmd | 0b010101_000_000
	} else if err != nil {
		log.Fatal(err)
	}
}

func parseB(line []byte) uint16 {
	var cmd uint16 = 0b111_0000000_000_000
	split := bytes.Split(line, []byte(";"))
	if len(split) > 1 {
		insertJmp(&cmd, split[1])
	}
	split = bytes.Split(split[0], []byte("="))
	if len(split) > 1 {
		insertDest(&cmd, split[0])
		insertComp(&cmd, split[1])
	} else {
		insertComp(&cmd, split[0])
	}
	return uint16(cmd)
}

func isAsciiLetter(c byte) bool {
	return (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
}

func preprocess(lines *[][]byte) {
	i := uint16(0)
	newLines := [][]byte{}
	for _, line := range *lines {
		line = bytes.TrimSpace(line)
		if len(line) == 0 || (len(line) > 2 && bytes.Equal(line[:2], []byte("//"))) {
			continue
		}
		if line[0] != '(' {
			newLines = append(newLines, line)
			i += 1
			continue
		}
		symbol := string(line[1 : len(line)-1])
		if _, found := symbolToAddress[symbol]; !found {
			symbolToAddress[symbol] = i
		}
	}
	*lines = newLines
}

func main() {
	filename := strings.Split(os.Args[1], ".")[0]
	buf, err := os.ReadFile(os.Args[1])
	if err != nil {
		log.Fatal(err)
	}

	lines := bytes.Split(buf, []byte{'\n'})
	preprocess(&lines)
	binary := []uint16{}
	f, err := os.OpenFile(filename+".myhack", os.O_CREATE, 0644)
	if err != nil {
		log.Fatal(err)
	}
	for _, line := range lines {
		if line[0] == '@' {
			binary = append(binary, parseA(line))
		} else {
			binary = append(binary, parseB(line))
		}
		f.WriteString(fmt.Sprintf("%016b\n", binary[len(binary)-1]))
	}
}
