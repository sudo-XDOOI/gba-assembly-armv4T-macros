.macro OA0 obj_ind, y_coord, col_mode=#0, obj_shape=#0, mosaic=#0, obj_mode=#0,  doub=#0, rot=#0
	mov r0, #0x07000000
	mov r1, #\obj_ind
	mov r2, #0x8
	mul r1, r1, r2
	add r0, r0, r1
	
	mov r1, #0x0
	mov r2, #0b\obj_shape
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\col_mode
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\mosaic
	add r1, r1, r2
	
	lsl r1, r1, #2
	mov r2, #0b\obj_mode
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\doub
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\rot
	add r1, r1, r2
	
	lsl r1, r1, #8
	mov r2, #\y_coord
	add r1, r1, r2
	
	lsl r1, r1, #16
	ldr r2, [r0]
	ldr r3, =#0xFFFF
	and r2, r2, r3
	add r1, r1, r2
	str r1, [r0]
.endm

.macro OA1 obj_ind, x_coord, obj_size=#0, rot=#0
	mov r0, #0x07000000
	mov r1, #\obj_ind
	mov r2, #8
	mul r1, r1, r2
	add r1, r1, #2
	add r0, r0, r1
	
	mov r1, #0
	mov r2, #\obj_size
	add r1, r1, r2
	
	lsl r1, r1, #5
	mov r2, #\rot
	add r1, r1, r2
	
	lsl r1, r1, #9
	ldr r2, =#\x_coord
	add r1, r1, r2
	
	ldr r2, [r0]
	ldr r3, =#0xFFFF
	and r2, r2, r3
	
	lsl r1, r1, #16
	add r1, r1, r2
	str r1, [r0]
.endm

.macro OA2 obj_ind, tile_no, priority=#0, palette=#0
    mov r0, #0x07000000
    ldr r1, =#\obj_ind
    mov r2, #8
    mul r1, r1, r2
    add r0, r0, r1, #4
    
    mov r1, #0
    ldr r2, =#\palette
    add r1, r1, r2
    
    lsl r1, r1, #2
    ldr r2, =#\priority
    add r1, r1, r2

    lsl r1, r1, #10
    ldr r2, =#\tile_no
    add r1, r1, r2

    ldr r2, [r0]
    ldr r3, #0xFFFF
    and r2, r2, r3

    lsl r1, r1, #16
    add r1, r1, r2
    str r1, [r0]
.endm

.macro OA3 obj_ind, sign, integer, fract
    mov r0, #0x07000000
    ldr r1, =#\obj_ind
    mov r2, #8
    mul r1, r1, r2
    add r0, r0, r1, #6

    mov r1, #0
    mov r2, #\sign
    add r1, r1, r2

    lsl r1, r1, #7
    ldr r2, =#\integer
    add r1, r1, r2

    lsl r1, r1, #8
    ldr r2, =#\fract
    add r1, r1, r2

    ldr r2, [r0]
    ldr r3, =#0xFFFF0000
    and r2, r2, r3
    add r1, r2, r1
    str r1, [r0]
.endm

.macro OA0_reg obj_ind, y_coord, col_mode=0, obj_shape=0, mosaic=0, obj_mode=0,  doub=0, rot=0
	mov r0, #0x07000000
	mov r1, #\obj_ind
	mov r2, #0x8
	mul r3, r1, r2
	mov r1, r3
	add r0, r0, r1
	
	mov r1, #0x0
	mov r2, #0b\obj_shape
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\col_mode
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\mosaic
	add r1, r1, r2
	
	lsl r1, r1, #2
	mov r2, #0b\obj_mode
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\doub
	add r1, r1, r2
	
	lsl r1, r1, #1
	mov r2, #\rot
	add r1, r1, r2
	
	lsl r1, r1, #8
	mov r2, \y_coord
	add r1, r1, r2
	
	lsl r1, r1, #16
	ldr r2, [r0]
	ldr r3, =#0xFFFF
	and r2, r2, r3
	add r1, r1, r2
	str r1, [r0]
.endm

.macro OA1_reg obj_ind, x_coord, obj_size=0, rot=0
	mov r0, #0x07000000
	mov r1, #\obj_ind
	mov r2, #8
	mul r3, r1, r2
	mov r1, r3
	add r1, r1, #2
	add r0, r0, r1
	
	mov r1, #0
	mov r2, #\obj_size
	add r1, r1, r2
	
	lsl r1, r1, #5
	mov r2, #\rot
	add r1, r1, r2
	
	lsl r1, r1, #9
	ldr r2, \x_coord
	add r1, r1, r2
	
	ldr r2, [r0]
	ldr r3, =#0xFFFF
	and r2, r2, r3
	
	lsl r1, r1, #16
	add r1, r1, r2
	str r1, [r0]
.endm



	
