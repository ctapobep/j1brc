.global _main
.data
    line: .asciz "Hello world\n"
    ; Declare a variable located right after the "line", so its address will be immediately after the "line".
    ; This way we'll iterate over characters stored at the addresses between "line" and "lineEnd"
    lineEnd:
.text

_main:
    mov w0, 0 ; int newLines = 0
;    mov x1, 1
;    lsl x1, x1, 30
;start_measure:
    adrp x2, line@page
        add x2, x2, line@pageoff
    adrp x14, lineEnd@page
        add x14, x14, lineEnd@pageoff
    sub x13, x14, 3 ; lineEndPremature
    main__loop:
        cmp x2, x13 ; curr > lineEndPremature?
            b.hs main__loopout
        ldrb w3, [x2]
        ldrb w4, [x2, 1]
        ldrb w5, [x2, 2]
        ldrb w6, [x2, 3]
        cmp w3, '\n' ; 0xA
            b.ne main__skipincrement0
            add x0, x0, 1
        main__skipincrement0:
            cmp w4, '\n' ; 0xA
                b.ne main__skipincrement1
                add x0, x0, 1
        main__skipincrement1:
            cmp w5, '\n' ; 0xA
                b.ne main__skipincrement2
                add x0, x0, 1
        main__skipincrement2:
            cmp w6, '\n' ; 0xA
                b.ne main__increment_i
                add x0, x0, 1
        main__increment_i:
            add x2, x2, 4
            b main__loop
    main__loopout:
        ; finish checking the last 3 elements:
        cmp x2, x14
            b.hs main__return
            ldrb w3, [x2], 1
            add x2, x2, 1
            cmp x3, '\n'
                b.ne main__unrolled_skipincrement0
                add x0, x0, 1
    main__unrolled_skipincrement0:
        cmp x2, x14
            b.hs main__return
            ldrb w3, [x2], 1
            add x2, x2, 1
            cmp x3, '\n'
                b.ne main__unrolled_skipincrement1
                add x0, x0, 1
    main__unrolled_skipincrement1:
        cmp x2, x14
            b.hs main__return
            ldrb w3, [x2], 1
            add x2, x2, 1
            cmp x3, '\n'
                b.ne main__return
                add x0, x0, 1
    main__return:
;        subs x1, x1, 1
;        b.ne start_measure
        mov w16, 1
        svc 0