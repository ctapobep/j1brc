.global _main
.data
line: .asciz "Hello\n world\n"

.text

_main:
    adrp x0, line@page
    add x0, x0, line@pageoff
    mov x1, 13
    bl countNewLines
    mov w16, 1
    svc 0

countNewLines:
    stp x28, x29, [sp, -16]!
    mov x28, sp

    mov x2, x0
    mov x0, 0
    mov x15, 0
countNewLines_loop:
    cmp x15, x1
    b.gt countNewLines__loopout

    ldrb w3, [x2, x15]
    cmp x3, '\n' ; 0xA
    b.ne main__skipincrement
    add x0, x0, 1
main__skipincrement:
    add x15, x15, 1
    b countNewLines_loop
countNewLines__loopout:
    ldp x28, x29, [sp], 16
    ret