# passcheck

A password strength analyzer written in **pure x86-64 assembly**.

No libc. No dependencies. Raw Linux syscalls only.

## Demo
Enter password: ********
Analyzing...
Length:    9
Uppercase: yes
Lowercase: yes
Numbers:   yes
Symbols:   yes
Strength:  [██████████]
Verdict:   VERY STRONG


## Build

```bash
# requires nasm and ld
make
./bin/passcheck
```

## Why

Most developers have never seen a useful tool written in raw assembly.
This is what it looks like when you go all the way down.

## What it checks

- Password length with weighted scoring
- Uppercase, lowercase, digit and symbol detection
- Composite strength score out of 10
- Color coded output with visual strength bar

## Tech

- Language: x86-64 NASM assembly
- Syscalls: sys_read, sys_write, sys_exit, sys_ioctl
- No runtime, no libc, no dependencies
- Terminal raw mode for hidden password input

