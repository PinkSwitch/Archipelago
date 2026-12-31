#org $B000, $1B010
NMIBankSkip:
    LDA $7B64
    BNE .LoadBankB

    LDA $0769
    JMP ReturnCode
.LoadBankB:
    LDA #$00
    STA $7B64
    LDA #$0B
    JMP ReturnCode