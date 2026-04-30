global prompt,       prompt_len
global newline,      newline_len
global lbl_length,   lbl_length_len
global lbl_upper,    lbl_upper_len
global lbl_lower,    lbl_lower_len
global lbl_numbers,  lbl_numbers_len
global lbl_symbols,  lbl_symbols_len
global lbl_strength, lbl_strength_len
global lbl_verdict,  lbl_verdict_len
global str_yes,      str_yes_len
global str_no,       str_no_len
global str_weak,     str_weak_len
global str_fair,     str_fair_len
global str_strong,   str_strong_len
global str_vstrong,  str_vstrong_len
global color_red,    color_red_len
global color_green,  color_green_len
global color_yellow, color_yellow_len
global color_reset,  color_reset_len
global color_bold,   color_bold_len
global bar_filled,   bar_filled_len
global bar_empty,    bar_empty_len
global bar_open,     bar_open_len
global bar_close,    bar_close_len
global header,       header_len
global password
global pw_len

section .data

section .data

    ; prompts
    prompt          db  "Enter password: "
    prompt_len      equ $ - prompt

    newline         db  0x0a
    newline_len     equ 1

    ; analysis labels
    lbl_length      db  "  Length:    "
    lbl_length_len  equ $ - lbl_length

    lbl_upper       db  "  Uppercase: "
    lbl_upper_len   equ $ - lbl_upper

    lbl_lower       db  "  Lowercase: "
    lbl_lower_len   equ $ - lbl_lower

    lbl_numbers     db  "  Numbers:   "
    lbl_numbers_len equ $ - lbl_numbers

    lbl_symbols     db  "  Symbols:   "
    lbl_symbols_len equ $ - lbl_symbols

    lbl_strength    db  "  Strength:  "
    lbl_strength_len equ $ - lbl_strength

    lbl_verdict     db  "  Verdict:   "
    lbl_verdict_len equ $ - lbl_verdict

    ; yes/no responses
    str_yes         db  "yes", 0x0a
    str_yes_len     equ $ - str_yes

    str_no          db  "no", 0x0a
    str_no_len      equ $ - str_no

    ; strength verdicts
    str_weak        db  "WEAK", 0x0a
    str_weak_len    equ $ - str_weak

    str_fair        db  "FAIR", 0x0a
    str_fair_len    equ $ - str_fair

    str_strong      db  "STRONG", 0x0a
    str_strong_len  equ $ - str_strong

    str_vstrong     db  "VERY STRONG", 0x0a
    str_vstrong_len equ $ - str_vstrong

    ; ANSI color codes
    color_red       db  0x1b, "[31m"
    color_red_len   equ $ - color_red

    color_green     db  0x1b, "[32m"
    color_green_len equ $ - color_green

    color_yellow    db  0x1b, "[33m"
    color_yellow_len equ $ - color_yellow

    color_reset     db  0x1b, "[0m"
    color_reset_len equ $ - color_reset

    color_bold      db  0x1b, "[1m"
    color_bold_len  equ $ - color_bold

    ; progress bar characters
    bar_filled      db  0xe2, 0x96, 0x88
    bar_filled_len  equ $ - bar_filled

    bar_empty       db  0xe2, 0x96, 0x91
    bar_empty_len   equ $ - bar_empty

    bar_open        db  "  ["
    bar_open_len    equ $ - bar_open

    bar_close       db  "]", 0x0a
    bar_close_len   equ $ - bar_close

    ; header
    header          db  0x0a, "  Analyzing...", 0x0a, 0x0a
    header_len      equ $ - header

section .bss
    password        resb 128
    pw_len          resq 1
