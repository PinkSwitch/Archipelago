DevDebug = 0 ; SET THIS TO ZERO BEFORE RELEASING OR WE'RE GONNA HAVE PROBLEMS
PalDebug = 0

#macro LoadGFXBank
.Start:
    lda ($00),y  ; copy one byte
    sta $2007
    iny
    CPX #$01
    BNE .Load255
    CPY $02
    BEQ .End

.Load255:
    CPY #$00
    BNE .Start  ; repeat until we finish the page
    inc $01  ; go to the next page
    dex
    bne .Start  ; repeat until we've copied enough pages
.End:
    RTS
#endmacro


#IncSRC "apz2_bank06.asm"
#IncSrc "apz2_bank07.asm"
#IncSRC "apz2_bank08.asm"
#IncSRC "apz2_bank09.asm"
#IncSRC "apz2_bank0b.asm"
#IncSRC "apz2_bank0a.asm"
#IncSRC "apz2_bank00.asm"
#IncSRC "apz2_bank01.asm"
#IncSRC "apz2_bank03.asm"
#incSRC "apz2_bank04.asm"
#incSRC "apz2_bank05.asm"
#incSRC "apz2_bank0F.asm"
#incSRC "apz2_bank02.asm"

SwitchCodeBank = $FFCC
#if PalDebug == 1
;----------------
; Palette test
    #org $C46E, $3C47E
        #byte $34 ; Link overworld

    #org $AA06, $2A16
        #byte $34 ; Post-spell flash

    #org $90DA, $10EA
        #byte $34 ; Also used for flash?

    #org $A84C, $285C
        #byte $34 ; Hole falling scene

    #org $C456, $3C466
        #byte $34 ; Lives screen

    #org $BC0B, $17C1B
        #byte $34 ; File select
    ;-------------------


    ;- Use a loop to write all fo these in python
    #org $80A1, $40B1
        #byte $34 ; West world

    #org $80B1, $40C1
        #byte $34 ; West forests
    #org $80C1, $40D1
        #byte $00 ; ?????
    #org $80D1, $40E1
        #byte $00 ; ?????
    ;--------------------
    #org $80A1, $80B1
        #byte $34 ; East world

    #org $80B1, $80C1
        #byte $34 ; Easy forests
    #org $80C1, $80D1
        #byte $00 ; ?????
    #org $80D1, $80E1
        #byte $00 ; ?????
    ;--------------------
    #org $80A1, $0C0B1
        #byte $34 ; West Towns
    #org $80B1, $C0C1
        #byte $34 ; West towns wizard room
    #org $80C1, $C0D1
        #byte $00 ; ?????
    #org $80D1, $C0E1
        #byte $00 ; ?????
    ;--------------------
    #org $80A1, $100B1
        #byte $34 ; palaces

    #org $80B1, $100C1
        #byte $34 ; ?????

    #org $80C1, $100D1
        #byte $00 ; ?????

    #org $80D1, $100E1
        #byte $00 ; ?????
    ;-------------------------
    #org $80A1, $140B1
        #byte $34 ; Great Palace

    #org $80B1, $140C1
        #byte $34 ; ?????

    #org $80C1, $140D1
        #byte $34 ; Thunderbird room

    #org $80D1, $140E1
        #byte $00 ; ?????
#Endif