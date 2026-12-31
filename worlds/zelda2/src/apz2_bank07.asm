;;;;;;;;;;;;;;;;;;;;;;;;;

#org $FF9A, $3FFAA
    JMP InitCommonGFX
;;;;;;;;;;;;;;;;;;;;;;;;;

#org $8000, $1C010
    SprData_Link:
        #if DevDebug == 1
            #incbin "devdebug_gfx_link.bin" ; Link sprite | Copied during generation | 0000 in ROM (chr)
        #else
            #pad SprData_Link + $600, $69
        #endif
    SprData_TitleScreen:
        #if DevDebug == 1
            #incbin "devdebug_gfx_title.bin" ; Title screen gfx | Copied during generation | 0D00 in ROM
        #else
            #pad SprData_TitleScreen + $AC0, $69
        #endif
    SprData_StaticData:
        #if DevDebug == 1
            #incbin "devdebug_gfx_static.bin" ; Static stuff, like the font and menu graphics. | 3BA0 in ROM
        #else
            #pad SprData_StaticData + $460, $69
        #endif
    SprData_CommonObjects:
        #if DevDebug == 1
            #incbin "devdebug_gfx_commonobj.bin" ; The 'common' set of objects/graphics that generally need to be loaded all the time. | 2600 in ROM
        #else
            #pad SprData_CommonObjects + $700, $69
        #endif
    SprData_OW:
        #if DevDebug == 1
            #incbin "devdebug_gfx_overworld.bin" ; Overworld graphics. | 11000 in ROM
        #else
            #pad SprData_OW + $A00, $69
        #endif
;------------------------------------------------
SprData_Logo:
    #incbin "apz2_logo.bin" ; Archipelago rando logo



InitCommonGFX:
    LDA #$00
    LDX #$00
.Loop:
    STA $7B60,X ; Clear out variable mem
    INX
    CPX #$20
    BNE .Loop

    JSR LoadLinkGFX
;Load in graphics for the title screen
    LDA #$0D
    STA $2006
    LDA #$00
    STA $2006
    LDA #<SprData_TitleScreen
    STA $00
    LDA #>SprData_TitleScreen
    STA $01
    LDY #$00
    LDX #$0B
    JSR LoadGFXBank_07
; Load in graphics for the title logo
    LDA #$18
    STA $2006
    LDA #$00
    STA $2006
    LDA #<SprData_Logo
    STA $00
    LDA #>SprData_Logo
    STA $01
    LDY #$00
    LDX #$02
    JSR LoadGFXBank_07

; Load in the Static sprite data. This is basic menu GFX as well as the font
    LDA #$1B
    STA $2006
    LDA #$A0
    STA $2006

    LDA #<SprData_StaticData
    STA $00
    LDA #>SprData_StaticData
    STA $01
    LDY #$00
    LDX #$05
    JSR LoadGFXBank_07
    JSR LoadCommonGFX
    LDA OptionFlag_KeepEXP
    STA $7B6D ; Initialize the KeepEXP Flag


    LDA #$07
    JMP $C000
;;;;;;;;;;;;;;;;;;;;;;;;;;
;Writes data per page into CHR RAM
LoadGFXBank_07:
    lda ($00),y  ; copy one byte
    sta $2007
    iny
    bne LoadGFXBank_07  ; repeat until we finish the page
    inc $01  ; go to the next page
    dex
    bne LoadGFXBank_07  ; repeat until we've copied enough pages
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Routine for handling the 'common' sprites. These get reloaded every room transition
LoadCommonGFX:
    LDA #$06
    STA $2006
    LDA #$00
    STA $2006
    LDA #<SprData_CommonObjects
    STA $00
    LDA #>SprData_CommonObjects
    STA $01
    LDY #$00
    LDX #$07
    JSR LoadGFXBank_07
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Routine for handling Link's sprite
LoadLinkGFX:
    LDA #<SprData_Link
    STA $00
    LDA #>SprData_Link
    STA $01
    LDX #$06      ; number of 256-byte pages to copy
    LDY #$00
    STY $2001
    STY $2006
    STY $2006
    JSR LoadGFXBank_07
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Loads graphics for the Overworld
LoadOverworldGFX:
    JSR LoadCommonGFX ; Reload the Common GFX when loading into the overworld
    LDA #$00
    STA $7B6C ; Reset the Dark Room flag here
    LDA #$FF
    STA $7A13 ; Reset the CurrentPalace when entering the world map

    LDA #$10
    STA $2006
    LDA #$00
    STA $2006

    LDA #<SprData_OW
    STA $00
    LDA #>SprData_OW
    STA $01
    LDY #$00
    LDX #$09
    JSR LoadGFXBank_07
    JMP Return_Bank07
;;;;;;;;;;;;;;;;;
; Returns to bank 0 where we were
Return_Bank07:
    LDA #<ReturnCode
    STA $00
    LDA #>ReturnCode
    STA $01
    LDA #$00
    JMP ($0000)
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Reloads the common objects for relaoding games
ReloadCommonObjects:
    JSR LoadCommonGFX
    LDA #$09
    JMP ReturnCode

ReloadCommonObjects_GP:
    JSR LoadCommonGFX
    LDA #$0A
    JMP ReturnCode