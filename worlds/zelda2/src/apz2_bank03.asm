#org $B614, $F624
    LDA #$00 ; Make it so there's no delay when first opening a textbox

#org $B656, $F666
    LDY #$00 ; Remove text delay on newline

#org $B74D, $F75D
    LDA #$01 ; Lower text delay per character
;;;;;;;;;;;;;;;;;
#org $B48A, $F49A
    JMP DisplayKeyTex
;;;;;;;;;;;;;;;;;;
#org $B5E7, $F5F7
    JMP LoadCustomText
;;;;;;;;;;;;;;;
#org $B7AB, $F7BB
    JMP ExitDialogueBox

#org $B6B4, $F6C4
    JMP ExitDialogueBoxInProgress
;;;;;;;;;;;;;;;;;;;;
#org $B564, $F574
    JMP KasutoContainerCheck
;;;;;;;;;;;;;;;;
#org $B51C, $F52C
    JMP CheckSageFlags_switch

#org $B531, $F541
    NOP ; Prevent the game from setting Spell ownership here. We call the Get Item routine later
    NOP
    NOP

#org $B645, $F655
    JMP CheckSageEffect_switch

#org $B77F, $F78F
    NOP
    NOP ; disable the sound effect of getting an item from the sage

#org $B78C, $F79C
    JMP GetSageItem_switch
;;;;;;;;;;;;;;;;;;;;
#org $B4BF, $F4CF
    JMP CheckDownSwordFlag

#org $B4C4, $F4D4
    BNE $B4CB ; Convrt this to BNE instead of BEQ

#org $B4CB, $F4DB
    JMP GetDownSwordItem

#org $B4D7, $F4E7
    JMP CheckUpSwordFlag ; This same path also works for Up stab

#org $B4DC, $F4EC
    BNE $B4E3 ; same as above for up stab

#org $B4E3, $F4F3
    JMP GetUpSwordItem
;;;;;;;;;;;;;;;;;;;;;



#org $B830, $F840
; Forces the text type to 0x22 if it detects we're printing a key
DisplayKeyTex:
    LDA $7A14
    BEQ .LoadNormal
    LDA #$22
    BNE .ForceLoadNormal

.LoadNormal:
    LDA $A1,X
.ForceLoadNormal:
    SEC
    JMP $B48D
;;;;;;;;;;;;;;;;;
ParapaKey:
    #byte $E2, $F4, $DF, $E8, $EE, $E7, $DD, $F4, $DA, $FD, $E4, $DE, $F2, $F4, $ED
    #byte $E8, $FD, $E9, $DA, $EB, $DA, $E9, $DA, $FD, $E9, $DA, $E5, $DA, $DC, $DE
    #byte $CF, $FF ; I FOUND A KEY TO PARAPA PALACE
MidoroKey:
    #byte $E2, $F4, $DF, $E8, $EE, $E7, $DD, $F4, $DA, $FD, $E4, $DE, $F2, $F4, $ED
    #byte $E8, $FD, $E6, $E2, $DD, $E8, $EB, $E8, $FD, $E9, $DA, $E5, $DA, $DC, $DE
    #byte $CF, $FF ; I FOUND A KEY TO MIDORO PALACE
IslandKey:
    #byte $E2, $F4, $DF, $E8, $EE, $E7, $DD, $F4, $DA, $FD, $E4, $DE, $F2, $F4, $ED
    #byte $E8, $FD, $ED, $E1, $DE, $F4, $E2, $EC, $E5, $DA, $E7, $DD, $FD, $E9, $DA
    #byte $E5, $DA, $DC, $DE, $CF, $FF ; I FOUND A KEY TO THE ISLAND PALACE
MazeKey:
    #byte $E2, $F4, $DF, $E8, $EE, $E7, $DD, $F4, $DA, $FD, $E4, $DE, $F2, $F4, $ED
    #byte $E8, $FD, $E6, $DA, $F3, $DE, $FD, $E9, $DA, $E5, $DA, $DC, $DE, $CF, $FF ; I FOUND A KEY TO MAZE PALACE
SeaKey:
    #byte $E2, $F4, $DF, $E8, $EE, $E7, $DD, $F4, $DA, $FD, $E4, $DE, $F2, $F4, $ED
    #byte $E8, $FD, $ED, $E1, $DE, $F4, $E9, $DA, $E5, $DA, $DC, $DE, $FD, $E8, $E7
    #byte $F4, $ED, $E1, $DE, $F4, $EC, $DE, $DA, $CF, $FF ; I FOUND A KEY TO THE PALACE ON THE SEA.
ThreeKey:
    #byte $E2, $ED, $F4, $E2, $EC, $F4, $DA, $F4, $E4, $DE, $F2, $FD, $ED, $E8, $F4
    #byte $ED, $E1, $EB, $DE, $DE, $F6, $FD, $DE, $F2, $DE, $F4, $EB, $E8, $DC, $E4
    #byte $FD, $E9, $DA, $E5, $DA, $DC, $DE, $CF, $FF ; IT IS A KEY TO THREE-EYE ROCK PALACE
