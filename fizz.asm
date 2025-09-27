; fizzbuzz impl?
; print first arg for now
default rel

%define PTR_LENGTH 8
%define ARG_OFFSET 1

section .rodata

section .text
    global _start

_start:
    mov rax, 1                               ; write syscall
    mov rdi, 1                               ; stdout descriptor
    mov rsi, [rsp + PTR_LENGTH * (ARG_OFFSET + 1)] ; argv[1]

    call strlen

    mov rdx, 6                               ; get len later

    syscall

    mov rax, 60
    xor rdi, rdi
    syscall

_strlen:
    ; todo make strlen proc
    push rbp


    pop rbp
    ret
