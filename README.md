# 🔐 passcheck

> A password strength analyzer written in **pure x86-64 assembly**  
> No libc. No runtime. No dependencies.  
> Just raw syscalls running directly on the metal.

---

## ✨ Overview

Every password checker you’ve ever used sits on top of layers:

- Frameworks  
- Runtimes  
- Garbage collectors  
- libc  

**`passcheck` strips all of that away.**

It talks **directly to the Linux kernel**.

Every character comparison, every printed byte, every hidden keypress —  
written manually in assembly.

No helpers. No safety nets. Just raw control.

---

## 🚀 Features

- ⚡ Pure x86-64 assembly
- 🧩 Zero dependencies
- 🔒 Hidden password input (no terminal echo)
- 📊 Strength analysis with scoring
- 📉 Extremely small binary

---

## 🖥️ Example
Enter password:

Analyzing...

Length: 9
Uppercase: yes
Lowercase: yes
Numbers: yes
Symbols: yes
Strength: [██████████░░░░░░░░░░]
Verdict: STRONG



---

## 🛠️ Build & Run

### Requirements

- `nasm`
- `ld` (binutils)

### Install

```bash
# Arch
sudo pacman -S nasm

# Debian / Ubuntu
sudo apt install nasm binutils


## Build

git clone https://github.com/YOURUSERNAME/passcheck
cd passcheck
make

Platform

Linux x86-64 only.

Not a limitation — the point.

Run
./bin/passcheck

License

MIT


