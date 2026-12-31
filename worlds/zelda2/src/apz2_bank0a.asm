;;;;;;;;;;;;;;;;;;
#org $8000, $28010
SprData_GPalaceEnem:
    #if DevDebug == 1
        #incbin "devdebug_gfx_gpalacenm.bin" ; 8C60-909F, + 9300-95B0 ; Check this, should be 7F on the first one's endrange...
    #else
        #pad SprData_GPalaceEnem + $7C0, $69
    #endif

SprData_GPalTiles:
    #if DevDebug == 1
        #incbin "devdebug_gfx_gpalacetiles.bin" ; CE00-DB90
    #else
        #pad SprData_GPalTiles + $5E0, $69
    #endif

SprData_Horsehead:
    #if DevDebug == 1
        #incbin "devdebug_gfx_horsehead.bin" ; 9080-92F0 + CE0-CF0 (through ff of course) tacked onto the end
    #else
        #pad SprData_Horsehead + $2A0, $69
    #endif
SprData_Rebonack:
    #if DevDebug == 1
        #incbin "devdebug_gfx_rebonack.bin" ;13080-13210 + 19140-191DF (IN THE MIDDLE, THE BLANK PART) + 19220-192FF + 19A00-19A30
    #else
        #pad SprData_Rebonack + $280, $69
    #endif
SprData_Carock:
    #if DevDebug == 1
        #incbin "devdebug_gfx_carock.bin" ; 15080-152F0 + 14DC0-14DD0
    #else
        #pad SprData_Carock + $2A0, $69
    #endif
SprData_Gooma:
    #if DevDebug == 1
        #incbin "devdebug_gfx_gooma.bin" ; 17080-172F0 + 16BA0-16BF0 + 164E0-16510 + 16620-1650
    #else
        #pad SprData_Gooma + $3E0, $69
    #endif

LoadGreatPalaceGFX:
    LDA $7A13
    CMP #$FF
    BNE .SkipGraphics

    LDA #<ReloadCommonObjects_GP ; 
    STA $00
    LDA #>ReloadCommonObjects_GP
    STA $01
    LDA #$07
    JSR LoadNewBank ; Relaod the common graphics on load

    LDA #$06
    STA $7A13 ; Manually set CurPalaceValue
    ORA #$80
    STA $7A32 ; And the LastCheckpoint value

    LDA #<SprData_GPalTiles
    STA $00
    LDA #>SprData_GPalTiles
    STA $01
; Load in tile graphics
    LDA #$15
    STA $2006
    LDA #$C0
    STA $2006
    LDA #$00
    STA $2000

    LDA #$DF
    STA $02
    LDX #$06
    JSR LoadGFXBank_BankA

; Load in enemy graphics
    LDA #$0E
    STA $2006
    LDA #$00
    STA $2006

    LDA #<SprData_GPalaceEnem
    STA $00
    LDA #>SprData_GPalaceEnem
    STA $01

    LDY #$00
    LDX #$08
    LDA #$E0
    STA $02
    JSR LoadGFXBank_BankA
.SkipGraphics:
    LDA $0561 ; Current room
    CMP #$35 ; Thunderbird's room
    BNE .LoadRoomNormal
    LDA #$01
    STA $7B65 ; Set the Boss flag for Thunderbird here
    JSR LoadBossItem_switch
.LoadRoomNormal:
    JSR LoadGroundedItemSprites_Bank0A
    LDA #$00
    JMP ReturnCode
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
LoadGFXBank_BankA:
    !LoadGFXBank
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
BossSpritePointers:
    #word SprData_Horsehead
    #word SprData_Horsehead ; Shared graphics bank
    #word SprData_Rebonack
    #word SprData_Carock
    #word SprData_Gooma
    #word SprData_Rebonack

; Loads Boss gfx
LoadBoss:
    JSR LoadBossItem_switch
    ; Repoint boss projectiles
    LDA #$E8 ; Helmethead orb
    STA $6EAE
    STA $6EAF
    LDA #$01 ; Set the 'Is In Boss Room flag
    STA $7B65

    STA $6EB6 ; Carock magic
    
    LDA $7A13
    ASL
    TAX
    LDA BossSpritePointers,X
    STA $00
    LDA BossSpritePointers+1,X
    STA $01
    LDA #$0C
    STA $2006
    LDA #$00
    STA $2006
    LDA #$9F
    STA $02

    LDA $7A13
    CMP #$04
    BNE .LoadNormalBoss
    LDX #$04 ; Gooma needs an extra GFX page
    LDA #$00
    STA $02
    BEQ .LoadGooma

.LoadNormalBoss:
    LDX #$03
.LoadGooma:
    LDY #$00
    JSR LoadGFXBank_BankA
    LDA #$09
    JMP ReturnCode
;;;;;;;;;;;;;;;;;;
LoadBossItem_switch:
    LDA #<LoadBossItem
    STA $00
    LDA #>LoadBossItem
    STA $01
    LDA #$0B
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;
LoadGroundedItemSprites_Bank0A:
    LDA #$0A
    STA $7B63
    LDA #<LoadGroundedItemSprites
    STA $00
    LDA #>LoadGroundedItemSprites
    STA $01
    LDA #$0B
    JMP LoadNewBank