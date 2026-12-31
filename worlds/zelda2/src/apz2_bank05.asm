;;;;;;;;;
#org $A2A1, $162B1
    JMP FlashPalaceBarrier
;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;
#org $AE96, $16EA6
    JMP RefreshTitleLogo
;;;;;;;;;;;;;;;;;
#org $B2B9, $172C9
    JMP LoadAPFile_switch

#org $B978, $17988
    JMP InitAPFile
;;;;;;;;;;;;;;;;
#org $B466, $17476
    JSR DeleteAPFile_switch
    NOP
    NOP ; Don't override 0
;;;;;;;;;;;;;;;;;;;;
#org $A23D, $1624D
    NOP ; Get rid of the original check for the Great Palace crystals.
    NOP ; I need to do a distance/text check, so I've moved the check later in the code

#org $A243, $16253
    JMP CheckCrystalsForPalace_switch

#org $A2BD, $162CD
    JMP GreatPalaceGateMovementClear_switch
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
#org $97E8, $157F8
    JMP CheckCrystalsForBoss_switch
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
#org $9AE1, $15AF1
    JSR DisableItemsAfterDarklink

#org $9897, $158A7
    JMP DarkLinkDoesntDisableFreeze
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
#org $A52E, $1653E
    ; Great Palace
    JMP PalaceBottleBankswitch
;;;;;;;;;;;;;;;;
; Remove the two useless doors in Three-Eye
#org $BBCC, $17BDC
    #byte $5F ; Lower

#org $BBD3, $17BE3
    #byte $DF ; Upper

;;;;;;;;;;;;;;;;;;;;;;;;
#org $BDC0, $17DD0
; This write flag causes VRAM Buffer updates for Server Items to occasionally fail.
FlashPalaceBarrier:
    LDA $7A11
    BNE .Skip
    LDA #$01
    STA $0725
.Skip:
    RTS
;;;;;;;;;;;;;;;;;;;
LoadTitleLogo:
    LDA $073E ; are we on the title screen
    BNE .Skip

    TYA
    PHA
    TXA
    PHA
    JSR RenderLogoFull
    PLA
    TAX
    PLA
    TAY
.Skip:
    JMP $D2EC
;---------------
TitleTilePlacements:
    #byte $48, $68, $51, $71
BaseTitleTiles:
    #byte $80, $81, $8E, $8F
VersionNumberTiles_front:
    #byte $D2, $CF, $D0, $FF ; Logo shown on first load

RenderLogoFull:
    LDX #$00
.Loop:
    LDA #$23
    STA $2006
    LDA TitleTilePlacements,X
    STA $2006
    LDA BaseTitleTiles,X
    LDY #$00
    JSR LoadLogoRow
    INX
    CPX #$04
    BNE .Loop
;--------------
; Display version logo
    LDA #$23
    STA $2006
    LDA #$92
    STA $2006
    LDY #$00
.NextTile:
    LDA VersionNumberTiles_front,Y
    CMP #$FF
    BEQ .Exit
    STA $2007
    INY
    BNE .NextTile
.Exit:
    RTS
;--------------------


; Loads a row of the AP logo
LoadLogoRow:
    LDY #$00
.Loop:
    STA $2007
    CPY #$06
    BEQ .Done
    INY
    CLC
    ADC #$02
    BNE .Loop
.Done:
    RTS
;;;;;;;;;;;;;;;;;;;;;;;
VersionNumberTiles:
    #byte $F4, $F4, $F4, $F4, $F4
    #byte $D0, $CF, $D2, $F4 ; 2.0 - Logo shown when scrolling back up

;Stores the title to 305 so it can be rendered by the scroll
RefreshTitleLogo:
    LDA $31
    CMP #$1A
    BEQ .LoadLogoTop
    CMP #$1B
    BEQ .LoadLogoBottom
    CMP #$1C
    BEQ .LoadVerNum
.LoadNormal:
    LDA $AC11,Y
    JMP $AE99
.LoadLogoBottom:
    LDA #$71
    BNE .Cont
.LoadLogoTop:
    LDA #$70
