# machin-wc

A **`wc` clone** written in **[machin](https://github.com/javimosch/machin)** (MFL): counts lines, words, and bytes of a file or stdin. Single native binary, links only libc.

Part of [**awesome-machin**](https://github.com/javimosch/awesome-machin) — the machin ecosystem.

## Why it exists (dogfooding)

machin's `input()` reads stdin **one line at a time, with the newline stripped** — so it can't reproduce the exact bytes of its input (it loses the trailing-newline distinction and any `\r`). A byte count therefore needs the raw bytes. Building this drove **`read_stdin`** into machin:

```machin
read_stdin()   // -> string : all of stdin, verbatim, until EOF (no line splitting)
```

machin-wc reads the whole input with `read_stdin` (or `read_file`), then counts in one pass. Its output matches coreutils `wc`.

## Build

Needs the [machin](https://github.com/javimosch/machin) compiler with `read_stdin` (v0.25.0+) on `PATH` and a C compiler.

```bash
./build.sh                          # → ./machin-wc
MACHIN=~/ai/machin/machin ./build.sh
```

## Use

```bash
machin-wc file.txt          # lines words bytes
cat file | machin-wc -l     # just the line count
printf 'no newline' | machin-wc -c   # exact byte count: 10
```

```
$ machin-wc README.md
  42  310 2014 README.md
```

Flags: `-l/--lines` · `-w/--words` · `-c/--bytes` (with none, prints all three) · `-h/--help`. Reads stdin when no file is given. Matches coreutils `wc` counts.

## Layout

```
machin-wc/
├── wc.src        # the counter (MFL)
├── flags.src     # vendored flag parser (canonical copy in machin/framework/)
├── build.sh      # encode flags.src + wc.src → compile to native
└── README.md
```
