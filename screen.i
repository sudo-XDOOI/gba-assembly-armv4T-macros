.macro set_mode mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r2, =#0xFFF8
	and r1, r1, r2 
	ldr r2, =#\mode
	add r1, r1, r2
	str r1, [r0]
.endm
	
.macro set_bg0 mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xFEFF
	and r1, r1, r3
	ldr r3, =#\mode
	lsl r3, r3, #8
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro set_bg1 mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xFDFF
	and r1, r1, r3 
	ldr r3, =#\mode
	lsl r3, r3, #9
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro set_bg2 mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xFBFF
	and r1, r1, r3 
	ldr r3, =#\mode
	lsl r3, r3, #10
	orr r1, r1, r3
	str r1, [r0]
.endm
	
.macro set_dim dim
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xFFBF
	and r1, r1, r3 
	ldr r3, =#\dim
	lsl r3, r3, #6
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro force_blank set
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xFF7F
	and r1, r1, r3 
	ldr r3, =#\set
	lsl r3, r3, #7
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro disp_sprite mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xEFFF
	and r1, r1, r3 
	ldr r3, =#\mode
	lsl r3, r3, #12
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro set_win0 mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xDFFF
	and r1, r1, r3 
	ldr r3, =#\mode
	lsl r3, r3, #13
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro set_win1 mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0xBFFF
	and r1, r1, r3 
	ldr r3, =#\mode
	lsl r3, r3, #14
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro set_win_sprite mode
	mov r0, #0x4000000
	ldr r1, [r0]
	ldr r3, =#0x7FFF
	and r1, r1, r3 
	ldr r3, =#\mode
	lsl r3, r3, #15
	orr r1, r1, r3
	str r1, [r0]
.endm

.macro clear_dispcnt
	mov r0, #0x4000000
	mov r1, #0x8
	ldr r2, [r0]
	and r1, r1, r2
	str r1, [r0]
.endm