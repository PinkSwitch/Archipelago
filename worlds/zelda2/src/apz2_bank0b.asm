#org $8000, $2C010
SprData_Containers:
    #if DevDebug == 1
        #incbin "devdebug_gfx_containers.bin" ; 1800 in ROM
    #else
        #pad SprData_Containers + $40, $69
    #endif
SprData_WHyruleItems:
    #if DevDebug == 1
        #incbin "devdebug_gfx_westquestitems.bin" ; 32E0 in ROM
    #else
        #pad SprData_WHyruleItems + $40, $69
    #endif
SprData_Baby:
    #if DevDebug == 1
        #incbin "devdebug_gfx_eastquestitems.bin" ; 5300 in ROM
    #else
        #pad SprData_Baby + $20, $69
    #endif
SprData_ShieldBook:
    #incbin "apz2_shield_book.bin"
SprData_JumpBook:
    #incbin "apz2_jump_book.bin"
SprData_LifeBook:
    #incbin "apz2_life_book.bin"
SprData_FairyBook:
    #incbin "apz2_fairy_book.bin"
SprData_FireBook:
    #incbin "apz2_fire_book.bin"
SprData_ReflectBook:
    #incbin "apz2_rflect_book.bin"
SprData_SpellBook:
    #incbin "apz2_spell_book.bin"
SprData_ThndrBook:
    #incbin "apz2_thndr_book.bin"
SprData_BaguLetter:
    #incbin "apz2_bagu_letter.bin"
SprData_Mirror:
    #incbin "apz2_mirror.bin"
SprData_Water:
    #incbin "apz2_waterbottle.bin"
SprData_UpThrust:
    #incbin "apz2_upstab.bin"
SprData_DownThrust:
    #incbin "apz2_downstab.bin"
SprData_APFiller:
    #incbin "apz2_apitemfiller.bin"
SprData_APProg:
    #incbin "apz2_apitemprog.bin"
SprData_ProgJuumpBook:
    #incbin "apz2_prog_book.bin"
SprData_BossKey:
    #incbin "apz2_bosskey.bin"

SpritePointers:
    #word SprData_Containers ; Heart/Magic containers
    #word SprData_WHyruleItems ; Water of Life
    #word SprData_WHyruleItems ; Trophy
    #word SprData_Baby ; Baby

    #word SprData_ShieldBook
    #word SprData_JumpBook
    #word SprData_LifeBook
    #word SprData_FairyBook
    #word SprData_FireBook
    #word SprData_ReflectBook
    #word SprData_SpellBook
    #word SprData_ThndrBook

    #word SprData_BaguLetter
    #word SprData_Mirror
    #word SprData_Water

    #word SprData_UpThrust
    #word SprData_DownThrust

    #word SprData_APFiller
    #word SprData_APProg

    #word $0000
    #word $0000
    #word $0000
    #word $0000
    #word $0000
    #word $0000
    #word $0000

    #word SprData_ProgJuumpBook

    #word SprData_BossKey
    #word SprData_BossKey
    #word SprData_BossKey
    #word SprData_BossKey
    #word SprData_BossKey
    #word SprData_BossKey
    #word SprData_BossKey
;-----------------------------
#align $800, $00 ; Allocate space for item sprites so we don't interfere with this table
;2C486
BossItemTable:
    #byte $0F ; Parapa
    #byte $08 ; Midoro
    #byte $08 ; Island
    #byte $08 ; Maze
    #byte $08 ; Sea
    #byte $08 ; Hidden
    #byte $08 ; Great
MiniBossItemTable:
    #byte $08
    #byte $08
;;;;;;;;;;;;;;;;;;;;;;;;;;
;2C48F
OverworldBottles:
    #byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
PalSet1Bottles:
    #byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
PalSet2Bottles:
    #byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
GPalBottles:
    #byte $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;2C4CF
SpellLocations:
    #byte $17, $18, $19, $1A, $1B, $1C, $1D, $1E
;2C4D7
QuestLocations:
    #byte $23 ; Down stab
    #byte $22 ; Up stab
    #byte $20 ; Mirror
    #byte $21 ; Water
    #byte $1F ; Letter
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Zero out this table if containers are not required
RequiredMagicContainers:
    #byte $00 ; Rauru
    #byte $00 ; Ruto
    #byte $00 ; Saria
    #byte $00 ; Maido

    #byte $01 ; Nabooru
    #byte $02 ; Darunia
    #byte $04 ; Kasuto
    #byte $03 ; New Kasuto

; Loads item sprites for overworld graphics
;CHR RAM Space
;Field: $1800
;Palace: $1A00
;Towns: $1800

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;

LoadSpriteSingle:
    LDY #$00
.Loop:
    lda ($00),y  ; copy one byte
    sta $2007
    INY
    CPY #$20
    BNE .Loop
    RTS

;0769 = CurRmBnk
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
ServerTiles:
    #byte $65
    #byte $85
    #byte $85
    #byte $35
    #byte $35
    #byte $D4

; Gets an item from the Server. 
;Item at 7A10

GetServerItem:
    LDA $13
    CMP #$08
    BEQ .SkipHoldCheck ; We don't need to check if we're holding an item as a fairy
    LDA $049C
    BNE .Return ; If we already have an item in our hands, don't get one now
.SkipHoldCheck:
    LDA $524
    BNE .Return ; Don't get an item if we're in any kind of menu or textbox

    LDA $0C94
    BNE .Return ; Don't get an item while dying

    LDA #$10
    BIT $7B65
    BNE .Return ; Bit 0x10 of the Boss flag is used to signify no item handling. This is only set after defeating Dark Link
    
    LDA  $80 ; Link anim
    CMP #$0A ; Getting hurt
    BEQ .Return ; Don't get an item while we're in the hurt pose. This covers taking damage as well as death from non-damage

    LDA $DE
    BNE .Return ; Don't get an item if Link is frozen (for like scenes and stuff)

    LDA $7A18 ; THis is a special Local-Only flag
    BEQ .CheckNormal
    JMP CheckSpecialItem
.Return:
    JMP .RetLong

.CheckNormal:
    LDA $7A10 ; Only run this code if we've actually received an item
    BEQ .RetLong

    SEC
    SBC #$01 ; Item IDs in Ap are 1-indexed so we need to subtract to get the true ID

    JSR LoadItemSprite
    LDA #$00
    STA $0743 ; Zero out elevator momentum so it doesn't keep going to the abyss

    LDA $00
    CLC
    ADC $7A11
    STA $00
    LDA #$00
    ADC $01
    STA $01

    LDA $301
    CMP #$18
    BCS .RetLong ; Don't draw if we're busy this frame

    LDA $725 ; This is some sort of render or dma flag? C0CA loads this, and if nonzero, doesn't use the VRAM buffer for this frame
    BNE .RetLong

    JSR SetupVramAddressForItem
    JSR WriteItemToVRAM
    CMP #$00 ; Check if we actually finished writing the item or not
    BEQ .RetLong
    LDA #$70
    STA $049C ; Set the Item Display timer

    LDA $7A10
    SEC
    SBC #$01 ; Set to actual in-game ID
    STA $049D ; Set the item ID for the display
    JSR GetItemArbitrary
    LDA #$10
    STA $EB ; Play the item get jingle
    LDA $0707
    TAX
    LDA ServerTiles,X
    STA $7A12 ; Set the Server Item vram address to the Display loader
    LDA $7A10
    SEC
    SBC #$01

    CMP #$0E ; Magic container
    BEQ .LoadRight
    CMP #$13 ; Water of life
    BEQ .LoadRight
    BNE .LoadLeft
