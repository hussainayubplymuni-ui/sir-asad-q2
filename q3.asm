; question 3

section .data
    A db 2, 4, 6, 8, 10, 12, 14, 16, 18, 20
    C db 4, 6, 8, 10, 12, 14, 16, 18, 20, 22
    B times 10 db 0

section .text
    global _main

_main:
    lea r8, [rel A]
    lea r9, [rel C]
    lea r10, [rel B]
    mov r11, 0                   ; i = 0

next:
    ; A[i] * 3 + 1
    movzx eax, byte [r8 + r11]
    mov ecx, 3
    mul ecx
    add eax, 1
    mov esi, eax                 ; total so far

    ; C[i] * 2 + 1
    movzx eax, byte [r9 + r11]
    mov ecx, 2
    mul ecx
    add eax, 1
    add esi, eax

    ; (A[i] + C[i]) / 2
    movzx eax, byte [r8 + r11]
    movzx edi, byte [r9 + r11]
    add eax, edi
    mov edx, 0                   ; clear edx before div
    mov ecx, 2
    div ecx
    add esi, eax

    mov [r10 + r11], sil         ; B[i] = total

    inc r11
    cmp r11, 10
    jl next

    movzx eax, byte [r10 + 9]    ; return B[9]
    ret
