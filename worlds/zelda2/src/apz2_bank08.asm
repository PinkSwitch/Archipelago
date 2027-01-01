#org $8000, $20010
SprData_WestHyrule:
    #if DevDebug == 1
        #incbin "devdebug_gfx_westhyrule.bin" ; GFX Bank 02 | 2D00 in ROM
    #else
        #pad SprData_WestHyrule + $EA0, $69
    #endif
SprData_EastHyrule:
    #if DevDebug == 1
        #incbin "devdebug_gfx_easthyrule.bin" ; GFX Bank 04 | 4D00 in ROM
    #else
        #pad SprData_EastHyrule + $EA0, $69
    #endif
SprData_Town:
    #if DevDebug == 1
        #incbin "devdebug_gfx_town.bin" ; GFX Bank 06 | 6BA0 in ROM
    #else
        #pad SprData_Town + $1000, $69
    #endif
SprData_WizardFrame1:
    #if DevDebug == 1
        #incbin "devdebug_gfx_wiz1.bin" ; First frame of the wizard in towns | 6620 in ROM
    #else
        #pad SprData_WizardFrame1 + $40, $69
    #endif
SprData_WizardFrame2:
    #if DevDebug == 1
        #incbin "devdebug_gfx_wiz2.bin" ; Second frame of the wizard in towns | 6740 in ROM
    #else
        #pad SprData_WizardFrame2 + $40, $69
    #endif
SprData_Child:
    #if DevDebug == 1
        #incbin "devdebug_gfx_npcchild.bin" ; child in towns | 6B00 in ROM
    #else
        #pad SprData_Child + $20, $69
    #endif
SprData_Ending:
    #if DevDebug == 1
        #incbin "devdebug_gfx_ending.bin" ; Ending graphics | ED00- FB90
    #else
        #pad SprData_Ending + $EA0, $69
    #endif

GraphicBankPointers:
    #word $FFFF
    #word SprData_WestHyrule
    #word SprData_EastHyrule
    #word SprData_Town
    #word $FFFF
    #word $FFFF
    #word $FFFF
    #word SprData_Ending


LoadBankedGFX:
    LDA #$FF
    STA $7A13
    TYA
    LDY #$00
    TAX
    LDA GraphicBankPointers,X 
    STA $00
    LDA GraphicBankPointers + 1,X
    STA $01
    LDA #$00
    STA $2000
    CPX #$06
    BEQ .LoadTownGraphics

    LDA #$0D
    STA $2006
    LDA #$00
    STA $2006
    LDA #$A0
    STA $02
    LDX #$0F
    JSR LoadGFXBank_Bank8
.EndGFX:
    LDA #$08
    STA $7B63
    JSR LoadGroundedItemSprites_switch
    LDA #$00
    JMP ReturnCode
.LoadTownGraphics:
    LDA #$0B
    STA $2006
    LDA #$A0
    STA $2006
    LDA #$FF
    STA $02
    LDX #$10
    JSR LoadGFXBank_Bank8

    LDA #<SprData_WizardFrame1
    STA $00
    LDA #>SprData_WizardFrame1
    STA $01
    LDA #$06
    STA $2006
    LDA #$20
    STA $2006
    LDA #$40
    STA $02
    LDX #$01
    LDY #$00
    JSR LoadGFXBank_Bank8 ; Load the first frame of wizard dude

    LDA #<SprData_WizardFrame2
    STA $00
    LDA #>SprData_WizardFrame2
    STA $01
    LDA #$07
    STA $2006
    LDA #$40
    STA $2006
    LDA #$40
    STA $02
    LDX #$01
    LDY #$00
    JSR LoadGFXBank_Bank8 ; Load the second frame of wizard dude


    LDA #<SprData_Child
    STA $00
    LDA #>SprData_Child
    STA $01
    LDA #$0B
    STA $2006
    LDA #$00
    STA $2006
    LDA #$20
    STA $02
    LDX #$01
    LDY #$00
    JSR LoadGFXBank_Bank8 ; Load the 8x16 child sprite

    JMP .EndGFX


;;;;;;;;;;;;;;;;;
LoadGFXBank_Bank8:
    !LoadGFXBank
;;;;;;;;;;;;;;;;;;;
LoadGroundedItemSprites_switch:
    LDA #<LoadGroundedItemSprites
    STA $00
    LDA #>LoadGroundedItemSprites
    STA $01
    LDA #$0B
    JMP LoadNewBank