.LoadRight: ; These items need to render the right half instead of the left
    INC $7A12
    INC $7A12
.LoadLeft:
    LDA #$00
    STA $7A10
.RetLong:
    LDA #$00
    JMP ReturnCode
;;;;;;;;;;;;;;;;;;
; Writes an 8x8 tile at 0x00 to VRAM, for item sprites
WriteItemToVRAM:
    LDA $301
    TAX
    LDA #$40 ; Received items are always at XX40. previous sub sets the high byte
    CLC
    ADC $7A11
    STA $303,X
    LDA #$10 ; Load 8 tiles per frame
    STA $304,X
    LDY #$00
.Loop:
    LDA ($00),Y
    STA $305,X
    INX
    INY
    CPY #$10
    BNE .Loop
    LDA #$FF
    STA $305,X
    LDA $301
    CLC
    ADC #$13
    STA $301

    LDA $7A11 ; Check the number of frames we've rendered
    CMP #$30
    BEQ .ReturnSuccess
    CLC
    ADC #$10
    STA $7A11
    LDA #$00
    RTS
.ReturnSuccess:
    LDA #$00
    STA $7A11
    LDA #$01 ; Reset the counter and mark this as a success
    RTS
;;;;;;;;;;;;;;;;;;;;;;;
; Pointer table of where we write inbound items
ReceivedItemPatternTablePointers:
    #byte $16 ; Overworld
    #byte $18 ; Towns
    #byte $18 ; Towns
    #byte $13 ; Palaces
    #byte $13 ; Palaces
    #byte $0D ; Great Palace

; Sets up the VRAM address for items based on where we currently are
SetupVramAddressForItem:
    LDA $301
    TAY
    LDA $707 ; Current 'world' type
    TAX
    LDA ReceivedItemPatternTablePointers,X
    STA $302,Y
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;
; Loads a GFX pointer for the item ID in A
LoadItemSprite:
    CMP #$0E
    BEQ .LoadContainer
    CMP #$0F
    BEQ .LoadContainer ; Heart/Magic containers need to be loaded in
    CMP #$13
    BCC .SkipSpriteLoad ; If it's *not* a container, anything under 13 is always loaded, so we can skip this part
    SEC
    SBC #$12
    ASL
.SetSprite:
    TAX
    LDA SpritePointers,X
    STA $00
    LDA SpritePointers+1,X
    STA $01
.SkipSpriteLoad:
    RTS
.LoadContainer:
    LDA #$00
    BEQ .SetSprite
;;;;;;;;;;;;;;;;;;;;;;;;
CustomItemPalettes:
    #byte $01, $01, $01, $01, $01, $01, $01, $01 ; Spells
    #byte $01, $01, $01 ; Quest items
    #byte $01, $01 ; Techs
    #byte $01, $01 ; AP item

; Checks a flag to determine whether or not to display held items normally, or use the special Received address
DisplayItem:
    LDA $049D
    CMP #$0E
    BEQ .LoadCustom
    CMP #$0F
    BEQ .LoadCustom
    CMP #$13
    BCS .LoadCustom
.LoadCommon:
    ; Items that are always loaded and don't need repointing
    ASL
    TAY
    LDA $EE7F,Y
    STA $0221
    LDA #$2C
    STA $00
    LDA #$ED
    STA $01
    LDA $0769
    JMP LoadNewBank

.LoadCustom:
    CMP #$25
    BCS .LoadKey
.PastKeys:
    LDA $7A12 ; Instead of loading the tile, use the previously set custom tile num
    STA $0221
    LDA $049D
    CMP #$16 ; Start of my 16x16 sprites
    BCS .LoadSpr16
    LDA #$00
    BEQ .LoadSpr8
.LoadSpr16:
    LDA #$02 ; 16x16 sprites need to increment the second tile by 2
.LoadSpr8:
    STA $00
    LDA $7A12
    CLC
    ADC $00
    STA $0225 ; Right half of the item sprite
    ; Alighn the sprite with link horizontally
.ForceLoad:
    LDA $CC
    CLC
    ADC #$08
    STA $0223
    CLC
    ADC #$08
    STA $0227
    ; Align the sprite vertically
    LDA $29
    SEC
    SBC #$10
    STA $0220
    STA $0224


    LDA $049D
    CMP #$16
    BCS .SetCustomAttributes
.KeyAttr:
    LDA #$01
    STA $0222
    LDA #$41
    STA $0226 ; Mirror the right half and set both sprites to use Palette 1
    BNE .End
.SetCustomAttributes:
    SEC
    SBC #$16
    CMP #$0F
    BCS .IgnoreCusAttr ; Keys
.CustomTwo:
    ;TAX
    ;LDA CustomItemPalettes,X
    LDA #$01 ; Standard Items palette
    STA $0222
    STA $0226
.End:
    LDA $0769
    JMP ReturnCode
.IgnoreCusAttr:
    CMP #$16 ; Past Keys
    BCS .CustomTwo
    JMP .KeyAttr
;;;;;;;;;;;;;;;
.LoadKey:
    CMP #$2C
    BCS .PastKeys
    LDA #$66
    STA $0221
    LDA #$F5
    STA $0225
    JMP .ForceLoad




; Gives an item to the player and plays a sound if appropriate
GetItemArbitrary:
    AND #$7F
    PHA
    ASL
    TAX
    LDA ItemFunctions,X
    STA $00
    LDA ItemFunctions+1,X
    STA $01
    JMP ($0000)
;;;;;;;;;;;;;;;;;;;
; Adds standard major items to the inventory
GiveMajorItem:
    PLA
    TAX
    LDA #$A0
    STA $074B ; Set a flash animation timer for majors

    LDA #$01
    STA $785,X ; Majors inventory
    CPX #$00 ; Candle
    BNE .SkipCandleCaveCheck
    LDA $7B6C ; Check if we're in a dark room
    BEQ .SkipCandleCaveCheck
    ;If we're in a dark room and we received the candle, update the palette data to undarken the cave

    LDX #$00
    STX $7B6C ; Clear the Dark Room flag
    LDA #$3F
    STA $302,X
    LDA #$00
    STA $303,X
    LDA #$20
    STA $304,X
.TileLoop:
    LDA $7929,X ; Cave tile palettes
    STA $305,X
    INX
    CPX #$10
    BNE .TileLoop
.SpriteLoop:
    LDA $79A9,X ; 79B9 is where the sprite palettes are stored
    STA $305,X
    INX
    CPX #$20
    BNE .SpriteLoop
    LDA #$FF
    STA $305,X


.SkipCandleCaveCheck:
    RTS
;;;;;;;;;;;;;;;;;;;
; Gives the player points incrementally
PointValues:
    #word $0032
    #word $0064
    #word $00C8
    #word $01F4

GivePoints:
    PLA
    SEC
    SBC #$0A
    ASL
    TAX
    CLC
    LDA PointValues,X
    ADC $756 ; Add to the Incremental Points buffer
    STA $756
    LDA PointValues+1,X
    ADC $0755
    STA $755
    RTS
