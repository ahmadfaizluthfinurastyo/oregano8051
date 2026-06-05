.module bubble_sort_8bit

.area CODE (ABS)
.org 0x0000

start:
    mov 0x30,#0xB6
    mov 0x31,#0x3A
    mov 0x32,#0x0F
    mov 0x33,#0xC4
    mov 0x34,#0x55
    mov 0x35,#0x91
    mov 0x36,#0x08
    mov 0x37,#0x7D

    mov r7,#0x07

outer:
    mov r0,#0x30
    mov r6,#0x07

inner:
    mov a,@r0
    mov b,a
    inc r0
    mov a,@r0
    mov r5,a

    clr c
    subb a,b
    jnc noswap

    mov a,b
    mov @r0,a
    dec r0
    mov a,r5
    mov @r0,a
    inc r0

noswap:
    djnz r6,inner
    djnz r7,outer

done:
    sjmp done
