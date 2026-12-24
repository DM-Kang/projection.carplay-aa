@ libCarPlayCore: _requestProcessInfo calls view_entry instead of the function that sends the /info answer. view_area may add
@ to the answer, then the stock function runs with the arguments it was given and returns to the stock caller.
    .syntax unified
    .thumb
    .section .text.cave, "ax"
    .global view_entry
    .thumb_func
view_entry:
    push {r0-r4, lr}
    mov r0, r2                @ the /info dictionary
    bl view_area
    pop.w {r0-r4, lr}
    .global view_send
view_send:
    .space 4                  @ b.w to the stock function, written by livepatch

    .global sys3
    .thumb_func
sys3:                         @ long sys3(nr, a, b, c)
    push {r7, lr}
    mov r7, r0
    mov r0, r1
    mov r1, r2
    mov r2, r3
    svc #0
    pop {r7, pc}

    .p2align 2
    .global table
table:
    .space 20 * 4             @ word i = target - table, written by livepatch