;;;;;;;;;;;;;;;;;;;;;
MaxValues:
    #byte $50, $F0

; Gives the player a heart or magic container
GiveContainer:
    PLA
    SEC
    SBC #$0E
    TAX
    LDA $783,X
    CMP #$08 ; Check if we've maxed out the number of containers
    BCS .GiveMax
    INC $783,X ; If we're not at max count, increment the count
.GiveMax:
    LDA MaxValues,X
    STA $070C,X ; Slowly max out Mp/HP
    RTS
;;;;;;;;;;;;;;;;;;;;
MagicValues:
    #byte $10, $40

; Gives the blue/red magic refill pickups
GiveMagicRefill:
    PLA
    SEC
    SBC #$10
    TAX
    LDA MagicValues,X
    CLC
    ADC $070C ; Add the magic to the incrementor
    BVS .CapMagic
.Add:
    STA $070C
    RTS

.CapMagic:
    LDA #$FF
    BNE .Add
;;;;;;;;;;;;;;;;;;;
; Adds a life to the player
; Todo. Lives should also increment your starting max
Give1Up:
    PLA
    LDA $7A19 ; Max lives
    CMP #$09
    BCS .SkipMax
    INC $7A19
.SkipMax:
    LDA $0700
    CMP #$09
    BCS .Ignore
    INC $0700
.Ignore:
    RTS
;;;;;;;;;;;;;;;;;;;
QuestItemBits:
    #byte $40 ; Water of Life
    #byte $10 ; Trophy
    #byte $20 ; Child
    #byte $08 ; Bagu's letter
    #byte $01 ; Mirror
    #byte $01 ; Water
QuestItemOffsets:
    #byte $02 ; Water
    #byte $00 ; Trophy
    #byte $04 ; Child
    #byte $02 ; Letter
    #byte $01 ; Mirror
    #byte $03 ; Water
GetQuestItem:
    PLA
    SEC
    SBC #$13
    CMP #$03
    BCC .LoadFirstQuestSet ; Letter/water/mirror have higher IDs
    SEC
    SBC #$08 ; Continue where it left off
.LoadFirstQuestSet:
    TAX
    LDA QuestItemBits,X
    PHA
    LDA QuestItemOffsets,X
    TAX
    PLA
    ORA $798,X ; Set the flag for this item
    STA $798,X
    RTS
;;;;;;;;;;;;;;;;;;;;
; Gives a spell
GetSpell:
    PLA
    SEC
    SBC #$16
    TAX
    LDA #$01
    STA $77B,X ; Owned spells
    RTS
;;;;;;;;;;;;;;;;;;;;;;
; Gets a sword tech
TechBits:
    #byte $04, $10
GetSwordTech:
    PLA
    SEC
    SBC #$21
    TAX
    LDA TechBits,X
    ORA $0796
    STA $796 ; Set the sword bits
    RTS
;;;;;;;;;;;;;;;;;;;;;
; AP items. Don't do anything
GetAPItem:
    PLA
    RTS
;;;;;;;;;;;;;;;;;;;
ItemPoses:
    #byte $0C, $0D, $0D, $0E, $0E, $0E
; Gets per-palace keys
GetKey:
    PLA
    SEC
    SBC #$25
    TAX
    LDA $7A20,X
    CMP #$09
    BCS .Skip
    CLC
    ADC #$01
.Skip:
    STA $7A20,X
    INX
    TXA
    STA $7A14 ; Set the custom key text
    LDA #$02
    STA $074C ; And enable textbox
    STA $DE ; Freeze link
    LDA $707
    TAX
    LDA ItemPoses,X
    STA $80
    LDA #$02
    STA $9F ; Make Link's sprite face the proper direction
    LDA #$01
    STA $049C ; Reset this to one frame for the textbox
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;
; Gets progressive Jump > Fairy Spell
GetProgressiveJump:
    PLA
    LDA #$01
    LDX $77C
    BEQ .GiveJump
    INX ; If we do have jump, increment by to get Fairy instead
.GiveJump:
    STA $77C,X ; Activate this Spell
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;
BitTable:
#byte $01, $02, $04, $08, $10, $20, $40, $80

GetBossKey:
    PLA
    SEC
    SBC #$2D ; Get the Key ID
    TAX
    LDA BitTable,X
    ORA $7A28 ; Set the Owned Boss Key Bit
    STA $7A28
    INX
    TXA
;- Same text handler as normal keys
    STA $7A14
    LDA #$02
    STA $074C
    STA $DE
    LDA $707
    TAX
    LDA ItemPoses,X
    STA $80
    LDA #$02
    STA $9F ; Make Link's sprite face the proper direction
    LDA #$01
    STA $049C ; Reset this to one frame for the textbox

    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


; SCHasm makes me put these at the bottom
ItemFunctions:
    #word GiveMajorItem ; Candle
    #word GiveMajorItem ; Glove
    #word GiveMajorItem ; Raft
    #word GiveMajorItem ; Boots
    #word GiveMajorItem ; Flute
    #word GiveMajorItem ; Cross
    #word GiveMajorItem ; Hammer
    #word GiveMajorItem ; Magical Key
    #word $0000 ; Regular Key (UNUSED)
    #word $0000 ; (UNUSED)

    #word GivePoints ; P-bag (50)
    #word GivePoints ;P-bag (100)
    #word GivePoints ;P-bag (200)
    #word GivePoints ;P-bag (500)

    #word GiveContainer ; Magic Container
    #word GiveContainer ; Heart Container

    #word GiveMagicRefill ; Blue jar
    #word GiveMagicRefill ; Red jar

    #word Give1Up ; 1-Up doll

    #word GetQuestItem ; Trophy
    #word GetQuestItem ; Water of Life
    #word GetQuestItem ; Child

    #word GetSpell ; Shield
    #word GetSpell ; Jump
    #word GetSpell ; Life
    #word GetSpell ; Fairy
    #word GetSpell ; Fire
    #word GetSpell ; Reflect
    #word GetSpell ; Spell
    #word GetSpell ; Thunder

    #word GetQuestItem ; Letter
    #word GetQuestItem ; Mirror
    #word GetQuestItem ; Water
    
    #word GetSwordTech ; Jump Thrust
    #word GetSwordTech ; Downward Thrust

    #word GetAPItem ; Filler item
    #word GetAPItem ; Prog item

    #word GetKey ; Parapa small
    #word GetKey ; Midoro small
    #word GetKey ; Island small
    #word GetKey ; Maze small
    #word GetKey ; Sea small
    #word GetKey ; Three small
    #word GetKey ; Great small

    #word GetProgressiveJump ; Prog jump

    #word GetBossKey ; Parapa Boss
    #word GetBossKey ; Midoro Boss
    #word GetBossKey ; Island Boss
    #word GetBossKey ; Maze Boss
    #word GetBossKey ; Sea Boss
    #word GetBossKey ; Three Boss
    #word GetBossKey ; Great Boss
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Switches to Bank 03 anytime we print a textbox
AlwaysEnableText:
    CMP #$05
    BCC .Continue
    JMP $C220
