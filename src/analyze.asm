section .text

    global analyze_password

    extern password
    extern pw_len

; analyze_password
; reads password buffer, populates result flags
; returns in registers:
;   r8  = length
;   r9  = has_upper (1/0)
;   r10 = has_lower (1/0)
;   r11 = has_digit (1/0)
;   r12 = has_symbol (1/0)
;   r13 = score (0-10)

analyze_password:
    push    rbx
    push    rcx

    ; load password address and length
    lea     rbx, [rel password]
    mov     r8,  [rel pw_len]

    ; zero out all flags and score
    xor     r9,  r9
    xor     r10, r10
    xor     r11, r11
    xor     r12, r12
    xor     r13, r13

    ; start loop
    xor     rcx, rcx

.loop:
    cmp     rcx, r8
    jge     .score

    movzx   r14, byte [rbx + rcx]

    ; check uppercase A-Z (65-90)
    cmp     r14, 65
    jl      .check_lower
    cmp     r14, 90
    jg      .check_lower
    mov     r9, 1
    jmp     .next

.check_lower:
    ; check lowercase a-z (97-122)
    cmp     r14, 97
    jl      .check_digit
    cmp     r14, 122
    jg      .check_digit
    mov     r10, 1
    jmp     .next

.check_digit:
    ; check digits 0-9 (48-57)
    cmp     r14, 48
    jl      .check_symbol
    cmp     r14, 57
    jg      .check_symbol
    mov     r11, 1
    jmp     .next

.check_symbol:
    cmp     r14, 33
    jl      .next
    cmp     r14, 47
    jle     .is_symbol
    cmp     r14, 58
    jl      .next
    cmp     r14, 64
    jle     .is_symbol
    cmp     r14, 91
    jl      .next
    cmp     r14, 96
    jle     .is_symbol
    cmp     r14, 123
    jl      .next
    cmp     r14, 126
    jle     .is_symbol
    jmp     .next

.is_symbol:
    mov     r12, 1

.next:
    inc     rcx
    jmp     .loop

.score:
    ; length scoring
    cmp     r8, 6
    jl      .add_flags

    cmp     r8, 8
    jl      .len_1
    cmp     r8, 12
    jl      .len_2
    cmp     r8, 16
    jl      .len_3
    cmp     r8, 20
    jl      .len_4

    ; 20+ chars = 5 points
    add     r13, 5
    jmp     .add_flags

.len_4:
    add     r13, 4
    jmp     .add_flags

.len_3:
    add     r13, 3
    jmp     .add_flags

.len_2:
    add     r13, 2
    jmp     .add_flags

.len_1:
    add     r13, 1

.add_flags:
    add     r13, r9
    add     r13, r10
    add     r13, r11
    add     r13, r12

    ; bonus if all four classes present
    mov     rax, r9
    and     rax, r10
    and     rax, r11
    and     rax, r12
    cmp     rax, 1
    jne     .done
    add     r13, 2

.done:
    pop     rcx
    pop     rbx
    ret