.Cont:
    CPY #$11
    BCS .LoadRight

    CPY #$0F
    BCS .LoadNormal
    CPY #$08
    BCC .LoadNormal
    PHA
    TYA
    ASL
    STA $00
    PLA
    CLC
    ADC $00
    STA $305,Y
    JMP $AE99
.LoadRight:
    CPY #$18
    BCS .LoadNormal
    TYA
    ASL
    STA $01
;--------------
    LDA $31
    SEC
    SBC #$1A
    STA $00
    LDA #$6C
    CLC
    ADC $00
    CLC
    ADC $01
    JMP $AE99
.LoadVerNum:
    CPY #$11
    BCC .VerBlank
    CPY #$1A
    BCS .VerBlank
    STY $00
    STX $01
    LDX #$00
.TileLoop:
    CPY #$19
    BCS .GetTile
    INX
    INY
    JMP .TileLoop

.GetTile:
    LDA VersionNumberTiles,X
    LDY $00
    LDX $01
    JMP $AE99
.VerBlank:
    JMP .LoadNormal
;;;;;;;;;;;;;;;;;;;;
LoadAPFile_switch:
    JSR $B911
    LDA #<LoadAPFile
    STA $00
    LDA #>LoadAPFile
    STA $01
    LDA #$0B
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;
; Zeros out the relevant AP file memory when a file is initialized
InitAPFile:
    CPY #$31 ; This is the start of the data, only init APmem once
    BEQ .APInitAndSwitch
.RegFileInit:
    LDA $BAE3,Y
    JMP $B97B
.APInitAndSwitch:
    LDA #<APFileInit_BankB
    STA $7B69
    LDA #>APFileInit_BankB
    STA $7B6A
    LDA #$0B
    JSR LoadWithoutZero
    JMP .RegFileInit
;;;;;;;;;;;;;;;;;;;;;;;
LoadStandingPalaceItems_GreatPalace:
    LDA #<LoadStandingPalaceItems
    STA $00
    LDA #>LoadStandingPalaceItems
    STA $01
    LDA #$0B
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;
DeleteAPFile_switch:
    LDA $BAD1,X
    STA $00
    LDA #<DeleteAPFile
    STA $7B69
    LDA #>DeleteAPFile
    STA $7B6A
    LDA #$02
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;;;;;
CheckCrystalsForPalace_switch:
    LDA #<CheckCrystalsForPalace
    STA $00
    LDA #>CheckCrystalsForPalace
    STA $01
    LDA #$0B
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;;
GreatPalaceGateMovementClear_switch:
    CMP #$E2
    BNE .Ret
    LDA #<GPGateMoveClear
    STA $00
    LDA #>GPGateMoveClear
    STA $01
    LDA #$02
    JMP LoadNewBank
.Ret:
    JMP $A2C4
;;;;;;;;;;;;;;;;;;;;;;;;;
CheckCrystalsForBoss_switch:
    LDA #<CheckCrystalsForLink
    STA $00
    LDA #>CheckCrystalsForLink
    STA $01
    LDA #$0B
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;;;
; Disable item receiving after the final blow is dealt to Dark Link.
DisableItemsAfterDarklink:
    LDA $C2
    BNE .OnlyDisableOnDefeat
    LDA #$10 ; Use bit 0x10 of the InBoss flag to signify no more items should be received
    STA $7B65
.OnlyDisableOnDefeat:
    JMP $DC91
;;;;;;;;;;;;;;;;;;;
; Stop Dark Link from constantly turning *off* the freeze flag
DarkLinkDoesntDisableFreeze:
    CPY #$00
    BNE .Skip
    LDA $7A14 ; unless we're NOT in a menu
    BNE .Skip
    STY $DE
.Skip:
    LDA #$01
    JMP $989B
;;;;;;;;;;;;;;;;;;;;
PalaceBottleBankswitch:
    LDA #<GetHiddenBottleItem_great
    STA $00
    LDA #>GetHiddenBottleItem_great
    JMP LoadBankB

#org $9447, $15457
    #word LoadStandingPalaceItems_GreatPalace