# Jack syntax parser

A parser for Jack, the small object-oriented language from [nand2tetris](https://www.nand2tetris.org). It reads `.jack` files and writes the parse tree as XML. Written in Rust.

This is the front half of a compiler. The back half, which turns the parse tree into VM code, isn't written yet.

## Example

This statement:

```
let x = y + 1;
```

becomes:

```xml
<letStatement>
<keyword> let </keyword>
<identifier> x </identifier>
<symbol> = </symbol>
<expression>
<term>
<identifier> y </identifier>
</term>
<symbol> + </symbol>
<term>
<integerConstant> 1 </integerConstant>
</term>
</expression>
<symbol> ; </symbol>
</letStatement>
```

## How it works

1. **Tokenizer** (`src/tokenizer.rs`): one regex with a named group for each kind of token (keyword, symbol, integer, string, identifier). Comments and whitespace are dropped.
2. **Parser** (`src/compilationengine.rs`): recursive descent, with roughly one function per grammar rule. `compile_while`, for example, expects `while ( expression ) { statements }` and calls `compile_expression` and `compile_statements` for the inner parts.

Most rules can be picked by looking at the current token. The exception is a name inside an expression, which could be a variable (`x`), an array access (`x[i]`) or a call (`x.f()`, `f()`). There the parser looks one token further to decide.

Jack has no operator precedence, so `a + b * c` is read left to right.

If the code doesn't match the grammar, the parser stops with a panic. There is no error recovery.

`src/symboltable.rs` tracks each variable's type, kind and index. It's for the VM code step and isn't used yet.

## Running it

```
cargo run -- path/to/File.jack
cargo run -- path/to/folder
```

For each `File.jack` it writes two files in the same folder:

- `FileT.xml`: the list of tokens
- `File.xml`: the parse tree

These overwrite any existing files with those names. The `10` folder has the course's expected output under the same names, so copy the `.jack` files somewhere else before trying it on them.

## Testing

The output matches the course's expected XML for all the Project 10 programs (`ArrayTest`, `ExpressionLessSquare` and `Square`), ignoring whitespace.
