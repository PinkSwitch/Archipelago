;;;;;;;;;;;;;;;
#org $8150, $0160
    JSR InitGFXBankswitch ; Normally loads the overworld
;;

;;;;;;;;;;;;;;;;;;;;;;;
#org $CA49, $3CA59
    JMP LoadGameOverGraphic

#org $CA0D, $3CA1D ; Don't load the game over graphics when dying normally. Also, reset the current palace
    LDA #$FF
    STA $7A13
;;;;;;;;;;;;;;;;;;;;;
#org $C632, $3C642
    ; Reloads a set of common obj per scene
    JSR LoadSceneGFX
;;;;;;;;;;;;;;;;;;;;;
#org $D4CE, $3D4DE
    JSR GetServerItem_Bankswitch
;;;;;;;;;;;;;;;;;;;;
#org $ED21, $3ED31
    LDA #$0B
    JSR SwitchCodeBank
    JMP DisplayItem
;;;;;;;;;;;;;;;;;;;;
#org $E769, $3E779
    JMP $E538 ; Redirect the failed item stab code to do the major pickup animation
;;;;;;;;;;;;;;;;;;;
#org $C212, $3C222
    JSR SkipSpriteHide
;;;;;;;;;;;;;;;;;;;
#org $C358, $3C368
    JMP SetStartingData
;;;;;;;;;;;;;;;;;;
#org $A162, $2172
    JMP DisplayQuestItemsOnMenu
;;;;;;;;;;;;;;;;;;;
#org $CABE, $3CACE
    JSR SaveAPFile

;;;;;;;;;;;;;;;;;;;;;;;;;;
#org $C245, $3C255
    PHA
    LDA #$0B
    JSR $FFCC
    PLA
    JMP AlwaysEnableText
;;;;;;;;;;;;;;;;;;;;;;;;
#org $A1DD, $21ED
    LDA $F7 ; Change the game over code to check controller 1 instead of 2
;;;;;;;;;;;;;;;;;;;;;;;;
#org $9C99, $1CA9
    #byte $D0, $B9, $FC ; Move keyx slightly to the right

#org $A14D, $215D
    JMP WritePalaceKeysForMenu
;;;;;;;;;;;;;;;;;;;;;;;;;
#org $A1E3, $21F3
    JMP SwitchCurKeys
;;;;;;;;;;;;;;;;;;;;;;;;;;
#org $A1C9, $21D9
    JMP SaveEXP_ManualGameOver

#org $CA5F, $3CA6F
    JSR HandleGameOver ; overwrite the blanking of EXP when dying and save it into the file
    NOP
    NOP
    NOP
;;;;;;;;;;;;;;;;;;;;;;;;;
#org $CB08, $3CB18
    JMP ContinueMenuDisplayThirdOption

#org $CAB7, $3CAC7
    JMP HandleThirdContinueInput

#org $CAC4, $3CAD4
    JMP RespawnHandler
;;;;;;;;;;;;;;;;;;;;;;;;
#org $D155, $3D165
    JSR ShowThirdOptionOnContinueMenu

#org $CABC, $3CACC
    LDA #$00 ; Remove the palette flash timer when hitting save
;;;;;;;;;;;;;;;;;
#org $910F, $111F
    JMP SetBossKeyDoorPosition


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
#org $AA70, $2A80
CodeBanks:
    #byte $07 ; Title

    #byte $08 ; West hyrule
    #byte $08 ; East Hyrule
    #byte $08 ; Town

    #byte $09 ; Palace 1
    #byte $09 ; Palace 2
    #byte $09 ; Great Palace

    #byte $08 ; Ending

    #byte $07 ; Overworld

    #byte $09 ; Palce 3
    #byte $09 ; Palace 4
    #byte $09 ; Palace 5
    #byte $09 ; Palace 6
LoadFuncs:
    #word InitCommonGFX ; Title Screen
    #word LoadBankedGFX ; West Hyrule overworlds
    #word LoadBankedGFX ; East Hyrule Overworlds
    #word LoadBankedGFX ; Towns

    #word LoadPalaceGFX ; Palace 1
    #word LoadPalaceGFX ; Palace 2
    #word LoadPalaceGFX ; Great Palace

    #word LoadBankedGFX ; Ending

    #word LoadOverworldGFX ; Overworld map

    #word LoadPalaceGFX ; Palace 3
    #word LoadPalaceGFX ; Palace 4
    #word LoadPalaceGFX ; Palace 5
    #word LoadPalaceGFX ; Palace 6
