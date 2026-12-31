#org $8361, $10371
    ; Tile repoint for the Iron Knuckle statues
    #byte $18, $19, $1A, $1B, $20, $21, $22, $23

#org $8351, $10361
    #byte $10, $11, $12, $13 ; Panther statue
    #byte $0C, $0D, $0E, $0F ; Horse head statue

#org $9A98, $11AA8
    ; Tile repoint for End-of-palace Crystal
    LDA #$15
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Palace Set 1
#org $964E, $1165E
    ; Tile repoint for the Tinsuits
    #byte $09, $0B, $1D, $1F, $09, $0B, $21, $23

#org $9614, $11624
    ; Tile repoint for Stalfos's sword
    #byte $2B, $2D

#org $95D4, $115E4
    ; Tile repoint for Darknut
    #byte $19, $1B, $21, $23, $19, $1B, $1D, $1F ; Shield up
    #byte $25, $1B, $29, $23, $25, $1B, $27, $1F ; Shield down
    #byte $2F, $33, $2B, $2D ; Preparing to attack
    #byte $F5, $31 ; Lower stab

#org $95B2, $115C2
    #byte $2B ; Iron knuckle throwing knife

#org $95EA, $115FA
    #byte $11, $13 ; Mau/floating panther heads

#org $9657, $11667
    #byte $0F ; Floating horse heads/ra
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Palace set 2
#org $AB8C, $12B9C
    ; Tile repoint for the Tinsuits
    #byte $09, $0B, $1D, $1F, $09, $0B, $21, $23

#org $AB14, $12B24
    ; Tile repoint for Stalfos's sword
    #byte $2B, $2D

#org $AAD4, $12AE4 ; There's another copy at 145C4, is that G.palace or another thing?
    ; Tile repoint for Darknut
    #byte $19, $1B, $21, $23, $19, $1B, $1D, $1F ; Shield up
    #byte $25, $1B, $29, $23, $25, $1B, $27, $1F ; Shield down
    #byte $2F, $33, $2B, $2D ; Preparing to attack
    #byte $F5, $31 ; Lower stab

#org $AAB2, $12AC2
    #byte $2B ; Iron knuckle throwing knife


#org $AAEA, $12AFA
    #byte $11, $13 ; Mau/floating panther heads

#org $AB94, $12BA4
    #byte $0D, $0F ; Floating horse heads/ra
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Horsehead
#org $962C, $1163C
    #byte $D2, $D4, $D6, $D8, $CA, $CC ; Idle
    #byte $D2, $D4, $D6, $D8, $CE, $D0 ; Walk
    #byte $DA, $DC, $DE; Attack windup
    #byte $F5, $E4, $E6, $E0, $E2; Attack swing
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Helmethead
#org $9640, $11650
    #byte $C6, $C8, $CA, $CC ; Idle body
    #byte $C6, $C8, $CE, $D0 ; Walking body
    #byte $C0, $F5 ; First head
    #byte $C2, $F5 ; Second head
    #byte $C4 ; Third head

;#org $95AE, $115BE
 ;   #byte $E8, $E8  ; Helmethead projectiles
;;;;;;;;;;;;;;;;;;;;
;Rebonack
#org $AB2C, $12B3C
    #byte $C0, $C2, $C4, $C6 ; Front
    #byte $25, $1B, $C8, $CA ; Back

#org $AB36, $12B46
    #byte $D6, $D8 ; Horse running away
;;;;;;;;;;;;;;;;;;;;
;Carock
#org $AB74, $12B84
    #byte $D6, $D8, $DE, $E0, $F5 ; Cloaked front
    #byte $D0, $DA, $DC, $E2, $E4, $E6, $F5 ; Cloaked back
    #byte $C0, $C2, $C4, $C6, $F5 ; Open front
    #byte $D0, $C8, $CA, $CC, $CE, $D2 ; Open back

;#org $AAB6, $12AC6
 ;   #byte $E8 ; Carock Projectile
;;;;;;;;;;;;;;;;;;;
;Gooma
#org $B55D, $1356D
    #byte $C0, $C2, $C4, $C6, $C8, $CA, $CC, $CE, $A3 ; Standing
    #byte $C0, $C2, $C4, $C6, $C8, $CA, $CC, $CE, $D0 ; Walking 1
    #byte $C0, $C2, $C4, $C6, $C8, $CA, $9F, $A1, $A3 ; Walking 2

    #byte $C0, $C2, $C4, $D2, $D4, $D6, $D8, $DA, $A3 ; Attack windup
    #byte $E0, $E2, $E4, $EE, $F0, $F2, $F6, $F8, $FA ; Attacking

#org $B716, $13726
    LDY #$E8 ; Spike ball
    LDA #$EA

#org $B6E7, $136F7
    LDA #$EC

#org $B691, $136A1
    LDA #$DE ; Attacking sprite front
    STA $201,Y
    LDA #$E6
;;;;;;;;;;;;;;;;;;
;Barba
#org $AB38, $12B48
    #byte $D0, $D2 ; Idle back

#org $AB6E, $12B7E
    #byte $CC, $CE ; Idle front

    #byte $D4, $DA, $E0, $E2 ; Mouth opening front

#org $AB4A, $12B5A
    #byte $DC, $DE ; Mouth opening back

 #org $AAB1, $12AC1
    #byte $17 ; Fireballs

#org $AB5C, $12B6C
    #byte $E4, $E6 ; Firing back
;;;;;;;;;;;;;;;;;;;;;;
;#org $AF6E, $12F7E
 ;   LDA #$91 ; Set a large magic refill with bit 0x80 set so it doesn't set the flag
;;;;;;;;;;;;;;;;;;;;;;;;;
#org $BFE0, $13FF0
LoadStandingPalaceItems_switch:
    LDA #<LoadStandingPalaceItems
    STA $00
    LDA #>LoadStandingPalaceItems
    STA $01
    LDA #$0B
    JMP LoadNewBank

#org $9447, $11457
    #word LoadStandingPalaceItems_switch
;;;;;;;;;;;;;;;;;;;;;;;;
#org $AF6E, $12F7E
    ; Palace 3/4/6
    LDA #<GetHiddenBottleItem_set2
    STA $00
    LDA #>GetHiddenBottleItem_set2
    JMP LoadBankB

#org $B848, $1385B
    ; Palace 1/2/5
    LDA #<GetHiddenBottleItem_set1
    STA $00
    LDA #>GetHiddenBottleItem_set1
    JMP LoadBankB