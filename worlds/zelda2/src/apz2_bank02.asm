#org $8615, $8626 
    #word $7000 ; Change the East Hyrule desert large path pointer so that it doesn't overwrite the death valley item

#org $A960, $A970
; Stores the current town as the last checkpoint reached
SetTownAsCurCheckpoint:
    LDA $0748
    SEC
    SBC #$34
    STA $056C
    LDA $056B
    CMP #$09
    BCS .Skip ; Don't set the checkpoint when transitioning across OW maps

    LDA $561 ; Current room
    CMP #$18 ; Bagu
    BEQ .Skip
    CMP #$3C ; Tomb
    BEQ .Skip
;- We don't want to set the last checkpoint to bagu or king tomb
    CMP #$06 ; Saria west
    BNE .TownNormal
    LDA #$09
    BNE .SariaSet
.TownNormal:
    LDA $056B
    CLC
    ADC #$01
.SariaSet:
    STA $7A32
    LDA $706
    CMP #$02
    BNE .Skip
    LDA $7A32
    CLC
    ADC #$04 ; East towns
    STA $7A32
.Skip:
    LDA $0769
    JMP ReturnCode
;--------------------------
; Clears the current file ($19)'s AP memory
DeleteAPFile:
    TXA
    PHA
    LDA #$00
    LDY #$00
    LDX $19
.FindOffset:
    CPX #$00
    BEQ .HaveOffset
    DEX
    CLC
    ADC #$30
    JMP .FindOffset

.HaveOffset:
    TAY
    LDA #$00
.Loop:
    STA $7A50,Y ; Delete until done
    INY
    INX
    CPX #$30
    BNE .Loop


    PLA
    TAX
    LDA #$05
    JMP ReturnCode
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Better clearance of the Freeze Flag at the great palace gate
GPGateMoveClear:
    LDA $0524 ; Check if we're in a menu first
    BNE .SkipClear ; Don't try to clear this when a Menu is up (i.e. textboxes)
    LSR $DE
.SkipClear:
    LDA $0769
    JMP ReturnCode