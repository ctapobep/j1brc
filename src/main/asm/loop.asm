.global _main
.data
line: .asciz "Hello\n world\n"

.text

_main:
    adrp x2, line@page
    add x2, x2, line@pageoff

    mov w0, 0 ; long x0 = 0 ; int w0 = 0
;    mov x1, 1
;        lsl x1, x1, 30
;start_measure:
    mov x15, 0
main__loop:
    cmp x15, 13
    b.gt main__loopout

    ldrb w3, [x2, x15]
    cmp x3, '\n' ; 0xA
    b.ne main__skipincrement
    add x0, x0, 1
main__skipincrement:
    add x15, x15, 1
    b main__loop
main__loopout:
;    subs x1, x1, 1
;    b.ne start_measure
    mov w16, 1
    svc 0