.Continue:
    LDA #$82
    STA $00
    LDA #$B0
    STA $01
    LDA #$03
    JMP LoadNewBank 
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Prevents the player from getting hit during item handling
DisableEnemyCollisionWhenFrozen:
    LDA $0518 ; Don't run this if we're invincible anyways
    BNE .NoCollide
    LDA $049C ; Don't get hit if the Hold Item Timer is running
    BNE .NoCollide
    LDA $0524 ; Don't get hit if menus (and text) are open
    BNE .NoCollide
    LDA #$01
    STA $E9

    LDA #$18
    STA $00
    LDA #$E3
    STA $01
.Return:
    LDA $0769
    JMP LoadNewBank
.NoCollide:
    LDA #$68
    STA $00
    LDA #$E3
    STA $01
    BNE .Return
;;;;;;;;;;;;;;;;;;;;;;;
; Sets up custom key unlocks
CheckKeysPerPalace:
    ; When Boss Keys get implemented, check them here so they take priority over magical key
    ; D9C3 checks for Fairy doors, so edit that too.
    TXA
    PHA
    LDA OptionFlag_BossDoors ; First check that the player actually enabled boss doors
    BEQ .NormalKey
    LDA $7B65
    BEQ .NormalKey ; If the player is NOT in a Boss Room (The InBoss flag is off, handle it as normal)
    LDX $7A13 ; Check the current Palace
    LDA BitTable, X
    BIT $7A28 ; Is the Boss Key bit for this palace enabled?
    BNE .UnlockDoor ; If yes, open the door
    JMP .ExitWithoutUnlock ; Else do nothing
.NormalKey:
    LDA $078C ; Magical Key
    BNE .UnlockDoor
    LDA $7A13 ; Current Palace number
    TAX
    LDA $7A20,X ; Keys per palace
    BNE .UnlockAndConsumeKey
.ExitWithoutUnlock:
    LDA #$FD
    STA $00
    LDA #$D9
    STA $01
.Exit:
    PLA
    TAX
    LDA $0769
    JMP LoadNewBank
.UnlockDoor:
    LDA #$E7
    STA $00
    LDA #$D9
    STA $01
    BNE .Exit
.UnlockAndConsumeKey:
    DEC $7A20,X ; Decrease the per-palace key count
    JMP .UnlockDoor
;;;;;;;;;;;;;;;;;;;;

; Repoint for items we picked up on the ground
GetOnGroundItem:
    LDA $07FB ; Check if the sound is Disabled (this is for post-boss fight handling)
    BNE .SkipSound
    LDA #$00
    STA $E3
    STA $728 ; Screen locking flag after bosses, clear it here
    LDA #$02
    STA $7FB

.SkipSound:
    CPY #$08
    BCC .GetMajorItem
    CPY #$0E
    BCC .GetEXPBag
    CPY #$10
    BEQ .GetMagicRefill
    CPY #$11
    BEQ .GetMagicRefill
.GetMajorItem:
    CPY #$25
    BCC .LoadMajorSound
    CPY #$2C
    BCS .LoadMajorSound

    LDA #$08 ; Key sound effect
    STA $EF 
    BNE .LoadKeySound

.LoadMajorSound:
    LDA #$10
    STA $EB
    LDA #$00
    STA $EF ; Play the sound effect for majors
.LoadKeySound:
    TYA
    STA $049F ; Set the item for the animation
    JSR GetItemArbitrary
    LDX $10

    LDA $7B70,X ; Set up this item's VRAM Pointer
    STA $7A12

    LDA #$47
    STA $00
    LDA #$DD
    STA $01
    LDA $0769
    JMP LoadNewBank
.GetEXPBag:
    LDA #$F4
    STA $00
    LDA #$E7
    STA $01
    LDA $0769
    JMP LoadNewBank
.GetMagicRefill:
    LDA #$47
    STA $00
    LDA #$E8
    STA $01
    LDA $0769
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Override properties for some expanded items. Also, set the item's SpritePointer here.
OverrideExtendedItemProps:
    LDA $0C94
    BNE .IgnoreItem ; NEVER pick up ground items if the player is set to die
    LDA OptionFlag_GetItemsAsFairy
    BNE .SkipFairyCheck ; If the option is nonzero, ALLOW items in Fairy form
    LDA #$08
    BIT $13 ; If the player isn't allowed to do this and is in fairy form..
    BNE .IgnoreItem ; Don't do anything.

.SkipFairyCheck:
    LDA $AF,X
    AND #$7F
    CMP #$08
    BCC .Skip ; Normal major items
    CMP #$25
    BCS .CheckIfIsKey
.GoBac:
    STA $02
    LDA #$08
    BIT $13 ; Test if the player is in Fairy form
    BNE .Skip ; If the player is a Fairy, collect even on Minor items


    LDA #$2C
    STA $00
    LDA #$E5
    STA $01
    LDA $0769
    JMP ReturnAndPreserve

.Skip:
    LDA #$38
    STA $00
    LDA #$E5
    STA $01
    LDA $0769
    JMP LoadNewBank
.IgnoreItem:
    LDA #$55
    STA $00
    LDA #$E5
    STA $01
    LDA $0769
    JMP LoadNewBank
.CheckIfIsKey:
    CMP #$2C
    BCS .GoBac
    JMP .IgnoreItem
;;;;;;;;;;;;;;;;;;;;;
; Loads CHR Ram pointers for items if necessary
DisplayGroundedSprite:
    PLA
    CMP #$0E
    BEQ .LoadCustom
    CMP #$0F
    BEQ .LoadCustom
    CMP #$13
    BCS .LoadCustom
    ASL
    ADC #$2E
    TAX
    JSR $F0C6
    LDA #$2D
    STA $00
    LDA #$F1
    STA $01
    LDA $0769
    JMP LoadNewBank

.LoadCustom:
    ASL
    ADC #$2E
    TAX
    TYA
    PHA
    JSR $F0C6
    JSR ReloadSpritesSometimes
    PLA
    TAY

    LDX $10
    LDA $7B70,X
    STA $0201,Y
    LDA $7B72,X
    STA $0205,Y ; Set up the graphics
    LDA $AF,X
    CMP #$16
    BCS .LoadCustomProps
    CMP #$0E
    ;BEQ .LoadRightHalf
    CMP #$13
    ;BEQ .LoadRightHalf
    LDA #$01
    STA $0202,Y
    LDA #$41
    STA $0206,Y
    LDX $10
    LDA $0769
    JMP ReturnCode



.SetProperties:
    STA $0202,Y
    STA $0206,Y
.End:
    LDX $10
    LDA $0769
    JMP ReturnCode
.LoadCustomProps:
    CMP #$25
    BCS .LoadPalaceKeys
.LoadPastKeys:
    SEC
    SBC #$16
    TAX
    LDA #$01
    BNE .SetProperties
.LoadForce:
    LDA #$66
    STA $0201,Y
    LDA #$F5
    STA $0205,Y

    LDA #$01
    STA $0202,Y
    STA $0206,Y
    BNE .End
.LoadPalaceKeys:
    CMP #$2C
    BCS .LoadPastKeys
    JMP .LoadForce
;;;;;;;;;;;;;;;;;;;;;;;;
; Increments a value per item in the current room
SetActiveItemCount: 
    LDA #$00
    STA $7B64
    LDA #$01
    STA $1A,X
    STA $B6,X
    STA $A1,X
    STA $057E,X
    INC $7A15 ; Increment the items counter
    LDA #$E5
    STA $00
    LDA #$C9
    STA $01
    LDA $0769
    LDY $072F
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;;;
; Loads item sprites on the ground into CHR-RAM
LoadGroundedItemSprites:
    LDA $7A15 ; Number of items we need to load in this room
    BEQ .SkipLoadingSprites
    LDA #$00
    STA $7A16
.LoadNextItemSprite:
    LDX #$05
    TXA
    SEC
    SBC $7A16 ; Current sprite number
    TAX
    STX $7B62
    PHA
    LDA $AF,X
    JSR LoadItemSprite
    PLA
    TAX
    LDA $AF,X
    PHA
    JSR GetWorldSpritePointer

    LDY $7A16
.Add:
    LDA #$40
    CPY #$00
    BEQ .DontAdd
    CLC
    ADC $7B70,X
    STA $7B70,X
    LDA #$00
    ADC $7B72,X
    STA $7B72,X ; Set up this item's pointer
    DEY
    JMP .Add
.DontAdd:
    LDA $7B72,X
    STA $2006
    LDA $7B70,X ; Set to the PPU address
    STA $2006
    LDX #$01
    LDA #$40
    STA $02
    LDY #$00
    JSR LoadGFXBank_BankB
    DEC $7A15
    PLA
    LDX $7B62
    JSR SetGroundedItemTiles

    INC $7A16
    LDA $7A15
    BEQ .SkipLoadingSprites
    JMP .LoadNextItemSprite ; Rerun this code until all sprites are loaded

.SkipLoadingSprites:
    LDA $7B63
    JMP ReturnCode
;;;;;;;;;;;;;;;;;;;;;;;;;
LoadGFXBank_BankB:
    !LoadGFXBank
;;;;;;;;;;;;;;;;;;;;;;;;;
; Loads the proper tiles for a given item
SetGroundedItemTiles:
    PHA
    JSR ConvertAddrToTiles
    PLA
    CMP #$0E
    BEQ .LoadRightside
    CMP #$13
    BEQ .LoadRightside
    CMP #$16
    BCS .LoadFull
    RTS
.LoadRightside:
    INC $7B70,X
    INC $7B70,X
.LoadFull:
    INC $7B72,X
    INC $7B72,X

    LDA $7A13
    CMP #$06 ; Great Palace
    BNE .End
    DEC $7B70,X ; Dec tiles by one because they're loaded on the first page
    DEC $7B72,X
.End:
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;
BaseSpritePointers:
    #word $1560 ; Standard overworld screens
    #word $1880 ; West hyrule towns
    #word $1880 ; East hyrule towns
    #word $1380 ; Palaces
    #word $1380 ; Palaces
    #word $0D80 ; Great Palace


; Gets the base CHR-RAM address for ground item sprites based on the current sidescroll world
GetWorldSpritePointer:
    LDA $707
    ASL
    TAY
    LDA BaseSpritePointers,Y
    STA $7B70,X
    LDA BaseSpritePointers+1,Y
    STA $7B72,X
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Loads a boss item into memory
LoadBossItem:
    JSR GetBossItemID
    PHA
    JSR LoadItemSprite
    LDA $7A13
    CMP #$06 ; Great Palace
    BNE .LoadForPal
    LDA #$0D ; Higher page
    STA $2006
    BNE .LoadGreatPal

.LoadForPal:
    LDA #$13
    STA $2006
.LoadGreatPal:
    LDA #$C0
    STA $2006
    LDX #$01
    LDA #$40
    STA $02
    LDY #$00
    JSR LoadGFXBank_BankB
    LDX #$05
    LDA $0561
    CMP #$2C ; Rebonack rematch 1
    BNE .Skip
    DEX
.Skip:
    LDA $7A13
    CMP #$06
    BNE .PalTile
    LDA #$0D
    BNE .GPalTile
.PalTile:
    LDA #$13
.GPalTile:
    STA $7B72,X
    LDA #$C0
    STA $7B70,X

    PLA
    JSR SetGroundedItemTiles
    LDA #$0A
    JMP ReturnCode
;;;;;;;;;;;;;;
ItemColors:
    #byte $06, $16, $30

; Spwans an item from a boss as it's dying
SpawnBossItem:
    JSR $DE20
    LDA #$01
    STA $7B65 ; Boss flag

    TXA
    PHA
    JSR GetBossItemID
    TAY
    PLA
    TAX
    TYA
    STA $AF,X
; Reload the read palette for items here
    LDA $301
    LDX #$00
    TAY
    LDA #$3F
    STA $302,Y
    LDA #$19
    STA $303,Y
    LDA #$03 ; 3 colors
    STA $304,Y
.Loop:
    LDA ItemColors,X
    STA $305,Y
    INY
    INX
    CPX #$03
    BNE .Loop
    LDA #$FF
    STA $305,Y

    LDA $301
    CLC
    ADC #$05
    STA $301

    LDA $0769
    JMP ReturnCode



;;;;;;;;;;;;;;;;
; Reads the value in the Boss Items table
GetBossItemID:
    LDA $7A13 ; Get the current palace
    CMP #$05 ; Three eye rock
    BEQ .CheckMinibossItems
.GetBarbaItem:
    TAX
    LDA BossItemTable,X
    RTS
.CheckMinibossItems:
    LDA $0561 ; Current room
    CMP #$2C
    BEQ .GetMiniboss1
    CMP #$35
    BEQ .GetMiniboss2
    LDA #$05
    BNE .GetBarbaItem
.GetMiniboss1:
    LDA MiniBossItemTable
    RTS
.GetMiniboss2:
    LDA MiniBossItemTable+1
    RTS
;;;;;;;;;;;;;;;;;;;;;;;
BottleItemTables:
    #word OverworldBottles
    #word $FFFF
    #word $FFFF
    #word PalSet1Bottles
    #word PalSet2Bottles
    #word GPalBottles

; Reads Item slots in enemy data, for grounded magic refills
LoadEnemSlotItem:
    TYA
    LSR
    CMP #$25 ; Out of range for normal enemies; 23-3F are reserved for Item slots
    BCS .LoadBottleSlot
    ASL
    TAY
.LoadInTowns:
    LDA $6D45,Y
    STA $0E
    LDA $6D46,Y
    STA $0F
    LDA #$D8
    STA $00
    LDA #$D6
    STA $01
    LDA $0769
    JMP LoadNewBank
.LoadBottleSlot:
    JSR CheckIfCanExpandItems
    CMP #$00
    BEQ .LoadInTowns
    JSR LoadItemFromBottleTable
    LDA $0769
    JMP ReturnCode
;----------------------
LoadItemFromBottleTable:
    LDA #$01
    STA $A1,X ; Set this as an Item
;--------
    TYA
    PHA
    TXA
    PHA
;---------
    LDA $707 ; Cur world is table index
    ASL
    TAX
    LDA BottleItemTables,X
    STA $00
    LDA BottleItemTables+1,X
    STA $01 ; Set the table pointer
;---------
    TYA
    LSR
    SEC
    SBC #$25 ; Get the bottle item index
    TAY
    PLA
    TAX

    LDA ($00),Y
    STA $AF,X
    LDA $19 ; Check if we're loaded into a room
    BNE .LoadWhileInRoom
    INC $7A15 ; Update the items to load counter
;----------------
.CodeEndd:
    PLA
    TAY
    RTS
.LoadWhileInRoom:
    INC $7A16 ; Increment *this* counter instead
    STX $7B6F
    JMP .CodeEndd


