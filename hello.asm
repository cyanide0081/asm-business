default rel

section .rodata
    msg db "Hello, 世界!", 10 ; 10 = \n

section .text
    global main

main:
    mov rax, 1                ; write syscall
    mov rdi, 1                ; stdout (fd 1)
    lea rsi, msg
    mov rdx, 15               ; msg len
    syscall

    xor rax, rax
    ret