;;;;;;;;;;;;;;;;;;;;;;;;;;;;
SwitchGFXBank:
    PHA
    TAX
    LDA #$00
    STA $7B65 ; Boss room flag
    STA $7A16 ; Items per room
    LDA #$FF
    STA $7B6F

    LDA LoadFuncs,X
    STA $00
    LDA LoadFuncs + 1,X
    STA $01
    PLA
    PHA

    LSR
    TAX
    LDA CodeBanks,X
    TAX
    PLA
    RTS
;;;;;;;;;;;;;;;;;;;;;;;
; Loads ganon's silhouette for the game over screen
LoadGameOverGraphic:
    LDA #$FF
    STA $7A13 ; Reset so we reload palace stuff
    LDA #$00
    STA $2001
    LDA #$10
    JSR InitGFXBankswitch
    LDA #$1E
    STA $2001

    LDA #$02
    STA $E9
    JMP $CA4D
;;;;;;;;;;;;;;;;;;;;;;;
; Preps and loads the incoming bank to CHR Ram
LoadSceneGFX:
    PHA
    LDA #$00
    STA $2000
    PLA
    JSR InitGFXBankswitch
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Gets an AP item from the server.
;Received items are stored at $7A10
GetServerItem_Bankswitch:
    JSR $968D
    LDA #<GetServerItem
    STA $00
    LDA #>GetServerItem
    STA $01
    LDA #$0B
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;;;
; Jumps to DisplayItem in bank b
DisplayItem_Bankswitch:
    LDA #<DisplayItem
    STA $00
    LDA #>DisplayItem
    STA $01
    LDA #$0B
    JMP LoadNewBank
    .Return:
    PLA
    CMP #$01
;;;;;;;;;;;;;;;;;;;;;;;;;
; Prevents the game from hiding sprites on menu if it's an AP Key box
SkipSpriteHide:
    LDA $7A14
    BNE .Skip
    JSR $D250
.End:
    RTS
.Skip:
    LDA $525
    BPL .End ; We want to CONTINUE disabling the hide until the whole menu is cleared
    LDA #$00
    STA $7A14
    BEQ .End
;;;;;;;;;;;;;;;;;;;
; Palace keys on the menu
WritePalaceKeysForMenu:
    STA $0362
    LDA $7A13
    BPL .WriteCurPal
    LDA #$00 ; Reset to 0 if not in a palace
.WriteCurPal:
    STA $7A17 ; Selected palace
    CMP #$06 ; Great Palace
    BNE .GetPalaceNumGFX
    LDA #$0F ; This will render the number as 'G'
.GetPalaceNumGFX:
    CLC
    ADC #$D1
    STA $787F
    LDX $7A17
    LDA $7A20,X ; palace keys table
    CLC
    ADC #$D0
    STA $7882
    LDA BitTable_Bank0,X
    BIT $7A28 ; Check this palace's Boss Key
    BEQ .Skip
    LDA #$B9
    STA $7890

    .Skip:
    JMP $A159
;;;;;;;;;;;;;;;;;;;;;;;;;
; Switches the selected palace to scroll through the owned keys
SwitchCurKeys:
    PHA
    LDA $F5
    AND #$03 ; Pressing left or right
    BNE .SwitchKeys
.SpellCheck:
    PLA
    LDA #$00
    LDY #$07
    JMP $A1E7
.SwitchKeys:
    TYA
    PHA
    TXA
    PHA

    LDA #$02 ; Holding left
    BIT $F5
    BEQ .IncrementKeys
    DEC $7A17
    JMP .DecrementKeys
.IncrementKeys:
    INC $7A17
.DecrementKeys:
    LDA $7A17
    BMI .UnderflowKeys
    CMP #$07
    BCS .OverflowKeys
    JMP .UseKeys
;---------------
.UnderflowKeys:
    LDA #$06 ; Great palace key
    STA $7A17
    BNE .UseKeys
.OverflowKeys:
    LDA #$00 ; First key, roll over
    STA $7A17
    BEQ .UseKeys
