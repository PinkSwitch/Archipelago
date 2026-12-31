#org $87A5, $47B5
    LDA #$00 ; Prevent Palaces from turning to rock after being cleared out
    NOP

#org $87AE, $87BE
    LDA #$00
    NOP ; Same for the eastern continent

;;;;;;;;;;;;;;;;;;;;;;;;;;;
#org $8A77, $4A87
    #byte $A5 ; BottleItem- swamp tile near midoro

#org $8A73, $4A83
    #byte $E6 ; BottleItem - Path tile in the swamp near midoro

#org $8B0C, $4B1C
    #byte $67 ; BottleItem - Death Mountain Cave 12A

#org $8B3E, $4B4E
    #byte $28 ; BottleItem - Death Mountain Cave 15B

#org $8B53, $4B63
    #byte $A9 ; BottleItem - Death Mountain hammer cave bottom left room

#org $8C05, $8C15
    #byte $AA ; BottleItem - Maze Island Path Tile

#org $8A99, $8AA9
    #byte $EB ; BottleItem - East Hyrule desert tile

#org $8A9C, $8AAC
    #byte $AC ; BottleItem - Death Valley start