; Item slots in enemy data, but the per-frame update code!
UpdateEnemSlotItem:
    TYA
    LSR
    CMP #$25 ; Out of range for normal enemies; 23-3F are reserved for Item slots
    BCC .UpdateItemNormal
    JSR CheckIfCanExpandItems
    CMP #$00
    BEQ .LoadInTowns

    LDA #$01 ; Force bottle item
.UpdateItemNormal:
    ASL
    TAY
.LoadInTowns:
    LDA $6D8D,Y
    STA $0E
    LDA $6D8E,Y
    STA $0F
    LDA #$D8
    STA $00
    LDA #$D6
    STA $01
    LDA $0769
    JMP LoadNewBank

; Called by enemies, physics/position handling
BottleItemPhys:
    TYA
    LSR
    CMP #$25 ; Out of range for normal enemies; 23-3F are reserved for Item slots
    BCC .RenderNormal
    JSR CheckIfCanExpandItems
    CMP #$00
    BEQ .RenderNormal
    LDA #$01
.RenderNormal:
    ASL
    TAY
.LoadInTowns:
    LDA $6E65,Y
    STA $0E
    LDA $6E66,Y
    STA $0F
    LDA #$D8
    STA $7B69
    LDA #$D6
    STA $7B6A
    LDA $0769
    LDY $91,X
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;;;;;
CheckBottleFlags:
    LDA ($D6),Y
    AND #$3F
    CMP #$25 ; Bottle Items
    BCS .CheckItmFlag
.Test:
    DEY
    LDA ($D6),Y
    AND #$0F
    CMP $01
    BEQ .ExitSet
    LDA #$54
    STA $7B69
    LDA #$D6
    STA $7B6A
    LDA $0769
    JMP LoadWithoutZero
.ExitSet:
    LDA #$58
    STA $7B69
    LDA #$D6
    STA $7B6A
    LDA $0769
    JMP LoadWithoutZero
.CheckItmFlag:
    TYA
    PHA
    LDA $00
    PHA
    LDA $01
    PHA
    DEX
    JSR $C2A6 ; Check the item flag for this area
    INX
    CMP #$00
    BNE .LoadItem
    PLA
    STA $01
    PLA
    STA $00
    PLA
    TAY
    DEX
    DEY
    LDA ($D6),Y
    ORA #$80
    STA ($D6),Y
    INY
    JMP .ExitSet
.LoadItem:
    PLA
    STA $01
    PLA
    STA $00
    PLA
    TAY
    JMP .Test
;;;;;;;;;;;;;;;;;;;;
; Check whether or not we're allowed to use Enemy ID 23+ for items. They need to be disabled in towns, which never have Expansions anyways.
CheckIfCanExpandItems:
    LDA $707 ; Current World val
    CMP #$01
    BEQ .InTown
    CMP #$02
    BEQ .InTown
    LDA #$01
    RTS
.InTown:
    LDA #$00
    RTS
;;;;;;;;;;;;;;;;;;;
; Uses the sage's Pickup flag to determine if we should get their item. Should also apply to the swordsmen
CheckSageFlagsForDialogue:
    JSR CheckSageFlags
    CMP #$00
    BEQ .NotObtained
    LDA #$21
    STA $7B69
    LDA #$B5
    STA $7B6A ; Take the branch that we've already checked this

    LDA #$03
    JMP LoadWithoutZero
.NotObtained:
    LDA #$26
    STA $7B69
    LDA #$B5
    STA $7B6A

    LDA #$03
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;
; Sage flag check after the dialogue, determines if it gives you the item and plays the effect
CheckSageEffect:
    JSR CheckSageFlags
    CMP #$00
    BNE .SkipEffect
    LDY $56B ; Current town
    LDA RequiredMagicContainers,Y ; Check how many containers are required for this spell
    CLC
    ADC #$04 ; Add the 4 starting blocks so we only count how many containers *need to have been found*
    STA $7B69
    LDA $783 ; Load the actual magic value
    CMP $7B69 ; Compare with required
    BCS .DoEffect ; If CurMagic >= RequiredMagic, grant the item
.SkipEffect:
    LDA #$90
    STA $7B69
    LDA #$B6
    STA $7B6A
    LDA #$03
    JMP LoadWithoutZero
.DoEffect:
    LDA #$4A
    STA $7B69
    LDA #$B6
    STA $7B6A
    LDA #$03
    JMP LoadWithoutZero



;;;;;;;;;;;;
;Checks the proper flag for the sage/swordsmen checks. Returns 0 if not set or 1 if set
CheckSageFlags:
    TYA
    PHA
    LDX #$01
    LDA $00
    STA $7A69
    LDA $01
    STA $7A6A
    JSR $C2A6 ; Flag check routine
    PHA
    LDA $7A6A
    STA $01
    LDA $7A69
    STA $00
    PLA
    CMP #$00
    BNE .NotObtained
    ; Run this if it's already been checked
    PLA
    TAY
    LDA #$01
    RTS
.NotObtained:
    PLA
    TAY
    LDA #$00
    RTS
;;;;;;;;;;;;;;;;;;;;;;
; Grants wizard/sage items
GetSageItem:
    LDA #$09
    STA $0524 ; Close the menu we're currently in
    JSR ClearFairy


    LDY #$05
    LDA #$00
    STA $05C3,Y
    STA $489
    STA $048A
    STA $048B
    LDX #$01
    JSR $C295 ; Set the flag for this
    LDY $056B ; Spell ID
    LDA SpellLocations,Y
    STA $7A18

    LDA #$9F
    STA $7B69
    LDA #$B7
    STA $7B6A
    LDA #$03
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;;;;
; Copy of the item loader for local specials
CheckSpecialItem:
    SEC
    SBC #$01 ; Item IDs in Ap are 1-indexed so we need to subtract to get the true ID

    JSR LoadItemSprite
    LDA #$00
    STA $0743 ; Zero out elevator momentum so it doesn't keep going to the abyss

    LDA $00
    CLC
    ADC $7A11
    STA $00
    LDA #$00
    ADC $01
    STA $01

    LDA $301
    CMP #$18
    BCS .Return ; Don't draw if we're busy this frame

    LDA $725 ; This is some sort of render or dma flag? C0CA loads this, and if nonzero, doesn't use the VRAM buffer for this frame
    BNE .Return

    JSR SetupVramAddressForItem
    JSR WriteItemToVRAM
    CMP #$00 ; Check if we actually finished writing the item or not
    BEQ .Return
    LDA #$70
    STA $049C ; Set the Item Display timer

    LDA $7A18
    SEC
    SBC #$01 ; Set to actual in-game ID
    STA $049D ; Set the item ID for the display
    JSR GetItemArbitrary
    LDA #$10
    STA $EB ; Play the item get jingle
    LDA $0707
    TAX
    LDA ServerTiles,X
    STA $7A12 ; Set the Server Item vram address to the Display loader
    LDA $7A18
    SEC
    SBC #$01

    CMP #$0E ; Magic container
    BEQ .LoadRight
    CMP #$13 ; Water of life
    BEQ .LoadRight
    BNE .LoadLeft
.LoadRight: ; These items need to render the right half instead of the left
    INC $7A12
    INC $7A12
.LoadLeft:
    LDA #$00
    STA $7A18
.Return:
    LDA #$00
    JMP ReturnCode
