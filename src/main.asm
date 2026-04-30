section .text

    global  _start

    extern  password
    extern  pw_len
    extern  prompt,       prompt_len
    extern  header,       header_len
    extern  lbl_length,   lbl_length_len
    extern  lbl_upper,    lbl_upper_len
    extern  lbl_lower,    lbl_lower_len
    extern  lbl_numbers,  lbl_numbers_len
    extern  lbl_symbols,  lbl_symbols_len
    extern  lbl_strength, lbl_strength_len
    extern  lbl_verdict,  lbl_verdict_len
    extern  str_yes,      str_yes_len
    extern  str_no,       str_no_len
    extern  str_weak,     str_weak_len
    extern  str_fair,     str_fair_len
    extern  str_strong,   str_strong_len
    extern  str_vstrong,  str_vstrong_len
    extern  bar_filled,   bar_filled_len
    extern  bar_empty,    bar_empty_len
    extern  bar_open,     bar_open_len
    extern  bar_close,    bar_close_len

    extern  print_str
    extern  print_newline
    extern  print_color_green
    extern  print_color_red
    extern  print_color_yellow
    extern  print_color_reset
    extern  print_number
    extern  analyze_password

section .bss
    termios_old     resb 60
    termios_new     resb 60

section .text

_start:
    ; print prompt
    lea     rsi, [rel prompt]
    mov     rdx, prompt_len
    call    print_str

    ; disable echo (raw mode) so password is hidden
    call    enable_raw_mode

; read password one char at a time until newline
    lea     rbx, [rel password]
    xor     r15, r15            ; r15 = character counter

.read_loop:
    mov     rax, 0              ; sys_read
    mov     rdi, 0              ; stdin
    lea     rsi, [rbx + r15]    ; write into password buffer at current offset
    mov     rdx, 1              ; read exactly one byte
    syscall

    ; check for newline or error
    cmp     rax, 0
    jle     .read_done
    movzx   rax, byte [rbx + r15]
    cmp     rax, 0x0a           ; newline?
    je      .read_done
    cmp     rax, 0x0d           ; carriage return?
    je      .read_done

    inc     r15
    cmp     r15, 127            ; max buffer size guard
    jl      .read_loop

.read_done:
    ; save length
    lea     rbx, [rel pw_len]
    mov     [rbx], r15

    ; restore terminal
    call    disable_raw_mode

    ; print newline after hidden input
    call    print_newline

    ; print header
    lea     rsi, [rel header]
    mov     rdx, header_len
    call    print_str

    ; run analysis
    call    analyze_password
    ; r8  = length
    ; r9  = has_upper
    ; r10 = has_lower
    ; r11 = has_digit
    ; r12 = has_symbol
    ; r13 = score

    ; save results
    push    r13
    push    r12
    push    r11
    push    r10
    push    r9
    push    r8

    ; print length label
    lea     rsi, [rel lbl_length]
    mov     rdx, lbl_length_len
    call    print_str
    mov     rax, r8
    call    print_number
    call    print_newline

    ; print uppercase
    lea     rsi, [rel lbl_upper]
    mov     rdx, lbl_upper_len
    call    print_str
    cmp     r9, 1
    je      .upper_yes
    call    print_color_red
    lea     rsi, [rel str_no]
    mov     rdx, str_no_len
    call    print_str
    call    print_color_reset
    jmp     .print_lower
.upper_yes:
    call    print_color_green
    lea     rsi, [rel str_yes]
    mov     rdx, str_yes_len
    call    print_str
    call    print_color_reset

    ; print lowercase
.print_lower:
    lea     rsi, [rel lbl_lower]
    mov     rdx, lbl_lower_len
    call    print_str
    cmp     r10, 1
    je      .lower_yes
    call    print_color_red
    lea     rsi, [rel str_no]
    mov     rdx, str_no_len
    call    print_str
    call    print_color_reset
    jmp     .print_numbers
.lower_yes:
    call    print_color_green
    lea     rsi, [rel str_yes]
    mov     rdx, str_yes_len
    call    print_str
    call    print_color_reset

    ; print numbers
.print_numbers:
    lea     rsi, [rel lbl_numbers]
    mov     rdx, lbl_numbers_len
    call    print_str
    cmp     r11, 1
    je      .numbers_yes
    call    print_color_red
    lea     rsi, [rel str_no]
    mov     rdx, str_no_len
    call    print_str
    call    print_color_reset
    jmp     .print_symbols