GreatKey:
    #byte $E2, $F4, $DF, $E8, $EE, $E7, $DD, $F4, $DA, $FD, $E4, $DE, $F2, $F4, $ED
    #byte $E8, $FD, $ED, $E1, $DE, $F4, $E0, $EB, $DE, $DA, $ED, $FD, $E9, $DA, $E5
    #byte $DA, $DC, $DE, $CF, $FF ; I FOUND A KEY TO THE GREAT PALACE

Crystal1:
    #byte $E2, $F4, $EC, $E1, $E8, $EE, $E5, $DD, $FD, $EC, $DE, $ED, $F4, $D1, $F4
    #byte $E6, $E8, $EB, $DE, $FD, $DC, $EB, $F2, $EC, $ED, $DA, $E5, $CF, $CF, $CF
    #byte $FF
Crystal2:
    #byte $E2, $F4, $EC, $E1, $E8, $EE, $E5, $DD, $FD, $EC, $DE, $ED, $F4, $D2, $F4
    #byte $E6, $E8, $EB, $DE, $FD, $DC, $EB, $F2, $EC, $ED, $DA, $E5, $EC, $CF, $CF
    #byte $CF, $FF
Crystal3:
    #byte $E2, $F4, $EC, $E1, $E8, $EE, $E5, $DD, $FD, $EC, $DE, $ED, $F4, $D3, $F4
    #byte $E6, $E8, $EB, $DE, $FD, $DC, $EB, $F2, $EC, $ED, $DA, $E5, $EC, $CF, $CF
    #byte $CF, $FF
Crystal4:
    #byte $E2, $F4, $EC, $E1, $E8, $EE, $E5, $DD, $FD, $EC, $DE, $ED, $F4, $D4, $F4
    #byte $E6, $E8, $EB, $DE, $FD, $DC, $EB, $F2, $EC, $ED, $DA, $E5, $EC, $CF, $CF
    #byte $CF, $FF
Crystal5:
    #byte $E2, $F4, $EC, $E1, $E8, $EE, $E5, $DD, $FD, $EC, $DE, $ED, $F4, $D5, $F4
    #byte $E6, $E8, $EB, $DE, $FD, $DC, $EB, $F2, $EC, $ED, $DA, $E5, $EC, $CF, $CF
    #byte $CF, $FF
Crystal6:
    #byte $E2, $F4, $EC, $E1, $E8, $EE, $E5, $DD, $FD, $EC, $DE, $ED, $F4, $D6, $F4
    #byte $E6, $E8, $EB, $DE, $FD, $DC, $EB, $F2, $EC, $ED, $DA, $E5, $EC, $CF, $CF
    #byte $CF, $FF
;;;;;;;;;;;;;;;
KeyPointers:
    #word ParapaKey
    #word MidoroKey
    #word IslandKey
    #word MazeKey
    #word SeaKey
    #word ThreeKey
    #word GreatKey
    #word Crystal1
    #word Crystal2
    #word Crystal3
    #word Crystal4
    #word Crystal5
    #word Crystal6

; Loads a custom text pointer regardless of world
LoadCustomText:
    LDX $7A14
    BNE .LoadCustom
    LDX $707
    JMP $B5EA

.LoadCustom:
    LDA #$00
    STA $049C ; Keys clear the HoldItem anim
    DEX
    TXA
    ASL
    TAX
    LDA KeyPointers,X
    STA $569
    LDA KeyPointers+1,X
    STA $56A ; Overwrite the original pointer read with this new one
    JMP $B614
;;;;;;;;;;;;;;;;;;;;;;
; Exits custom dialogue by switching the game back to normal
ExitDialogueBox:
    JSR CheckIfExitingCustom
    CMP #$01
    BNE .Exit
    RTS
.Exit:
    LDA $F5
    AND #$40
    JMP $B7AF
    RTS



CheckIfExitingCustom:
    LDA $F5  ; First check for B button pressed
    AND #$40
    BNE .CheckCustom
    LDA #$00
    RTS

.CheckCustom:
    LDA $7A14
    BNE .ResetMenuStates
    LDA #$00
    RTS
.ResetMenuStates:
    LDA #$01
    STA $7A14 ; Signal to not hide sprites
    LDA #$01
    STA $074C
    LDA #$08
    STA $0524 ; Reset the menu state
    LDA #$00
    STA $DE
    LDA #$01
    RTS
;;;;;;;;;;;;;;;
; The above check but for mid-typing boxes
ExitDialogueBoxInProgress:
    JSR CheckIfExitingCustom
    CMP #$01
    BNE .Exit
    RTS
.Exit:
    LDA $F5
    AND #$40
    JMP $B6B8
    RTS
