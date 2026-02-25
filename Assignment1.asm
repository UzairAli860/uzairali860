; ------------------------------------------------------------
; 8086 Register Demonstration Program
; Demonstrates usage of:
; AX, BX, CX, DX
; SP, BP
; SI, DI
; CS, DS, SS, ES
; IP (automatically used by CPU)
; ------------------------------------------------------------

.MODEL SMALL
.STACK 100H            ; SS = Stack Segment register
.DATA
msg DB 'HELLO$'       ; Data for string operation

.CODE
MAIN PROC

    ; ---------------------------
    ; Segment Registers
    ; ---------------------------
    MOV AX, @DATA     ; AX (Accumulator) used to load data segment address
    MOV DS, AX        ; DS (Data Segment) initialized
    MOV ES, AX        ; ES (Extra Segment) initialized

    ; ---------------------------
    ; General Purpose Registers
    ; ---------------------------
    MOV AX, 5         ; AX (Accumulator) - arithmetic operations
    MOV BX, 3         ; BX (Base Register) - base addressing
    ADD AX, BX        ; AX = AX + BX

    ; ---------------------------
    ; Count Register (Loop)
    ; ---------------------------
    MOV CX, 3         ; CX (Count Register) used as loop counter

LOOP_LABEL:
    DEC CX            ; Decrease counter
    JNZ LOOP_LABEL    ; Loop until CX = 0

    ; ---------------------------
    ; Data Register (I/O Example)
    ; ---------------------------
    MOV DX, OFFSET msg ; DX holds address for output (Data Register)
    MOV AH, 09H        ; AH function for displaying string
    INT 21H            ; Interrupt call (DX used for output)

    ; ---------------------------
    ; Index Registers (String Operation)
    ; ---------------------------
    MOV SI, OFFSET msg ; SI (Source Index) ? source address
    MOV DI, OFFSET msg ; DI (Destination Index) ? destination address

    ; ---------------------------
    ; Pointer Registers (Stack Example)
    ; ---------------------------
    MOV AX, 1000H
    PUSH AX            ; SP (Stack Pointer) automatically decreases
    MOV BP, SP         ; BP (Base Pointer) copies stack pointer value
    POP AX             ; SP automatically increases

    ; ---------------------------
    ; Instruction Pointer (IP)
    ; ---------------------------
    ; IP automatically holds address of next instruction
    ; It changes automatically after every instruction execution

    ; ---------------------------
    ; Code Segment (CS)
    ; ---------------------------
    ; CS automatically points to code segment
    ; Cannot modify directly in normal program

    ; Program Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN



