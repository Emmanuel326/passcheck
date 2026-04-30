section .text

    global print_str
    global print_newline
    global print_color_green
    global print_color_red
    global print_color_yellow
    global print_color_reset
    global print_number

    extern color_green,  color_green_len
    extern color_red,    color_red_len
    extern color_yellow, color_yellow_len
    extern color_reset,  color_reset_len
    extern newline,      newline_len

; print_str
; expects: rsi = address of string, rdx = length
print_str:
    mov     rax, 1
    mov     rdi, 1
    syscall
    ret

; print_newline
print_newline:
    mov     rax, 1
    mov     rdi, 1
    lea     rsi, [rel newline]
    mov     rdx, 1
    syscall
    ret

; print_color_green
print_color_green:
    mov     rax, 1
    mov     rdi, 1
    lea     rsi, [rel color_green]
    mov     rdx, color_green_len
    syscall
    ret

; print_color_red
print_color_red:
    mov     rax, 1
    mov     rdi, 1
    lea     rsi, [rel color_red]
    mov     rdx, color_red_len
    syscall
    ret

; print_color_yellow
print_color_yellow:
    mov     rax, 1
    mov     rdi, 1
    lea     rsi, [rel color_yellow]
    mov     rdx, color_yellow_len
    syscall
    ret

; print_color_reset
print_color_reset:
    mov     rax, 1
    mov     rdi, 1
    lea     rsi, [rel color_reset]
    mov     rdx, color_reset_len
    syscall
    ret

; print_number
; expects: rax = number to print
; uses stack to reverse digits
print_number:
    push    rbx
    push    rcx
    push    rdx
    push    rdi

    mov     rcx, 0          ; digit counter
    mov     rbx, 10         ; divisor

    cmp     rax, 0
    jne     .divide_loop

    ; handle zero explicitly
    push    0x30
    inc     rcx
    jmp     .print_loop

.divide_loop:
    cmp     rax, 0
    je      .print_loop
    xor     rdx, rdx
    div     rbx             ; rax = quotient, rdx = remainder
    add     rdx, 0x30       ; convert to ASCII
    push    rdx             ; push digit onto stack
    inc     rcx
    jmp     .divide_loop

.print_loop:
    cmp     rcx, 0
    je      .done
    pop     rdx
    push    rcx

    mov     [rsp - 8], dl   ; write digit to red zone
    mov     rax, 1
    mov     rdi, 1
    lea     rsi, [rsp - 8]
    mov     rdx, 1
    syscall

    pop     rcx
    dec     rcx
    jmp     .print_loop

.done:
    pop     rdi
    pop     rdx
    pop     rcx
    pop     rbx
    ret
