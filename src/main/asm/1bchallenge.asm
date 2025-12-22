.global:
.text:

countNewLines:
    sub sp, sp, 0x30
    stp x29, x30, [sp, 0x20]
    ldr w8, 0x115bf64b4
    ldr w9, [x28, 0x20]
    cmp x8, x9
        b.eq countNewLines__start ; WHY? it's the next line anyway..
countNewLines__start:
    mov w0, wzr ; newLines = 0
    cmp x2, 0 ; if(limit == 0) -> return
        b.eq countNewLines__return
    ldr w11, [x1, 0xc] ; implicit exception: if address isn't allocated (null) -> SEGFAULT
    xstw x10, w2
    sub x12, x10, 7
    mov x8, -0x80000000
    cmp x12, x8 ;
    mov x13, -0x80000000
    csel x12, x13, x12, lt
    mov w16, x12 ; TODO
    sub x10, x10, 1 ; limit--, making it arrayEndIdx
    sxtw x12, w11 ; array.length
    mov w3, 1 ; TODO
    cbz w11, 0x115bf6478 ; if (array.length == 0) jump to IndexOutOfBoundsException?
    cmp x10, x12 ; arrayEndIdx >= len, jump to IndexOutOfBoundsException?
        b.ge IndexOutOfBoundsException
    ldrsb w10, [x1, 0x10] ; array[0]
    cmp w10, 0xA ; if(array[0] == '\n')
        b countNewLines__return ; TODO: WHY? WTF?
    cmp w16, 1 ; comparing limit to 1? hm..
        b where?? ; TODO
    mov w1, 0x1f40 ; TODO jump to exception?
    b 0x115bf640c ; TODO
    add w0, w0, 1 ; newLines++
    ; TODO:
    cmp w4, 0xA
        b
    cmp w5, 0xA
        b
    cmp w17, 0xA
        b
    cmp w13, 0xA
        b
countNewLines__return:
    ret