;;;;;;;;;;;;;;;;;;
; Gets an item from the Quest table and sets the page flag
GetItemFromQuest:
    LDA $00
    PHA
    LDA $01
    PHA

    STY $7B69
    LDX #$01
    JSR $C2A6 ; Check this flag    
    CMP #$00
    BEQ .Skip
    LDY $7B69
    LDA QuestLocations,Y
    STA $7A18 ; Special trigger
    JSR ClearFairy
    LDX #$01
    JSR $C295
.Skip:
    LDY $7B69
    PLA
    STA $01
    PLA
    STA $00

    LDA #$C7
    STA $7B69
    LDA #$B5
    STA $7B6A
    LDA #$03
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;
; Turns the player back to normal
ClearFairy:
    LDA $13
    AND #$F7 ; Disable the player's Fairy form
    STA $13
    LDA $76F
    AND #$F7
    STA $76F ; Unset the Fairy magic flag
    RTS
;;;;;;;;;;;;;;;;;;;;;;
; Loads AP data for the current file into Current File memory
LoadAPFile:
    TYA
    PHA

    LDA #$00
    LDX $0772 ; Get the file number
.CheckFileNex:
    CPX #$00
    BEQ .GotFileNum
    CLC
    ADC #$30
    DEX
    JMP .CheckFileNex
.GotFileNum:
    LDY #$00
    TAX
.Loop:
    LDA $7A50,X ; File reserve
    STA $7A10,Y ; Main file data
    INY
    INX
    CPY #$30 ; 30 bytes per file
    BNE .Loop
    PLA
    TAY
    LDA #$BC
    STA $00
    LDA #$B2
    STA $01
    LDA #$05
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;
; initializes ap file data
APFileInit_BankB:
    TXA
    PHA
    TYA
    PHA
    LDA #$00
.Offsloop:
    CPX #$00
    BEQ .HaveFileOffset
    DEX
    CLC
    ADC #$30
    JMP .Offsloop
.HaveFileOffset:
    TAX
    LDY #$00
    LDA #$00
.FileInitLoop:
    STA $7A50,X ; Initialize the Reserve files to all zeroes
    INX
    INY
    CPY #$30
    BNE .FileInitLoop

    PLA
    TAY
    PLA
    TAX
    LDA #$05
    JMP ReturnCode
;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Sets a variable that the current room is dark if needed
SetupDarkRoomFlag:
    LDA $02
    PHA
    LDA $0785 ; Check if we have the candle
    BNE .HasCandle
    PLA ; Get rid of this

    LDA #$02
    STA $7B6C ; Flag that this is a dark room
    LDA #$40
    STA $00
    ASL
    BNE .End
.HasCandle:
    PLA
.End:
    TAX
    LDA #$D0
    STA $7B6A
    LDA #$7E
    STA $7B69
    LDA $0769
    JMP LoadWithoutZero
;;;;;;;;;;;;;;;;;;;;;;;;;
; Handles sprite loading in the middle of the screen. Used for bottle items which didn't load during room init
ReloadSpritesSometimes:
    LDA $7B6F
    BMI .End ; If 0xFF, just skip this block outright
    CMP #$10
    BCS .RenderNewSprite

    AND #$7F
    CMP $10 ; Check if this is relevant to the current sprite slot
    BNE .End
    LDA $7B6F
    JSR GetWorldSpritePointer
    LDY $7A16
.Add:
    LDA #$40
    CPY #$00
    BEQ .DontAdd
    CLC
    ADC $7B70,X
    STA $7B70,X
    LDA #$00
    ADC $7B72,X
    STA $7B72,X ; Set up this item's pointer
    DEY
    JMP .Add
.DontAdd:
    LDA #$10
    STA $7B6F
.End:
    RTS
;--------------------
.RenderNewSprite:
    CMP #$50
    BNE .Continue
    LDX $10
    LDA $AF,X
    JSR SetGroundedItemTiles
    LDA #$FF
    STA $7B6F ; Reset this variable as needed
.SkipThisFrame:
    RTS
.Continue:
    LDA $725 ; The 301 buffer isn't being used
    BNE .SkipThisFrame
    LDA $7A10
    BNE .SkipThisFrame

    LDX $10
    LDA $AF,X
    JSR LoadItemSprite
    LDA $00
    SEC
    SBC #$10
    STA $00
    LDA $01
    SBC #$00
    STA $01
    LDA $00

    CLC
    ADC $7B6F
    STA $00
    LDA #$00
    ADC $01
    STA $01
;------------------
    LDY $301

    LDX $10
    LDA $7B70,X
    STA $303,Y
    LDA $7B72,X
    STA $302,Y

    LDA $303,Y
    SEC
    SBC #$10
    CLC
    ADC $7B6F
    STA $303,Y
    LDA #$00
    ADC $302
    STA $302


    LDA #$10
    STA $304,Y
    LDY #$00
    LDX $301
.Loop:
    LDA ($0000),Y
    STA $305,X
    INY
    INX
    CPY #$10
    BNE .Loop
    LDA #$FF
    STA $305,X
    LDA $7B6F
    CLC
    ADC #$10 ; Bump by 10 each frame this loaded
    STA $7B6F
    LDA $301
    CLC
    ADC #$13
    STA $301
    RTS
;--------------
.EndRender:
    RTS
;;;;;;;;;;;;;;;
; Converts the 7B70 item for slot X from it's CHR address to the tile ids to display it
ConvertAddrToTiles:
    LDA $7B70,X
    AND #$F0
    LSR
    LSR
    LSR
    LSR
    STA $7B60

    LDA $7B72,X
    AND #$0F
    ASL
    ASL
    ASL
    ASL
    CLC
    ADC $7B60
    CLC
    ADC #$01
    STA $7B70,X
    STA $7B72,X
    RTS
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Enemy-slot Item lookup in palaces.
; Will also need a call for this in Great Palace, modify the object init pointer for object 01 (item)

LoadStandingPalaceItems:
    LDX $10
    LDA $3C,X
    TAX
    JSR $C2A6
    BEQ .CheckCompleted

    JSR GetScreenIDItem
    CLC
    ADC #$25
    ASL
    TAY
    LDX $10
    JSR LoadItemFromBottleTable
    LDA $0769
    JMP ReturnCode
.CheckCompleted:
    LDX $10
    LDA #$00
    STA $B6,X ; Zero out this item if it's already been collected
    LDA $0769
    JMP ReturnCode
;-----------------------
; Calculates World/Screen/Page into a flag ID and looks up the Bottle Item index from it
PalaceFlagTable:
; Palace 1/2/5
    #word $0418 ; Parapa Elevator fairy
    #word $040D ; Parapa Statue Bottle
    #word $043F ; Midoro Entrance
    #word $0439 ; Midoro Stairway
    #word $0478 ; Midoro block stairs
    #word $04AD ; Ocen palace stairway
    #word $04BD ; Ocean palace elevator
    #word $04CD ; Ocean Palace near visible item
    #word $04ED ; Ocean Palace 4th Line
    #word $04EA ; Ocean Palace alcove in block
    #word $0454 ; Midoro item room statue
    #word $04F0 ; Ocean Palace item room statue
    #word $0000
    #word $0000
    #word $0000
    #word $0000 ; Palaces 1
