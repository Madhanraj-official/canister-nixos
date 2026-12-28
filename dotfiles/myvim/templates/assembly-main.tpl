; ---------------------------------------------------------
; File        : {{*file_name*}}
; Author      : {{*author*}}
; Email       : {{*email*}}
; Date        : {{*date*}}
; Description : ASSEMBLY MAIN Template
; ---------------------------------------------------------

section .data

_start:
    ; {{*cursor*}}
    mov rax, 60
    mov rdi, 0
    syscall
{{*end*}}