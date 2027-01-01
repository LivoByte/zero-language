# Zero

Zero is a small compiled programming language. Its compiler is written in Zero, so the project is self-hosting.

The compiler builds native programs for **64-bit Windows** and **x86-64 Linux**. The Windows workflow does not require WSL, Python, or NASM.

## Features

- Functions, variables, globals, and block-scoped variables
- Conditional statements and loops, including `break` and `continue`
- Structs, methods, enums, arrays, and maps
- Whole numbers, signed integers, and decimal numbers
- Text interpolation, printing, and file operations
- Imports and a standard library in `zerolib/`
- Checked arithmetic and conversions
- Error handling with `try`, `catch`, and `throw`
- Windows GUI controls
- A compiler written in Zero (`src/zc.zero`)

## Repository layout

- `src/zc.zero` — compiler source
- `bin/` — compiler binaries
- `zerolib/` — standard library modules
- `examples/` — example programs
- `tests/` — compiler and runtime test cases
- `tools/` — test runner
- `install.cmd`, `uninstall.cmd` — Windows setup scripts
- `install.sh`, `zero.sh` — Linux setup and launcher scripts

## Getting started

### Windows

1. Download or clone this repository.
2. Run `install.cmd` once.
3. Open Command Prompt in the project folder.
4. Compile and run an example:

```bat
zero examples\\hello.zero
hello.exe
```

You can also double-click a `.zero` file after installation to build and run it. Use **Right-click → Edit** to edit a source file.

To remove the installation, run `uninstall.cmd`.

### Linux

Run the installer:

```sh
sh install.sh
```

Compile and run an example:

```sh
~/.local/bin/zero examples/hello.zero
./hello
```

## Choosing a target

To build for a specific platform, put one of these directives on the first line of your main source file:

```zero
target windows
```

or:

```zero
target linux
```

## Examples

Start with the small programs in `examples/`:

- `hello.zero` — basic output
- `basics.zero` — everyday language and library features
- `arrays.zero` — arrays
- `shapes.zero` — structs and shapes
- `guess.zero` — random numbers and user interaction
- `window.zero` — Windows GUI
- `website.zero` — generating an HTML file
- `safety.zero` — checked conversions and arithmetic
- `full.zero` — a broader language example

GUI examples require Windows. The website example generates an HTML file; it does not start a web server.

## Standard library

Import library modules by name, for example:

```zero
import "math.zero"

fn main() {
    print(sqrt(81))
}
```

The available modules are in `zerolib/`. Examples include lists, maps, text utilities, decimal helpers, random numbers, date/time, file operations, GUI, and checked operations.

## Running tests

On Linux, run:

```sh
sh test.sh
```

The test runner accepts an optional compiler path:

```sh
sh test.sh ./bin/zc
```

## Notes

- Source files use the `.zero` extension.
- The `zero` launcher only accepts `.zero` files and writes the compiled program under the source file's base name.
- Windows GUI functionality is Windows-only.
- Raw memory and operating-system functions are low-level interfaces and are not checked like the safe language operations.

## License

No license file is currently included in this repository. Unless a license is added, the source is not granted an open-source license by default.