;------------------
; Palace 3/4/6
    #word $0507 ; Island Palace entrance
    #word $053B ; Maze Palace entrance
    #word $0518 ; Island Palace BlockMountain
    #word $0522 ; Island Palace Elevator/Statues Left Statue
    #word $055D ; Maze Palace West Flame Block
    #word $0561 ; Maze Palace Upper flame block
    #word $0584 ; Maze Palace Basement Blocks
    #word $0597 ; Three-Eye Entrance
    #word $05A6 ; Three-Eye Pits Statue
    #word $05A9 ; Three-Eye Statue After Pit
    #word $05EB ; Three-Eye Basement Blocks
    #word $05FC ; Three-Eye Basement Bridge
    #word $0000
    #word $0000
    #word $0000
    #word $0000 ; Palaces 2
;-----------------
; Great Palace
    #word $0666 ; West wing fairy
    #word $06AC ; Fairy trapped in blocks over lava
    #word $06C8 ; Double Bubble Fairy
    #word $062E ; Statues Hallway
    #word $0645 ; East Wing Elevator Secret
    #word $0642 ; West Wing elevator secret
    #word $0658 ; Unicorn Hallway statue
    #word $068E ; Lower Elevator secret
    #word $0682 ; Lower elevator left secret
    #word $0688 ; West Block Pile
    #word $06B7 ; Double Crumble Corner
    #word $06D6 ; Final Column right
    #word $06D7 ; Final Column left
    #word $0000
    #word $0000
    #word $0000
;-------------------------
GetScreenIDItem:
    LDA #$00
    STA $00
    STA $01
    LDA $707 ; check the World ID
    SEC
    SBC #$03 ; 1/2/5: 0| 3/4/6: 1| G: 2
    ASL
    ASL
    ASL
    ASL ; Shift by 0x20 to get the offset
    ASL
    CLC
    ADC #$80
    STA $00
    LDA $561
    LSR ; Room ID / 2
    BCS .OddRoomFlag

    LDX #$07
    BNE .EvenRoomFlag
.OddRoomFlag:
    LDX #$03
.EvenRoomFlag:
    CLC
    ADC $00
    STA $00
    LDA #$00
    ADC $01
    STA $01 ; (Room / 2) + Area Offset
;----------------- Multiply by 8
    ASL $00
    ROL $01
    ASL $00
    ROL $01
    ASL $00
    ROL $01
;----------------------------
    TXA
    LDX $10
    SEC
    SBC $3C,X ; Subtract page number from bit ID
    CLC
    ADC $00
    STA $00
    LDA #$00
    ADC $01
    STA $01
;------------------------------
    LDX #$00
    LDY #$00
    LDA $707
    SEC
    SBC #$03
    ASL
    ASL
    ASL
    ASL
    ASL
    TAX
.Loop:
    LDA PalaceFlagTable+1,X
    CMP $01
    BNE .CheckNext
    LDA PalaceFlagTable,X
    CMP $00
    BNE .CheckNext
    TYA ; Return the index number
.Done:
    RTS
.CheckNext:
    INX
    INX
    INY
    CPY #$10
    BEQ .Done
    JMP .Loop
;;;;;;;;;;;;;;;;;;;;;;;;
; Checks if we've met the Crystal requirement to enter Great Palace
CheckCrystalsForPalace:
    LDA $4D
    CMP #$C0
    BCC .LockDoor

    LDA $0794
    CMP OptionFlag_GreatPalaceCrystals
    BEQ .OpenDoor
    BCC .OpenDoor
; If the player is in range of the door, but does NOT meet the crystal count
    LDA $7B65
    BNE .SkipDialogue ; The InBossRoom var is used as a flag to say we've already shown this textbox. Don't show it again until we leave the room
    LDA $0794
    SEC
    SBC OptionFlag_GreatPalaceCrystals ; The crystals we need to clear this should be CurCrystals - CrystalsRequired
    CLC
    ADC #$07
    STA $7A14 ; Set the text ID for the crystal requirement message
    LDA #$02 ; Enable the textbox
    STA $074C
    STA $DE
    STA $7B65 ; Set the Boss Flag so this doesn't run again
.SkipDialogue:
    JMP .LockDoor
.OpenDoor:
    INC $DE
    LDA #$4B
    STA $00
    LDA #$A2
    STA $01
    LDA $0769
    JMP LoadNewBank
.LockDoor:
    LDA #$5F
    STA $00
    LDA #$A2
    STA $01
    LDA $0769
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Checks if we've met the Crystal requirement to fight Dark Link
CheckCrystalsForLink:
    LDA $0794
    CMP OptionFlag_DarkLinkCrystals
    BEQ .StartFight
    BCC .StartFight
    LDA $7B65
    BNE .SkipDialogue
    LDA $0794
    SEC
    SBC OptionFlag_DarkLinkCrystals
    CLC
    ADC #$07
    STA $7A14
    LDA #$02
    STA $074C
    STA $DE
    STA $7B65
.SkipDialogue:
    LDA #$0C
    STA $00
    LDA #$98
    STA $01
    LDA $0769
    JMP LoadNewBank

.StartFight:
    INC $0728
    LDA #$EB
    STA $00
    LDA #$97
    STA $01
    LDA $0769
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;
; Hidden Bottle handler for Palace set 2 (3/4/6)
GetHiddenBottleItem_set2:
    LDA #$91
    STA $AF,X
    LDA #$00
    STA $C2,X ; Do normal stuff
;-----------------
    JSR GetHiddenBottleItem
    CMP #$01
    BNE .Skip
    LDA #$01 ; If A is 1, force the RNG for this frame to always spawn an Item instead of a knuckle
    STA $051B,X
.Skip:
    LDY #$01
    LDA #$78
    STA $00
    LDA #$AF
    STA $01
    LDA $0769
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;
; Bottle Handler for Palace set 1 (1/2/5)
GetHiddenBottleItem_set1:
    TYA
    PHA
    LDA #$91
    STA $AF,X
    LDA #$01
    STA $A1,X
    STA $C2,X
    JSR GetHiddenBottleItem
    PLA
    TAY
    LDX $10
    LDA #$55
    STA $00
    LDA #$B8
    STA $01
    LDA $0769
    JMP LoadNewBank
;;;;;;;;;;;;;;;;;;;;;
; Hidden Bottle handler for Great Palace
; This is the same as the Set 2 handler, just from bank 5
GetHiddenBottleItem_great:
    LDA #$91
    STA $AF,X
;-----------------
    JSR GetHiddenBottleItem
    CMP #$01
    BNE .Skip
    LDA #$01 ; If A is 1, force the RNG for this frame to always spawn an Item instead of a knuckle
    STA $051B,X
.Skip:
    LDA #$32
    STA $00
    LDA #$A5
    STA $01
    LDA $0769
    JMP LoadNewBank


GetHiddenBottleItem:
    LDA OptionFlag_HiddenBottleItems
    BEQ .Exit ; If the Option is zero, ignore bottle handling outright
    LDX $10
    LDA $3C,X
    TAX
    JSR $C2A6 ; Check flag   
    LDX $10
    CMP #$00
    BEQ .Exit ; If the Flag for this screen has already been set, ignore item handling and go back to normal
    JSR GetScreenIDItem
    CLC
    ADC #$25
    ASL
    TAY
    LDX $10
    JSR LoadItemFromBottleTable
    LDA #$01
    RTS
.Exit:
    LDA #$00
    RTS