;-------------------
.UseKeys:
    LDA #$10
    STA $EF ; Play the scroll sound
    LDY #$00

    LDA $072C
    CLC
    ADC #$78
    AND #$F0
    STA $01
    LDA $072A
    ADC #$00
    AND #$01
    ASL
    ASL
    ADC #$22

    STA $302,Y
    LDA $01
    LSR
    LSR
    LSR
    ADC #$E1
    STA $303,Y

    LDA #$01
    STA $304,Y
    LDA $7A17
    CMP #$06 ; Great Palace
    BNE .SetPalNum
    LDA #$0F
.SetPalNum:
    CLC
    ADC #$D1
    STA $305,Y
; Set the key number here
    LDA $303,Y
    CLC
    ADC #$03    
    STA $307,Y
    LDA $302,Y
    ADC #$00
    STA $306,Y

    LDA $303,Y
    CMP #$FD
    BCC .SkipWrap
    LDA $302,Y
    CMP #$26
    BEQ .WrapPattern1
    CMP #$22
    BNE .SkipWrap
    LDA $307,Y
    CLC
    ADC #$E0
    STA $307,Y
    LDA $306,Y
    ADC #$03
    STA $306,Y
    JMP .SkipWrap


.WrapPattern1:
; Adjust for wrapped pattern table
    LDA $307,Y
    SEC
    SBC #$20
    STA $307,Y
    LDA $306,Y
    SBC #$04
    STA $306,Y

.SkipWrap:    
    LDA #$01
    STA $308,Y
    LDX $7A17
    LDA $7A20,X ; Get Key Counter
    CLC
    ADC #$D0
    STA $309,Y ; Set the num
    LDA #$FF
    STA $30A,Y
    LDA $301
    CLC
    ADC #$0A
    STA $301
    ; Boss Keys should display an icon one tile below this one
.Skip:
    LDY #$00
    LDA $307
    CLC
    ADC #$20
    STA $30B
    LDA #$00
    ADC $306
    STA $30A
    LDA #$01
    STA $30C
    LDX $7A17 ; Current key...
    LDA BitTable_Bank0,X
    BIT $7A28 ; Check if we have the Boss Key...
    BEQ .ClearKeySpace
    LDA #$B9
    BNE .SetKey
.ClearKeySpace:
    LDA #$F4
.SetKey:
    STA $30D
    LDA #$FF
    STA $30E
.SkipBKeyCheck:
    PLA
    TAX
    PLA
    TAY
    JMP .SpellCheck
;;;;;;;;;;;;;;;;;;;
; Sets up some data when the game is loaded into
SetStartingData:
; Handle starting lives
    LDA #$00
    STA $7B6C ; Reset for the Dark Room flag
    LDA OptionFlag_StartingLivesCounnt
    CLC
    ADC $7A19 ; Number of saved max lives
    CMP #$09
    BCC .SetCount
    LDA #$09 ; Capped at 9
.SetCount:
    STA $0700
; Restores EXP here
    LDA $7A30
    STA $775
    LDA $7A31
    STA $776
    LDA OptionFlag_KeepEXP
    STA $7B6D
    LDA OptionFlag_PalaceRespawn
    STA $7B6E
    JSR SetSpawnLocation
    JMP $C35D
;;;;;;;;;;;;;;;;;;;;;;;;;;
; Displays letters corresponding to the Quest items when opening the menu
Bank0_QItemOffsets:
    #byte $00
    #byte $02
    #byte $04

    #byte $02
    #byte $01
    #byte $03

Bank0_QItemBits:
    #byte $10
    #byte $40
    #byte $20
    
    #byte $08
    #byte $01
    #byte $01
QuestItemLetters:
    #byte $ED ; Trophy
    #byte $E5 ; Water of Life
    #byte $DC ; Child

    #byte $DB ; Bagus letter
    #byte $E6 ; Mirror
    #byte $F0 ; Water


DisplayQuestItemsOnMenu:
    LDX #$00
    LDY #$00
.Loop:
    LDA Bank0_QItemBits,Y
    STA $00

    LDA Bank0_QItemOffsets,Y
    TAX
    LDA $798,X ; Look up the flags based on the item's offset
    BIT $00
    BEQ .SkipSet
    LDA QuestItemLetters,Y
    CPY #$03
    BCS .SecondRow
    STA $7805,Y
    BNE .SkipSet
.SecondRow:
    STA $7806,Y
.SkipSet:
    INY
    CPY #$06
    BNE .Loop


    LDA $0700
    JMP $A165
