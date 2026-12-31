#org $D3A0, $3D3B0
OptionFlag_StartingLivesCounnt:
    #byte $03

OptionFlag_KeepEXP:
    #byte $00

OptionFlag_PalaceRespawn:
    #byte $00

OptionFlag_GreatPalaceCrystals:
    #byte $00 ; Value is (6 - CrystalsRequired)

OptionFlag_DarkLinkCrystals:
    #byte $06 ; Value is (6 - CrystalsRequired)

OptionFlag_HiddenBottleItems:
    #byte $00

OptionFlag_BossDoors:
    #byte $00

OptionFlag_GetItemsAsFairy:
    #byte $01 ; 00 for Can't, 01 for can



;;;;;;;;;;;;;;;;;;;
#org $FF92, $3FFA2
    NOP ; Skips the game trying to bank load the title screen
    NOP
    NOP

#org $FFB1, $3FFC1
; Replacement for the CHR Bank routine
InitGFXBankswitch:
    JSR SwitchGFXBank
    TAY
    TXA
LoadNewBank:
    JSR SwitchCodeBank
    ;LDA $02
    JMP ($0000)
ReturnCode:
    JSR SwitchCodeBank
    RTS
;;;;;;;;;;;;;;;;;;
#org $E30F, $3E31F
    LDA #$0B
    JSR SwitchCodeBank
    JMP DisableEnemyCollisionWhenFrozen
;;;;;;;;;;;;;;;;;;;
#org $C9EA, $3C9FA
    #byte $16, $16, $16, $16 ; Replace the flashing colors on death with solid red
;;;;;;;;;;;;;;;;;;;
#org $D9DA, $3D9EA
    LDA #$0B
    JSR SwitchCodeBank
    JMP CheckKeysPerPalace
;;;;;;;;;;;;;;;;;;;
#org $E7BB, $3E7CB
    LDA #$0B
    JSR SwitchCodeBank
    JMP GetOnGroundItem
;;;;;;;;;;;;;;;;;;;;
#org $E524, $3E534
    LDA #$0B
    JSR SwitchCodeBank
    JMP OverrideExtendedItemProps
;;;;;;;;;;;;;;;
#org $C33C, $3C34C
    LDA #$00 ; Reset to bank 0 when restarting the game
;;;;;;;;;;;;;;;;
#org $F125, $3F135
    LDA #$0B
    JSR SwitchCodeBank
    JMP DisplayGroundedSprite
;;;;;;;;;;;;;;;;;;;
#org $FEB0, $3FEC0
ReturnAndPreserve:
    JSR SwitchCodeBank
    LDA $02
    JMP ($0000)
LoadWithoutZero:
    JSR SwitchCodeBank
    JMP ($7B69)
;;;;;;;;;;;;;;
TryLoadTitle:
    LDA $0769
    BNE .Done
    JMP LoadTitleLogo
.Done:
    JMP $D2EC
;;;;;;;;;;;;;;;;;;
; Resets MMC1 and jumps to bankswitch
ResetAndSwitch:
    INC * ; Reset MMC1
    JMP SwitchCodeBank
;;;;;;;;;;;;;;;;;;;;
#org $FF50, $3FF60
LoadBankB:
    STA $01
    LDA #$0B
    JMP LoadNewBank

#org $C067, $3C077
    JSR ResetAndSwitch

#org $C1C3, $3C1D3
    JSR ResetAndSwitch

#org $C06D, $3C07D
    JSR NMIBankSkip

;;;;;;;;;;;;;;;;;
#org $E773, $3E783
    NOP
    NOP ; Don't branch if negative item
;;;;;;;;;;;;;;;;;;;;;
#org $C9D7, $3C9E7
    LDA #$0B
    INC $7B64
    JSR SwitchCodeBank
    JMP SetActiveItemCount
;;;;;;;;;;;;;;;;;;;;;
#org $DE15, $3DE25
    LDA #$0B
    JSR SwitchCodeBank
    JMP SpawnBossItem
;;;;;;;;;;;;;;;;;;;;;;
#org $D6B5, $3D6C5
    LDA #$0B
    JSR SwitchCodeBank
    JMP LoadEnemSlotItem ; West hyrule

#org $D6CE, $3D6DE
    LDA #$0B
    JSR SwitchCodeBank
    JMP UpdateEnemSlotItem

#org $EF38, $3EF48
    LDA #$0B
    JSR SwitchCodeBank
    JMP BottleItemPhys

#org $D64B, $3D65B
    LDA #$0B
    JSR SwitchCodeBank
    JMP CheckBottleFlags
;;;;;;;;;;;;;;;;;;;;
#org $D343, $3D353
    JMP TryLoadTitle
;;;;;;;;;;;;;;;;;;;;;
#org $D073, $3D083
    STA $02
    LDA #$0B
    JSR SwitchCodeBank
    JMP SetupDarkRoomFlag
;;;;;;;;;;;;;;;;;;;
#org $E782, $3E792 ; Force all grounded items to pass my handler
    JMP $E7BB
;;;;;;;;;;;;;;;;;;;;
#org $E84D, $3E85D
    NOP ; Normally this is some sound command triggered by magic bottles. It's a zero store and fucks up post boss music, so... remove it...? does thsi
    NOP ; do LITERALLY anything in normaly gameplay
;;;;;;;;;;;;;;;;;;;;
#org $CB82, $3CB92
    LDA #$02
    JSR SwitchCodeBank
    JSR SetTownAsCurCheckpoint
    NOP
;;;;;;;;;;;;;;;;;;