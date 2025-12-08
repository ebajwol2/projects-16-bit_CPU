; Tetris-like Game Program
; A simple falling block game simulation
;
; Registers:
;   R1 = Current block position (X)
;   R2 = Current block position (Y)
;   R3 = Block type/color
;   R4 = Score counter
;   R5 = Game state (0=running, 1=paused, 2=game over)
;   R6 = Frame counter
;   R7 = Stack pointer

    ; Initialize game state
    LDI R1, 5          ; Start X position at 5
    LDI R2, 0          ; Start Y position at 0
    LDI R3, 1          ; Block type = 1
    LDI R4, 0          ; Score = 0
    LDI R5, 0          ; Game state = running
    LDI R6, 0          ; Frame counter = 0

MAIN_LOOP:
    ; Check if game is over
    ADD R0, R5, R0     ; Check game state
    BEQ GAME_OVER, R5, 2  ; If state == 2, game over
    
    ; Update frame counter
    ADD R6, R6, 1      ; Increment frame counter
    
    ; Move block down every 10 frames
    LDI R0, 10
    SUB R0, R6, R0     ; R0 = frame_counter - 10
    BNE SKIP_FALL, R0, 0  ; If not zero, skip falling
    
    ; Block falls down
    ADD R2, R2, 1      ; Y = Y + 1
    
    ; Check if block hit bottom (Y >= 15)
    LDI R0, 15
    SUB R0, R2, R0     ; R0 = Y - 15
    BLT SKIP_RESET, R0, 0  ; If Y < 15, skip reset
    
    ; Block hit bottom, reset position and increase score
    LDI R2, 0          ; Reset Y to 0
    ADD R4, R4, 1      ; Increment score
    LDI R6, 0          ; Reset frame counter
    
    ; Check if score reached 10 (win condition)
    LDI R0, 10
    SUB R0, R4, R0     ; R0 = score - 10
    BEQ GAME_OVER, R0, 0  ; If score == 10, game over
    
SKIP_RESET:
    LDI R6, 0          ; Reset frame counter after falling

SKIP_FALL:
    ; Simulate rendering delay (NOP operations)
    ADD R0, R0, R0     ; NOP
    ADD R0, R0, R0     ; NOP
    ADD R0, R0, R0     ; NOP
    
    ; Jump back to main loop
    JMP MAIN_LOOP

GAME_OVER:
    ; Set game state to game over
    LDI R5, 2          ; Game state = game over
    
    ; Final score display (store in memory)
    ST R4, 0(R0)       ; Store score at memory address 0
    
    ; Halt
    HALT