;;;;;;;;;;;;;;;;;;;;
; Saves data from the Current file data into reserve memory
SaveAPFile:
    STA $07B0
    TYA
    PHA
    TXA
    PHA
    LDX $0772
    LDA #$00
.CheckFileLoop:
    CPX #$00
    BEQ .HaveFileOffset
    CLC
    ADC #$30
    DEX
    JMP .CheckFileLoop
.HaveFileOffset:
    LDY #$00
    TAX
.CopyLoop:
    LDA $7A10,Y
    STA $7A50,X
    INX
    INY
    CPY #$30
    BNE .CopyLoop
    PLA
    TAX
    PLA
    TAY
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Sets up exp restoration when
; manually pulling up the menu via Up +A
SaveEXP_ManualGameOver:
    LDA #$01
    STA $7B6D ; KeepExp flag. We want manual game overs to always set this regardless of player options
    STA $7B6E ; Same thing with the Respawn flag
    JSR StoreEXPToFile
    JMP $A1CF


;Writes the current EXP into AP File memory, at $7A30
StoreEXPToFile:
    LDA $7B6D ; if this is 0, zero out the Saved EXP
    BEQ .StoreZero
    LDA $775
    STA $7A30
    LDA $776
    STA $7A31
    RTS
.StoreZero:
    LDA #$00
    STA $775
    STA $776
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;
; Selection handler for a third option on the Continue menu
ContinueMenuDisplayThirdOption:
    INC $304 ; Increase this one extra tile
    INC $304
    LDA #$F4
    STA $308 ; Extra tile
    STA $309
    LDA #$FF
    STA $30A ; And close this out
    LDA $0488
    CMP #$02  
    BEQ .Clear ; Roll this over
    INC $0488
    LDA $0488
    JMP $CB10
.Clear:
    LDA #$00
    STA $0488
    JMP $CB10
;;;;;;;;;;;;;;;;;;;;;;;;
; Specifies that only the Save option should behave as save
HandleThirdContinueInput:
    LDA $0488
    CMP #$01
    BNE .LoadGame
    JMP $CABC
.LoadGame:
    JMP $CAC4
;;;;;;;;;;;;;;;;;;;;;;;;;
TownRooms:
    #byte $FF
    #byte $02 ; Rauru
    #byte $05 ; Ruto
    #byte $08 ; Saria
    #byte $0B ; Mido

    #byte $0E ; Nabooru
    #byte $11 ; Darunia
    #byte $12 ; New Kasuto
    #byte $17 ; Kasuto

    #byte $06 ; Saria westside
;;;;;;;;;;;;;;;;;;
; Make sure kasuto/new kasuto arent swapped?
TownMapPos:
    #byte $FF
    #byte $2C ; Rauru
    #byte $2E ; Ruto
    #byte $30 ; Saria
    #byte $32 ; Mido

    #byte $2C ; Nabooru
    #byte $2E ; Darunia
    #byte $31 ; New Kasuto
    #byte $32 ; kasuto

    #byte $30 ; Saria westside, check to make sure these aren't reversed or anything

; Determine where we go when spawning
RespawnHandler:
    LDA #$00
    STA $775
    STA $776
    STA $756
    STA $755 ; We need to force zero this or else it would all get set to 2 by the cursor read

    LDA $0488
    CMP #$02
    BNE .SkipClear
    LDA #$00 ; If we chose Warp to Start, zero out the LastKnownLocation variable
    STA $7A32
    JMP $CAD7 ; Skip the palace check and always go to start
.SkipClear:
    JMP $CAD0

;;;;;;;;;;;;;;;;;;;;;;
; Sets the starting position variables for the last visited town
SetupTownSpawn:
    TAX
    LDA TownRooms,X
    STA $561 ; Set the room we need to spawn in
    CPX #$09
    BEQ .LoadSariaLeftSide
    TXA
    TAY
    DEY
    STY $56B ; Set the Current Town variable
    LDA #$00
    STA $75B ; Mark that we're not in a building in case we were

    CPY #$04
    BCS .EastTowns
    LDA #$00
    STA $706 ; Set the continent
    LDA #$01
    STA $707
    BNE .WestTowns
.EastTowns:
    LDA #$02
    STA $706
    STA $707
.WestTowns:
    CPX #$07
    BEQ .NewKasutoLeftEntrance
    LDA #$01
    STA $701
    LDA #$03
    STA $75C ; Set the spawn pos
    BNE .WestTownSaria