.numbers_yes:
    call    print_color_green
    lea     rsi, [rel str_yes]
    mov     rdx, str_yes_len
    call    print_str
    call    print_color_reset

    ; print symbols
.print_symbols:
    lea     rsi, [rel lbl_symbols]
    mov     rdx, lbl_symbols_len
    call    print_str
    cmp     r12, 1
    je      .symbols_yes
    call    print_color_red
    lea     rsi, [rel str_no]
    mov     rdx, str_no_len
    call    print_str
    call    print_color_reset
    jmp     .print_bar
.symbols_yes:
    call    print_color_green
    lea     rsi, [rel str_yes]
    mov     rdx, str_yes_len
    call    print_str
    call    print_color_reset

    ; print strength bar
.print_bar:
    lea     rsi, [rel lbl_strength]
    mov     rdx, lbl_strength_len
    call    print_str

    lea     rsi, [rel bar_open]
    mov     rdx, bar_open_len
    call    print_str

    pop     r8
    pop     r9
    pop     r10
    pop     r11
    pop     r12
    pop     r13

; clamp score to 10
    cmp     r13, 10
    jle     .no_clamp
    mov     r13, 10
.no_clamp:

.bar_loop:
    cmp     r13, 0
    je      .bar_empty_start
    push    r13
    call    print_color_green
    lea     rsi, [rel bar_filled]
    mov     rdx, bar_filled_len
    call    print_str
    call    print_color_reset
    pop     r13
    dec     r13
    jmp     .bar_loop

.bar_empty_start:
    mov     r14, 10
    sub     r14, r13
    cmp     r14, 0
    jle     .bar_done

.bar_empty_loop:
    cmp     r14, 0
    je      .bar_done
    push    r14
    call    print_color_red
    lea     rsi, [rel bar_empty]
    mov     rdx, bar_empty_len
    call    print_str
    call    print_color_reset
    pop     r14
    dec     r14
    jmp     .bar_empty_loop
.bar_done:
    lea     rsi, [rel bar_close]
    mov     rdx, bar_close_len
    call    print_str

    ; print verdict
    lea     rsi, [rel lbl_verdict]
    mov     rdx, lbl_verdict_len
    call    print_str

cmp     r13, 4
    jl      .verdict_weak
    cmp     r13, 6
    jl      .verdict_fair
    cmp     r13, 9
    jl      .verdict_strong

    call    print_color_green
    lea     rsi, [rel str_vstrong]
    mov     rdx, str_vstrong_len
    call    print_str
    call    print_color_reset
    jmp     .exit

.verdict_weak:
    call    print_color_red
    lea     rsi, [rel str_weak]
    mov     rdx, str_weak_len
    call    print_str
    call    print_color_reset
    jmp     .exit

.verdict_fair:
    call    print_color_yellow
    lea     rsi, [rel str_fair]
    mov     rdx, str_fair_len
    call    print_str
    call    print_color_reset
    jmp     .exit

.verdict_strong:
    call    print_color_green
    lea     rsi, [rel str_strong]
    mov     rdx, str_strong_len
    call    print_str
    call    print_color_reset

.exit:
    call    print_newline
    mov     rax, 60
    xor     rdi, rdi
    syscall

; enable raw mode — hides keystrokes while typing password
enable_raw_mode:
    ; tcgetattr(0, &termios_old)
    mov     rax, 16             ; sys_ioctl
    mov     rdi, 0              ; stdin
    mov     rsi, 0x5401         ; TCGETS
    lea     rdx, [rel termios_old]
    syscall

    ; copy old to new
    lea     rsi, [rel termios_old]
    lea     rdi, [rel termios_new]
    mov     rcx, 60
    rep     movsb

    ; clear ECHO and ICANON flags in c_lflag (byte 12)
    lea     rax, [rel termios_new]
    mov     bl, byte [rax + 12]
    and     bl, 0xF5            ; clear bit 3 (ECHO) and bit 1 (ICANON) -> ~0x0A = 0xF5
    mov     byte [rax + 12], bl

    ; tcsetattr(0, TCSANOW, &termios_new)
    mov     rax, 16
    mov     rdi, 0
    mov     rsi, 0x5402         ; TCSETS
    lea     rdx, [rel termios_new]
    syscall
    ret

; restore terminal to original state
disable_raw_mode:
    mov     rax, 16
    mov     rdi, 0
    mov     rsi, 0x5402         ; TCSETS
    lea     rdx, [rel termios_old]
    syscall
    ret