;;;;;;;;;;;;;;;;
; Forces the oldy lady in New Kasuto to check your actual containers instead of the flag that you collected them
KasutoContainerCheck:
    CPY #$06
    BEQ .CheckContainerCount
    STY $01
    LDA $00
    JMP $B568
.CheckContainerCount:
    LDA $783 ; Current number of containers
    CMP #$07 ; Option to change in future?
    BCS .HasEnough
    JMP $B5C7
.HasEnough:
    JMP $B579
;;;;;;;;;;;;;;;;;;;
CheckSageFlags_switch:
    LDA #<CheckSageFlagsForDialogue
    STA $7B69
    LDA #>CheckSageFlagsForDialogue
    STA $7B6A
    LDA #$0B
    JMP LoadWithoutZero

CheckSageEffect_switch:
    LDA #<CheckSageEffect
    STA $7B69
    LDA #>CheckSageEffect
    STA $7B6A
    LDA #$0B
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;
GetSageItem_switch:
    LDA #<GetSageItem
    STA $7B69
    LDA #>GetSageItem
    STA $7B6A
    LDA #$0B
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;;
; Checks down thrust flag 
CheckDownSwordFlag:
    LDX #$01
    LDA $00
    STA $7B69
    LDA $01
    STA $7B6A
    JSR $C2A6
    LDY $056B
    PHA
    LDA $7B69
    STA $00
    LDA $7B6A
    STA $01
    PLA
    CMP #$00
    JMP $B4C4

GetDownSwordItem:
    LDA #<GetItemFromQuest
    STA $7B69
    LDA #>GetItemFromQuest
    STA $7B6A
    LDA #$0B
    LDY #$00 ; Ground thrust swordmsan
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;;;;;
CheckUpSwordFlag:
    LDX #$01
    LDA $00
    STA $7B69
    LDA $01
    STA $7B6A
    JSR $C2A6
    LDY $056B
    PHA
    LDA $7B69
    STA $00
    LDA $7B6A
    STA $01
    PLA
    CMP #$00
    JMP $B4DC

GetUpSwordItem:
    LDA #<GetItemFromQuest
    STA $7B69
    LDA #>GetItemFromQuest
    STA $7B6A
    LDA #$0B
    LDY #$01 ; Up thrust swordmsan
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;;;;;;
; Flag stuff and item checks for the Mirror and Water checks
; Use Text ID 0xFF if we've already checked it to display NOTHING for the text
GetItemFromVillageObject:
    LDA $056B
    CMP #$02
    BEQ .CheckMirrorRoom
    CMP #$04
    BEQ .CheckWaterRoom
    JMP .Return
.CheckMirrorRoom: ; Check if we're in the mirror room
    LDA $561
    CMP #$1E ; Mirror
    BEQ .CnGetCheck
    JMP .Return
.CheckWaterRoom:
    LDA $0561
    CMP #$0D
    BEQ .CnGetCheck
    JMP .Return


.CnGetCheck:
    TYA
    PHA
    LDA $00
    PHA
    LDA $01
    PHA
    LDX #$01
    JSR $C2A6 ; Check this room/page flag
    CMP #$00
    BEQ .CheckAlreadyDone
    PLA
    STA $01
    PLA
    STA $00
    PLA
    TAY
    CPY #$02
    BEQ .GetMirrorItem
    LDY #$03 ; Set to Index 3 to get the Water
.GetMirrorItem:
    LDA #<GetItemFromQuest
    STA $7B69
    LDA #>GetItemFromQuest
    STA $7B6A
    LDA #$0B
    JMP LoadWithoutZero
.CheckAlreadyDone:
    PLA
    STA $01
    PLA
    PLA
    TAY
    LDA $56B
    CMP #$02
    BNE .WaterDone
    LDA #$FF
    BNE .MirrorDone
.WaterDone:
    LDA #$00
.MirrorDone:
    STA $00 ; Change the dialogue to 'NOTHING' if we've already checked this
.Return:
    JMP $B5C7
;;;;;;;;;;;;;;;;;;;;;;;;
;Gets the item from Bagu
GetItemFromBagu:
    CPY #$03 ; Check if this is Bagu's cabin, otherwise bail
    BEQ .BaguTrue
    JMP $B54E
.BaguTrue:
    LDA $00
    PHA
    LDA $01
    PHA
    LDX #$01
    JSR $C2A6 ; Check this room/page flag
    CMP #$00
    BEQ .Done
    PLA
    STA $01
    PLA
    STA $00
    LDY #$04
    JMP GetItemFromVillageObject.GetMirrorItem ; This same routine can handle Bagu's quest
.Done:
    PLA
    STA $01
    PLA
    LDA #$12
    STA $00
    JMP $B5C7



#org $B47C, $F48C
    #word GetItemFromVillageObject ; Mirror/water

#org $B45A, $F46A
    #word GetItemFromBagu