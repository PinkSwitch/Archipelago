;This code bank file is entirely dedicated to loading normal Palace graphics.

#org $8000, $24010
SprData_PalaceEnem1:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal1enm.bin" ; 8C60-909F, + 9300-95B0 ; Check this, should be 7F on the first one's endrange...
    #else
        #pad SprData_PalaceEnem1 + $6E0, $69
    #endif
SprData_PalaceEnem2:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal2enm.bin" ; 18C60-1907F, + 19300-195B0
    #else
        #pad SprData_PalaceEnem2 + $6E0, $69
    #endif

SprData_Pal1Tiles:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal1_tiles.bin" ; 95C0-9B90
    #else
        #pad SprData_Pal1Tiles + $5E0, $69
    #endif
SprData_Pal2Tiles:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal2_tiles.bin" ; B5C0-BB90
    #else
        #pad SprData_Pal2Tiles + $5E0, $69
    #endif
SprData_Pal3Tiles:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal3_tiles.bin" ; 135C0-13B90
    #else
        #pad SprData_Pal3Tiles + $5E0, $69
    #endif
SprData_Pal4Tiles:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal4_tiles.bin" ; 155C0-15B90
    #else
        #pad SprData_Pal4Tiles + $5E0, $69
    #endif
SprData_Pal5Tiles:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal5_tiles.bin" ; 175C0-17B90
    #else
        #pad SprData_Pal5Tiles + $5E0, $69
    #endif
SprData_Pal6Tiles:
    #if DevDebug == 1
        #incbin "devdebug_gfx_pal6_tiles.bin" ; 195C0-19B90
    #else
        #pad SprData_Pal6Tiles + $5E0, $69
    #endif

; Index of palace based on input Bank ID
PalaceListIndex:
#byte $08, $0A, $12, $14, $16, $18, $0C

PalaceTilePointers:
    #word SprData_Pal1Tiles
    #word SprData_Pal2Tiles
    #word SprData_Pal3Tiles
    #word SprData_Pal4Tiles
    #word SprData_Pal5Tiles
    #word SprData_Pal6Tiles
;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Loads graphics for Palaces
LoadPalaceGFX:
    LDA #$CE ; Helmethead orb
    STA $6EAE
    STA $6EAF ; Reset this sprite

    LDA #$DC
    STA $6EB6

    TYA
    LDX #$00
    LDY #$00
.Loop:
; Convert the numbered CHR-Rom bank into a palace ID number
    CMP PalaceListIndex,X
    BEQ .GotPalaceNum
    INX
    BNE .Loop
.GotPalaceNum:
    CPX #$06 ; Great Palace
    BNE .LoadStandard
    LDA #<LoadGreatPalaceGFX
    STA $00
    LDA #>LoadGreatPalaceGFX
    STA $01
    LDA #$0A
    JMP LoadNewBank

.LoadStandard:
    LDA $7A13
    CMP #$FF ; We've already loaded into the palace once
    BNE .SkipLoadingTiles
;- Reload common gfx here too
    TXA
    PHA
    LDA #<ReloadCommonObjects
    STA $00
    LDA #>ReloadCommonObjects
    STA $01
    LDA #$07
    JSR LoadNewBank
    PLA
    STA $7A13 ; Set the current palace number for key tracking
    PHA
    ORA #$80
    STA $7A32 ; Set PalaceNum + bit 0x80 as LastKnownLocation
    PLA
    ASL
    TAX
    LDA PalaceTilePointers,X
    STA $00
    LDA PalaceTilePointers+1,X
    STA $01
; Load in the graphics for the Palace Tiles
    LDA #$15
    STA $2006
    LDA #$C0
    STA $2006
    LDA #$00
    STA $2000

    LDA #$DF
    STA $02
    LDX #$06
    JSR LoadGFXBank_Bank9
; Load in enemy graphics based on the palace
.SkipLoadingTiles:
    LDA #$0C
    STA $2006
    LDA #$60
    STA $2006
    LDA $707 ; Check the World Type for which enemy file to load
    CMP #$04 ; Palaces 3/4/6
    BEQ .PalaceEnmSet2
    LDA #<SprData_PalaceEnem1
    STA $00
    LDA #>SprData_PalaceEnem1
    STA $01
.PalaceEnmSet1:
    LDY #$00
    LDX #$07
    LDA #$E0
    STA $02
    JSR LoadGFXBank_Bank9
    JSR CheckIfBossRoom
    JSR LoadGroundedItemSprites_Bank09
    LDA #$00
    JMP ReturnCode
;;;;;;;;;;;;;;;;
.PalaceEnmSet2:
    LDA #<SprData_PalaceEnem2
    STA $00
    LDA #>SprData_PalaceEnem2
    STA $01
    BNE .PalaceEnmSet1
;;;;;;;;;;;;;;;;;;;;;
LoadGFXBank_Bank9:
    !LoadGFXBank
;;;;;;;;;;;;;;;;;;
BossRooms:
    #byte $0D ; Horsehead
    #byte $22 ; Palace 2 guy
    #byte $0E ; Islance Palace
    #byte $1C ; Maze Palace
    #byte $29 ; Gooma
    #byte $3A ; Barba

CheckIfBossRoom:
    LDX $7A13 ; Get the current palace
    LDA $0561 ; Check the current room ID
    CMP BossRooms,X
    BEQ .LoadBoss
    CPX #$05
    BNE .DontLoad
    CMP #$2C ; Rebo rematch
    BEQ .LoadBoss
    CMP #$35 ; Rebo rematch
    BEQ .LoadBoss
.DontLoad:
    RTS
.LoadBoss:
    LDA #<LoadBoss
    STA $00
    LDA #>LoadBoss
    STA $01
    LDA #$0A
    JSR LoadNewBank
; Load graphics for boss item here?
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;
LoadGroundedItemSprites_Bank09:
    LDA #$09
    STA $7B63
    LDA #<LoadGroundedItemSprites
    STA $00
    LDA #>LoadGroundedItemSprites
    STA $01
    LDA #$0B
    JMP LoadNewBank