.NewKasutoLeftEntrance:
    LDA #$00
    STA $701
    LDA #$00
    STA $75C ; Set the spawn pos

.WestTownSaria:
    LDA TownMapPos,X
    STA $748
    RTS
.LoadSariaLeftSide:
    LDA #$00
    STA $701
    LDA #$00
    STA $75C ; Set the spawn pos
    BEQ .WestTownSaria
;;;;;;;;;;;;;;;;;;;;;;;;;
PalaceStartRooms:
    #byte $00 ; Parapa
    #byte $0E ; Midoro
    #byte $00 ; Island
    #byte $0F ; Maze
    #byte $23 ; Sea
    #byte $24 ; Three-Eye
    #byte $00 ; Great Palace
PalaceMapPositions:
    #byte $34
    #byte $35
    #byte $36
    #byte $34
    #byte $34
    #byte $35
    #byte $36
PalaceWorldType:
    #byte $03
    #byte $03
    #byte $04
    #byte $04
    #byte $03
    #byte $04
    #byte $05
PalaceOverworldType:
    #byte $00
    #byte $00
    #byte $00
    #byte $01
    #byte $02
    #byte $02
    #byte $02
PalaceLevelIndex:
    #byte $00
    #byte $01
    #byte $02
    #byte $00
    #byte $00
    #byte $01
    #byte $02
;;;;;;;;;;;;;;;;;;;;;;;;;
; Sets starting variables for Palaces
SetupPalaceSpawn:
    ;STA $7A13 ; Setup the CurPalace var
    TAX
    LDA PalaceStartRooms,X
    STA $561 ; Setup the starting room
    LDA #$00
    STA $75C
    STA $701 ; Enter from the left side
    LDA PalaceMapPositions,X
    STA $748 ; Set up the overworld position
    LDA PalaceWorldType,X
    STA $707
    LDA PalaceOverworldType,X
    STA $706
    LDA PalaceLevelIndex,X
    STA $56C
    RTS

;;;;;;;;;;;;;;;;;;;;;;;;
; Sets spawn data when loading into the game
SetSpawnLocation:
    LDA #$00
    STA $075A ; Reset the current Encounter Type

    LDA $7A32
    BNE .SpawnAdvanced
    RTS
.SpawnAdvanced:
    AND #$80
    BNE .PalaceSpawn
    LDA $7A32
    JSR SetupTownSpawn
    RTS
.PalaceSpawn:
    LDA $7A32
    AND #$7F ; Filter out the Palace bit
    JSR SetupPalaceSpawn
    RTS
;;;;;;;;;;;;;;;;;;;;;;
; Clears/sets some stuff when getting a Game Over via death
HandleGameOver:
    JSR StoreEXPToFile
    LDA OptionFlag_PalaceRespawn
    BNE .SkipRespawnClear
    LDA #$00 ; Zero out the last location
    STA $7A32
.SkipRespawnClear:
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;
ContinueMenu_WarpOption:
    #byte $F0, $DA, $EB, $E9, $F4 ; WARP
    #byte $ED, $E8, $F4 ; TO
    #byte $EC, $ED, $DA, $EB, $ED, $FF ; START

; Writes or tries to write the third option for the Continue screen
ShowThirdOptionOnContinueMenu:
    TXA
    PHA
    LDX #$00
    LDA #$21
    STA $2006
    LDA #$4C
    STA $2006
.TileLoop:
    LDA ContinueMenu_WarpOption,X
    CMP #$FF
    BEQ .Done
    STA $2007
    INX
    JMP .TileLoop
.Done:
    PLA
    TAX
    LDA #$08
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;
BitTable_Bank0:
    #byte $01, $02, $04, $08, $10, $20, $40, $80
;;;;;;;;;;;;;;;;;;;;;;;;
; Manually shoves boss key doors over to the left
SetBossKeyDoorPosition:
    LDA OptionFlag_BossDoors
    BEQ .SkipBossCheck
    LDA $7B65 ; Check if we're actually in a boss room
    BEQ .SkipBossCheck
    LDA #$00
    STA $3D ; override the door to X-page 0
    LDA #$E0
    STA $4F ; And the X-pos
    JMP $9118 ; Sip the rest of door positioning
.SkipBossCheck:
    LDA $0758
    JMP $9112