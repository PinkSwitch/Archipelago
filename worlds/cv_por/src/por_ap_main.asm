.nds
.relativeinclude on
.erroronwarning on

@Overlay119Start equ 0x02308EC0
@FreeSpace equ @Overlay119Start + 0x60
@APItemNames equ @FreeSpace + 0x10000

@ServerItemType equ 0x02308ED0 ; 2 bytes
@TotalItemsReceived equ 0x02308ED2 ; 2 bytes
@BossKeys equ 0x02308ED4 ; 2 bytes

@OptionFlag_BraunerRequired equ 0x1
@OptionFlag_NestRequired equ 0x2

@CustomItemCount equ 0x70

;;;;;;;;;;;;;;;;;
.open "ftc/arm9.bin", 02000000h
    .org 0x020523B0
        bl @GetRemoteItem

    .org 0x02041DB4
        bl @SaveAPData

    .org 0x0203A30C
        nop ; Infinite-use Magical Tickets

    .org 0x0203A24C
        ands r0, r0, 0x80000007 ; Allow tickets before having saved the game

    .org 0x0203A26C
        b 0203A27Ch ; Allow ticket use before visiting the shop

    .org 0x0204FEC4
        bl @AddCyanPaletteToItemNames

    .org 0x0204FE94
        bl @UseOverrideColor

    .org 0x02042388
        bl @LoadAPData ; The game loads file X when copying data. Load in the relevant AP data so it gets copied as well.

    .org 0x020423A4
        bl @SaveAPData ; The game saves file Y when copying data. Save the AP data we JUST copied out of the old file into the new one.

    .org 0x02079294
        bl @CheckPresenceOfLocket

    .org 0x0203B65C
        b @DontEquipOnGlitchMenu

    ;.org 0x02079874
     ;   bl @PostBraunerCheck

    .org 0x02076B84
        b @CheckBraunerRequirements

    .org 0x0206EAA0
        bl @ShowBreakableWalls

    .org 0x02040554
        b @BetterQuestHandler

    .org 0x02040AE0
        b @GetQuestRewardText

    .org 0x02040C94
        bl @GetQuestRewardDesc

    .org 0x020523B4
        bl @OneScreen_OpenMap

    .org 0x02052614
        ;nop ; Remove debugging code for room selector

    .org 0x020528D8
        b 0x02052AF0 ; Prevent the Debug map from warping to touched rooms

    .org 0x0205283C
        b @OneScreen_CloseMap ; Make closing the debug map just close. skip corrupting code

    .org 0x02052834
        ands r0, r0, 0x06 ; Allow closing the map with B or Select

    .org 0x0202DF90
        bl @DontRenderWarpMarks

    .org 0x0202E0A8
        bl @OneScreen_UsePlayerPositionX

    .org 0x0202E0DC
        bl @OneScreen_UsePlayerPositionY

    .org 0x02053DD0
        b @OneScreen_DontChangeTop

    .org 0x0207927C
        bl @LockPortraitForScene

    .org 0x02078FF0
        bl @CheckPortraitRequired_Street

    .org 0x02078FB8
        bl @CheckPortraitRequired_Paradise

    .org 0x02079850
        bl @FilterPortraitHighFlag

    .org 0x0207B628
        bl @InitPortraitAndGetVanillaPicture 

    .org 0x02078FA8
        b @CheckPortraitLock2

    .org 0x02078FDC
        b @CheckPortraitLock1

    .org 0x02079874
        bl @GetPortraitPosition

    .org 0x0203F924
        b @CheckQuestCompletion

    .org 0x0204077C
        b @UpdateQuestMenuOnAccept

    .org 0x0203F66C
        b @UnlockAllQuests

    .org 0x02040C58
        bl @QuestMenu_SwapText

    .org 0x020357BC
        bl @QuestGuide_SwapText

    .org 0x02008280
        bl @RenderAPItemName

    .org 0x0203F344
        b @SwapQuestToAPText

    .org 0x02034F58
        bl @ReloadQuestStates

    .org 0x0203F8BC
        b @Quests_CheckNestUnlock
        

    ; Switch the Stat quests to 50 instead of 100
    .org 0x020410D0
        cmp r0, 50 ; Mental training 3, Jonathan

    .org 0x020410E0
        cmp r0, 50 ; Mental training 3, Char

    .org 0x0204108C
        cmp r0, 50 ; Mental training 4

    .org 0x0204109C
        cmp r0, 50 ; Mental training 4

    .org 0x02041184
        cmp r0, 50 ; Str training 4

    .org 0x02041194
        cmp r0, 50 ; Str training 4

    .org 0x02041570 ; Supersonic punch
        bl 0x021E418C

    .org 0x02041248; Strength 2
        bl 0x021E418C

    .org 0x02041110; Mental 2
        bl 0x021E418C

    ;;;;;;Poison v poison;;;;
    .org 0x02041524
        bl 0x021E418C

    .org 0x02041534
        bl 0x021E418C

    .org 0x02041544
        bl 0x021E418C
    ;;;;;;;;;;;;;;;;;;;
    .org 0x0204126C
        bl 0x021E418C ; Strength 1

    .org 0x02041208
        bl 0x021E418C ; strength 3

    .org 0x02041594
        mov r1, 0x1F4 ; Set A-rank hunter to 500 kills

    .org 0x020414CC
        mov r1, 0x3E8 ; Set S-rank hunter to 1000 kills

    .org 0x02041288
        mov r4, 0x27 ; Fix bug where extra subs would be checked for great sage

    .org 0x0205BDA0
        bl @ResetElevatorMemory

    .org 0x02041290
        bl @CheckExcludedOwl

    .org 0x020E3B5E ; Cross mastery
        .dh 0x03E8

    .org 0x020E3B64 ; Water mastery
        .dh 0x03E8

    .org 0x020E3B6A ; Bible mastery
        .dh 0x03E8


    ; Load new custom overlay
    .org 0x02007830
        mov r0, 0h
    .org 0x02007838
        mov r0, 19h
    .org 0x02007840
        mov r0, 5h
    .org 0x02007848
        mov r0, 6h
    .org 0x02007850
        mov r0, 7h
    .org 0x02007858
        mov r0, 8h

    .org 0x02007860
    b 0200786Ch ; Then we jump to the now free space.

    ; Add our code into the free space.
    .org 0x0200786C
        mov r0, 77h ; Load our new overlay, overlay 119.
        bl 02007970h
        bl 020078D4h ; Replaces the line of code at 02007860 that we overwrote to jump here.
        b 02007864h ; Jump back.    

    .org 0x020E537C
        .dw  @PostBehemothRoom

    ;CHANGE AS NEEDED!!!! ITEM COUNT!!!
    .org 0x0203AE20
        mov r0, @CustomItemCount ; Max number of Consumables to check for the Inventory

    .org 0x0203E6C0
        b @CheckCustomInventory

    .org 0x02008D80
        b @LoadExpandedTextPointers_Menu

    .org 0x0204FE88
        bl @GetExtendedGlobalItemName

    .org 0x0203ABAC
        bl @ItemCount_CustomItems

    .org 0x02040B04
        b 0x02040B5C ; Always use Item ID for quest reward texts

    .org 0x02071920
        b @LockBossDoors

    .org 0x02071738
        bl @StoreLockedDoorFlag

    .org 0x0203A234
        b @AddReturnGem

    .org 0x0203F2AC
        nop ; Prevent the game from ignoring Martial Art quest if you have the relic on.

    .org 0x0203F2E4
        nop ; Prevent the game from ignoring Spinning Art quest if you have the relic on.

    .org 0x0203A30C
        nop ; Prevent the game from deleting Magical Tickets on touch

    .org 0x020415BC ; Revised routine for Master Holy Power quest
        bl 0x02214C38 ; Check if Cross is mastered
        cmp r0, 0
        beq 0x02041608
        mov r0, 0x0D
        bl 0x02214C38 ; Check if Water is mastered
        cmp r0, 0
        beq 0x02041608
        mov r0, 0x0E
        bl 0x02214C38 ; Check if Bible is mastered
        cmp r0, 0
        beq 0x02041608
        mov r0, 1
        b 0x0204160C

    .org 0x020414F4
        bl 0x02214C38 ; Check if Javelin is mastered
        cmp r0, 0
        b 0x0204150C
;;;;;;;;;;;;;;;;;;;;;;;
 ; Log checks for the Cards quest
    .org 0x02041398 
        bl 0x021E418C

    .org 0x020413A8
        bl 0x021E418C

    .org 0x020413B8
        bl 0x021E418C

    .org 0x020413C8 
        bl 0x021E418C

    .org 0x020413D8
        bl 0x021E418C

;;;;;;;;;;;;;;;;;;;;;;;;;
    ; Quest rewards, refitted for new format...
    .org 0x020DFD40 ; Preparation
        .dh 0x0862

    .org 0x020DFD50 ; Meat
        .dh 0x0345

    .org 0x020DFD60 ; Bible
        .dh 0x080E

    .org 0x020DFD70 ; Whip 2
        .dh 0x086A

    .org 0x020DFD80 ; Spinning Art
        .dh 0x0866

    .org 0x020DFD90 ; rocket slash
        .dh 0x0826

    .org 0x020DFDA0 ; thief ring
        .dh 0x070B

    .org 0x020DFDb0 ; blessed ring
        .dh 0x0711

    .org 0x020DFDc0 ; holy water
        .dh 0x080D

    .org 0x020DFDD0 ; martial art
        .dh 0x0867

    .org 0x020DFDE0 ; holy appearance
        .dh 0x082F

    .org 0x020DFDF0 ; luck boost
        .dh 0x0836

    .org 0x020DFE00 ; mental 1
        .dh 0x0209

    .org 0x020DFE10 ; mental 2
        .dh 0x0209

    .org 0x020DFE20 ; spear of legend
        .dh 0x0337

    .org 0x020DFE30 ; mental 3
        .dh 0x0209

    .org 0x020DFE40 ; nest of evil (UNUSED, REMOVE LATER?)
        .dh 0x024F

    .org 0x020DFE4C ; Nest of evil's AP pointer
        .dw 0x0222B7E0 ; Spoof this so the description just doesn't change

    .org 0x020DFE50 ; ghoul king
        .dh 0x0710

    .org 0x020DFE60 ; abandon greed
        .dh 0x0709

    .org 0x020DFE70 ; a rank huntor
        .dh 0x032B

    .org 0x020DFE80 ; mental 4
        .dh 0x00209

    .org 0x020DFE90 ; s rank huntor
        .dh 0x0309

    .org 0x020DFEA0 ; gambler
        .dh 0x0502

    .org 0x020DFEB0 ; time sotp
        .dh 0x082E

    .org 0x020DFEC0 ; poison
        .dh 0x0321

    .org 0x020DFED0 ; str 1
        .dh 0x0208

    .org 0x020DFEE0 ; str 2
        .dh 0x0208

    .org 0x020DFEF0 ; stage
        .dh 0x025A

    .org 0x020DFF00 ; str 3
        .dh 0x0208

    .org 0x020DFF10 ; cross
        .dh 0x080C

    .org 0x020DFF20 ; str 4
        .dh 0x0208

    .org 0x020DFF30 ; page
        .dh 0x0314

    .org 0x020DFF40 ; tasks
        .dh 0x070A

    .org 0x020DFF50 ; holy power
        .dh 0x0858

    .org 0x020DFF60 ; almighty
        .dh 0x0325

    .org 0x020DFF70 ; sage
        .dh 0x071F

    .org 0x020DFF80 ; gergoth
        .dh 0x084A

    ; Fix the map explore/suspend bug
    .org 0x0202E5F8
        b @FixMapExploration
.close
;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_0", 021CDF60h
    ; If we own 9 of an item, pretend we have 8
    ; this allows the item to still be properly picked up even at cap
    .org 0x021E4400 ; In GiveItem
        movge r2, 8
        nop
        nop

    .org 0x021E5A30
        nop ; Prevent the game from not letting you pick up 9 of a skill. This is autocapped anyways...

    .org 0x021E4418
        bl @SpecialItemHandler

    .org 0x021FCA80
        bl @InitializeNewGameData

    .org 0x021E5414
        bl @LoadAPItemColor

    .org 0x02207D88
        bl @CheckStrongerGloveSpeed

    .org 0x021F4EBC
        bl @DismissWithoutCall

;;;;;;;;;;;;;;;;
    .org 0x0221BBBC  ; Repoint the Konami Man and Twin Bee's item names
        .dw 0x0222253C ; This so that they can both use the name 'AP Item'
        .dw 0x0222253C
;;;;;;;;;;;;;;;;;;;;;
    .org 0x0221D450
        .dw @QuestInstructions ; Shows that you can press X to accept a quest
;;;;;;;;;;;;;;;;;;;;
    .org 0x0221BFE0
        .dw 0x02223064 ; Switch the HP max up description to "Max HP increased"

    .org 0x0221BFE4
        .dw 0x0222307C ; Switch the MP Max up description to "Max MP increased"

    .org 0x0221D59C
        .dw 0x02222FD0

    .org 0x021E37F0
        b @LoadBespokeRelicGraphics

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    .org 0x021E46DC
        b @GetCustomItemDataPointers

    .org 0x021E42A0
        b @ExpandItemNameIds

    .org 0x021E41D4
        b @ExpandItemDescriptionIDs

    .org 0x021E4780
        b @ExpandItemGlobalIDs

    .org 0x021E429C
        b @GetMoneyName

    .org 0x021E40D4
        b @LogNormalItem
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
    .org 0x02214C5C
        b @AutoMasterSkill


;overlay 9 0
.close

.open "ftc/overlay9_1", 0x0221F680
    .org 0x0222253E
        .db 0x21, 0x30, 0x00, 0x49, 0x54, 0x45, 0x4D, 0xEA ; AP Item - editor repoints text so im doing it here manually

        ; Nest of Evil quest description
    .org 0x0222B7E2
        ; To access the underground passage, you must clear X portraits.
        .db 0x34, 0x4F, 0x00, 0x41, 0x43, 0x43, 0x45, 0x53, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x55, 0x4E, 0x44, 0x45, 0x52, 0x47, 0x52, 0x4F, 0x55, 0x4E, 0x44, 0x00, 0x50, 0x41
        .db 0x53, 0x53, 0x41, 0x47, 0x45, 0x0C, 0xE6, 0x59, 0x4F, 0x55, 0x00, 0x4D, 0x55, 0x53
        .db 0x54, 0x00, 0x43, 0x4C, 0x45, 0x41, 0x52, 0x00, 0x38, 0x00, 0x50, 0x4F, 0x52, 0x54
        .db 0x52, 0x41, 0x49, 0x54, 0x53, 0x0E, 0xEA

    .org 0x02227A28
        .db 0x15, 0x10, 0xFF ; Mental training 3, 50 int

    .org 0x0222AFC8
        .db 0xFF ; A rank hunter, 500

    .org 0x02227A98
        .db 0x15, 0x10, 0xFF ; Mental training 4, 50 mnd

    .org 0x0222433C
        .db 0xFF, 0x11 ; S rank hunter, 1000

    .org 0x0222B7D9
        .db 0x15, 0x10, 0xFF ; str training 4, 50 con


.close
;;;;;;;;;;;;;;;;;;;;;;

.open "ftc/overlay9_2", 0x0221F680
    .org 0x0222B076
        ; The Management says we shouldn't enter this portrait
        ; without Stella's locket...
        .db 0x34, 0x48, 0x45, 0x00, 0x2D, 0x41, 0x4E, 0x41, 0x47, 0x45, 0x4D, 0x45, 0x4E, 0x54, 0x00, 0x53
        .db 0x41, 0x59, 0x53, 0x00, 0x57, 0x45, 0x00, 0x53, 0x48, 0x4F, 0x55, 0x4C, 0x44, 0x4E, 0x07, 0x54
        .db 0x00, 0x45, 0x4E, 0x54, 0x45, 0x52, 0xE6, 0x54, 0x48, 0x49, 0x53, 0x00, 0x50, 0x4F, 0x52, 0x54
        .db 0x52, 0x41, 0x49, 0x54, 0x00, 0x57, 0x49, 0x54, 0x48, 0x4F, 0x55, 0x54, 0x00, 0x33, 0x54, 0x45
        .db 0x4C, 0x4C, 0x41, 0x07, 0x53, 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x54, 0x0E, 0x0E, 0x0E, 0xE5
        .db 0xE4

        ;...?
        ;...Who the hell is "The Management?!"
        .db 0xE7, 0x00, 0xE3, 0x09, 0x0E, 0x0E, 0x0E, 0x1F, 0xE5, 0xE9, 0xE3, 0x02, 0x0E, 0x0E, 0x0E, 0x37
        .db 0x48, 0x4F, 0x00, 0x54, 0x48, 0x45, 0x00, 0x48, 0x45, 0x4C, 0x4C, 0x00, 0x49, 0x53, 0x00, 0x02
        .db 0x34, 0x48, 0x45, 0x00, 0x2D, 0x41, 0x4E, 0x41, 0x47, 0x45, 0x4D, 0x45, 0x4E, 0x54, 0x02, 0x1F
        .db 0x01, 0xE5, 0xE4

        ; Me.
        ; I'm The Management.
        .db 0xE7, 0x01, 0xE3, 0x0B, 0x2D, 0x45, 0x0E, 0xE6, 0x29, 0x07, 0x4D, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x4D, 0x41, 0x4E, 0x41, 0x47, 0x45, 0x4D, 0x45, 0x4E, 0x54, 0x0E, 0xE5, 0xE4

        ; Well, I guess I can't really
        ; argue with that...
        .db 0xE7, 0x00, 0xE3, 0x05, 0x37, 0x45, 0x4C, 0x4C, 0x0C, 0x00, 0x29, 0x00, 0x47, 0x55, 0x45, 0x53
        .db 0x53, 0x00, 0x29, 0x00, 0x43, 0x41, 0x4E, 0x07, 0x54, 0x00, 0x52, 0x45, 0x41, 0x4C, 0x4C, 0x59
        .db 0xE6, 0x41, 0x52, 0x47, 0x55, 0x45, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x41, 0x54
        .db 0x0E, 0x0E, 0x0E, 0xE6, 0xE5, 0xE4, 0xEA

        ;Brauner goal scene
    .org 0x02222F3E
        ; Explode.
        .db 0xE7, 0x07, 0xE3, 0x2D, 0x25, 0x58, 0x50, 0x4C, 0x4F, 0x44, 0x45, 0x0E, 0xE6, 0xE5
        .db 0xE4, 0xE2, 0x01

        ; Why did you castle explode?
        .db 0xE7, 0x08, 0xE3, 0x30, 0x37, 0x48, 0x59, 0x00, 0x44, 0x49, 0x44, 0x00, 0x59, 0x4F
        .db 0x55, 0x00, 0x43, 0x41, 0x53, 0x54, 0x4C, 0x45, 0x00, 0x45, 0x58, 0x50, 0x4C, 0x4F
        .db 0x44, 0x45, 0x1F, 0xE6, 0xE5, 0xE4

        ; Teleport to the woods.
        .db 0xE7, 0x00, 0xE3, 0x08, 0x34, 0x45, 0x4C, 0x45, 0x50, 0x4F, 0x52, 0x54, 0x00, 0x54
        .db 0x4F, 0x00, 0x54, 0x48, 0x45, 0x00, 0x57, 0x4F, 0x4F, 0x44, 0x53, 0x0E, 0xE6, 0xE5
        .db 0xE4

        .db 0xE7, 0x01, 0xE3, 0x0B, 0x29, 0x54, 0x07, 0x53, 0x00, 0x57, 0x4F, 0x4F, 0x44, 0x53
        .db 0x00, 0x54, 0x49, 0x4D, 0x45, 0x00, 0x46, 0x4F, 0x52, 0x00, 0x59, 0x4F, 0x55, 0x0E
        .db 0xE6, 0xE5, 0xE4, 0xEA

    .org 0x02222FD0
        .db 0x01, 0x00, 0xE7, 0x00, 0xE3, 0x02, 0x24, 0x41, 0x4D, 0x4E, 0x01, 0x00, 0x29, 0x46
        .db 0x00, 0x4F, 0x4E, 0x4C, 0x59, 0x00, 0x57, 0x45, 0x00, 0x48, 0x41, 0x44, 0x00, 0x33
        .db 0x41, 0x4E, 0x43, 0x54, 0x55, 0x41, 0x52, 0x59, 0x00, 0x46, 0x52, 0x4F, 0x4D, 0xE6
        .db 0xE5, 0xE4, 0xEA

.close
;;;;;;;;;;;;
.open "ftc/overlay9_4", 0x0222C840
    .org 0x02232864
        nop ; Prevent the game from deleting the old vampire killer

    .org 0x02232890
        nop ; Prevent the game from giving you the new Vampire Killer, we do this in the next room instead

    .org 0x02232880
        nop ; Prevent the game from auto-equipping new Vampire Killer.
.close
;;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_25",  0x022D7900
    .org 0x022D95CC
        bl @LoadAPData

    .org 0x022D8D20
        mov r0, 40h ; Beat game

    .org 0x022D82D4
        mov r0, 40h ; Beat game

    .org 0x022D7CDC
        b @SkipCharSelect

.close


;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_27", 0x022E01A0
    .org 0x022E04B8 ; Skip to the title screen instantly instead of 6 years of fucking logos
        mov r0, 0x77
        bl 0x02007970 ; Load our custom overlay so the original code doesnt get screwed with?
.close
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_60", 0x022D7900
    ; Fix the enemy version of the creature setting the boss kill flag
    .org 0x022D7D14
    ldrh r1, [r1, 3Ch]
    cmp r1, 0h
    beq 0x022D7D30
    
    ; Then set the boss death flag.
    ldr r2, [r0, 76Ch]
    orr r2, r2, 200h
    str r2, [r0, 76Ch]
.close

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_64", 022D7900h
    .org 0x022D8B18  ; Prevents death's cutscene skip from setting his flag too early
        nop

    .org 0x022E4F94
        nop ; Prevent dracula from setting the dracula flag mid fight
.close
;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_74", 0x022D7900
    .org 0x022D7C10
        b @SwapAfterAstarte
.close

.open "ftc/overlay9_78", 0x022E8820
    .org 0x022E8884
        cmp r1, 0xFF ; Always set the drawbridge to open

    .org 0x022E898C
        bl @Undergroundpassage_Portraitcheck

    .org 0x022EA274
        bl @SetDefaultMap
.close

.open "ftc/overlay9_79", 0x022E8820
    .org 0x022E9348
        b 0x022E9364 ; Skips Wind's locket cutscene, removed for brevity

    .org 0x022EBCDC
        bl @DismissCharlotteIfPortraitShuffle
.close
;;;;;;;;
;Tile data for the tower room. adds platforms
.open "ftc/overlay9_85", 0x022E8820
    .org 0x022F3FA4
        .dh 0x0044
        .dh 0x0045
        .dh 0x0044
        .dh 0x0047
.close
;;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_86", 0x022E8820
    .org 0x022EC2BC
        nop ; Skip over giving the original locket

    .org 0x022EC304
        bl @GiveLocketItem

    .org 0x022EC8EC
        b 0x022EC900 ; Forest of Doom portrait. Ignore the shortened dialogue so I can write my own thing here

    .org 0x022EC8A0
        b @ForestPortraitSceneCheck

    .org 0x022EC87C
        b @ForestPortrait_Dismiss
.close
;;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_87", 0x022E8820
    .org 0x022E948C
        b @DismissCharlotteDracula

    .org 0x022E98E0
        b @DismissCharlotteDracula2
.close


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_88", 0x022E8820
    .org 0x022E8880
        b @CheckDraculaBarrierRequirements
.close

.open "ftc/overlay9_89", 0x022E8820
    .org 0x022EA018
        bl @GetWhipMemItem

.close
;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_90", 0x022E8820
    .org 0x022E8BD8
        bl @EndDracula
.close
;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_93", 0x022E8820
    .org 0x022EA3D0
        bl @CityPortrait_Dismiss
.close
;;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_111", 0x022E8820
; Breakable ceiling that lets rain through from Dark Academy.
.org 0x022E8FEC
  bl @ShowBreakableWalls
.close
;;;;;;;;;;;;;;;;;;;;;;;
.open "ftc/overlay9_115", 0x022E8820
.org 0x022E887C
    bl @LoadBraunerGoalTex
.close


.open "ftc/overlay9_119", @Overlay119Start

.org @FreeSpace
.area 0x1F000 ; Maximum overlay space, failsafe if too big
;;;;;;;;;;;;;;;;;
;2308F20
@AP_playerauth: ; Used for the Player name as well as the current world version
    .fill 0x20

;2308F40
@ItemColorTable:
    .fill 0x200 ; This space is reserved for AP item tag colors
.align 4

;2309140
@PostBehemothRoom:
    .dh 0x00E8 ; Upper pickup
    .dh 0x0068
    .db 0x00
    .db 0x04
    .db 0x0B
    .db 0x00
    .dh 0x000F
    .dh 0x0069

    .dh 0x00E0 ; Lower pickup
    .dh 0x0140
    .db 0x00
    .db 0x04
    .db 0x08
    .db 0x00
    .dh 0x0040
    .dh 0x0000

    .dh 0x0010 ; Behemoth wall
    .dh 0x0130
    .db 0x00
    .db 0x02
    .db 0x3A
    .db 0x00
    .dh 0x000C
    .dh 0x0000
    .db 0xFF, 0x7F, 0xFF, 0x7F

;02309168
@WhipMemoryItem:
    .dh 0x030A ;02308F28
    .db 0x00 ;02308F2A

;0230916B
@StellaLocketItem:
    .dh 0x0703 ; Type/ID for the locket 02308F25
    .db 0x00 ; Item color 02308F27

;0230916E
@GenerationFlags:
    @OptionFlag_NestPortraits: ;0230916E
        .db 0x08

    @OptionFlag_BraunerPortraits: ;0230916F
        .db 0x04

    @OptionFlag_DraculaPortraits: ;02309170
        .db 0x00

    @OptionFlag_DraculaRequirements: ;02309171
        .db 0x01

    @OptionFlag_DraculaGoal: ;02309172
        .db 0x01

    @OptionFlag_StartWithChangeCube: ;02309173
        .db 0x00

    @OptionFlag_RevealHiddenWalls: ;02309174
        .db 0x00

    @OptionFlag_RevealMap: ;02309175
        .db 0x00

    @OptionFlag_EXPMult: ;02309176
        .dh 0x0000

    @OptionFlag_StrongerGlove: ;02309178
        .db 0x00

    @OptionFlag_OneScreenMode: ;02309179
        .db 0x00

    @OptionFlag_PortraitShuffle: ;0230917A
        .db 0x00
    
    @ROMFlag_TowerPortrait:; 0230917B
        .db 0x07

    @OptionFlag_SPMultiplier: ;0230917C
        .db 0x00

    @ROMFlag_LockedPortraits: ;0230917D-E
        .db 0x02, 0x06 ; Portrait left, then right

    @ROMFlag_BraunerPortraits: ;030917F-82
        .db 0x04, 0x02, 0x06, 0x08

    @OptionFlag_UnlockAllQuests: ;02309183
        .db 0x00

    @OptionFlag_ExcludeOwl: ;02309184
        .db 0x00

    @OptionFlag_StartWithCallCube: ;02309185
        .db 0x00

    @ROMFlag_NestDisabled: ;02309186
        .db 0x00

    @OptionFlag_Deathlink: ;02309187
        .db 0x00

    @OptionFlag_OpenThrone: ;02309188
        .db 0x00

    .align 4
;;;;;;;;;;;;;;;;;;;
; Gets an arbitrary item and gives it to the player. Used for Archipelago server items
;0x02308ED0 - item type
;0x02308ED1 - item ID
@GetRemoteItem:
    push r0-r3, lr

    ldr r0, =0x020F628C ; Does the player have control?
    ldrb r0, [r0]
    cmp r0, 0
    bne @@End ; We don't want to get items while playing text and stuff

    ldr r0, = 0x020FC498
    ldrb r0, [r0]
    cmp r0, 0
    bne @@End ; This is for main player control. Also used for cutscenes/autowalks?

    ldr r0, = 0x0211174C
    ldr r0, [r0]
    ldr r1, = 0x80100041 ; We don't want to get items while dying, in a cutscene, room transition, or otherwise in a no pausing state
    ands r0, r0, r1
    bne @@End

    ldr r0, = 0x020f61FC
    ldrb r0, [r0]
    cmp r0, 0 ; White fadeout/Warp timer. If this is nonzero you can get items on a white screen.
    bne @@End


    ldr r0, = @ServerItemType
    mov r1, r0 ; back up the address
    
    ldrh r0, [r0] ; Load the item we've received
    ands r1, r0, 0xFF ; Move the ID to r1
    ands r0, r0, 0xFF00 ; separate the TYPE from the ID
    beq @@End ; If this is 0, assume we haven't received anything

    lsr r0, r0, 0x8
    bl @GetItemArbitrary
    ldr r0, = @ServerItemType
    mov r1, 0
    strh r1, [r0] ; Zero out the item so we don't get anything again
@@End:
    pop r0-r3,lr
    b 0x0201E9C0 ; Return to normal code
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Gives something to the player.
; r0 = Item TYPE
; r1 = Item ID

@MoneyValues:
.dh 0x0001, 0x000A, 0x0032, 0x0064, 0x01F4, 0x03E8, 0x07D0
.align 4

@RamFlag_SkipArbitrarayPopup:
.db 0x00
.align 4

@GetItemArbitrary:
    push lr
    cmp r0, 1 ; Money
    beq @@GetMoney
    cmp r0, 8
    beq @@GetSkill ; Skills/abilities
    ; normal items/armor
    cmp r0, 2
    push r0,r1
    bne @@NormalItem ; Armor/stuff shouldn't check Max ups?
    cmp r1, 0x08
    blt @@NormalItem
    cmp r1, 0x0A
    bge @@NormalItem
    b @@GetMaxUp ; ID 8-A are used for max up boosts
@@NormalItem:
    bl 0x021E43E4 ; Subroutine for granting regular items
    pop r0,r1
    push r4
    mov r4, r0 ;Save the TYPE
    bl 0x021E476C ; Get the global ID for the item
    bl @UnlockAdditionalInfo
    ldr r1, =@RamFlag_SkipArbitrarayPopup
    ldrb r1,[r1]
    cmp r1, 1
    beq @@SkipItemPopup ; If we're in the quest menu we don't want to show popups
    ;TODO! Different SFX for equipment. SFX 0x32.
    mov r1, 0xF0
    bl 0x0204FE0C ; Display the got item popup
    cmp r4, 2
    movgt r0, 0x32
    movle r0, 0x31
    bl 0x0204D6B0 ; Play the sound effect for the item
    @@SkipItemPopup:
    pop r4
    pop lr
    bx lr
@@GetMaxUp:
    pop r0,r1
    mov r0, r1 ; Put the ID in r0
    mov r1, 1
    mov r2, 0
    bl 0x021E3AA8 ; Useconsumable/Get Max Up
    pop lr
    bx lr
@@GetSkill:
    mov r0, r1
    push r0, r1

    ldr r1, =@RamFlag_SkipArbitrarayPopup
    ldrb r1, [r1]
    cmp r1, 1
    beq @@SkipSkillPopup
    
    mov r1, 0xF0
    bl 0x0204FB24 ; Show skill popup

    mov r0, 0x30
    bl 0x0204D6B0 ; Play the sound effect for the item
    @@SkipSkillPopup:
    pop r0, r1
    push r0
    mov r1, 1
    bl 0x02214F34 ; Give the skill
    pop r0

    cmp r0, 0x5C ; Is this a Relic?
    blt @@GiveNormalSkill
    sub r0, r0, 0x5C ; get the skill id num
    mov r1, 1
    bl 0x02215308 ; Activate relic
@@EndSkill:
    pop lr
    bx lr
@@GiveNormalSkill:
    cmp r0, 0x27
    bge @@GiveSpell
    push r0
    ldr r1, =0x0211217E
    ldrb r0, [r1] ; Check if we have a Subweapon on already
    cmp r0, 0
    pop r0
    streqb r0, [r1]
    b @@EndSkill
@@GiveSpell:
    cmp r0, 0x51
    bge @@GiveCrush
    push r0
    ldr r1, =0x021121EA
    ldrb r0, [r1] ; Check if we have a Spell on already
    cmp r0, 0
    pop r0
    streqb r0,[r1]
    b @@EndSkill
@@GiveCrush:
    push r0
    ldr r1, =0x0211218A
    ldrb r0, [r1]
    cmp r0, 0
    pop r0
    push r0
    subeq r0, r0, 0x51
    streqb r0,[r1]
    pop r0
    ; Also check Charlotte's crush
    push r0
    ldr r1, =0x021121F6
    ldrb r0, [r1]
    cmp r0, 0
    pop r0
    subeq r0, r0, 0x51
    streqb r0,[r1]
    b @@EndSkill
@@GetMoney:
    mov r1, r1, lsl 1
    ldr r0, = @MoneyValues
    ldrh r0, [r0, r1] ; Load the 2 bytes corresponding to the amount
    push r0
    cmp r0, 1000
    bge @@BigMoneySound ; values over $1,000 play special sfx
    mov r0, 0x2B
    b @@SmallMoneySound
@@BigMoneySound:
    mov r0, 0x2C
@@SmallMoneySound:
    bl 0x0204D6B0
    pop r0
    push r0
    bl 0x021E3F24 ; Give this amount of money
    pop r0
    push r2
    ldr r2, =@RamFlag_SkipArbitrarayPopup
    ldrb r2,[r2]
    cmp r2, 1
    beq @@SkipMoneyPopup
    mov r1, 0xF0 ; Set the timer
    bl 0x0204FD4C ; Show the text popup for it
    @@SkipMoneyPopup:
    pop r2
    pop lr
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;;;
; Commits some extra data used by AP into SRAM
@SaveAPData:
    push r0-r3
    push lr
    mov r2, 0x20
    mul r0, r0, r2 ; filenum * 0x50

    ldr r1, =0x1F00
    add r0, r0, r1
    ldr r1, =@ServerItemType
    ldr r3, =0x00
    bl 0x020118F4
    pop lr
    pop r0-r3
    b 0x02042C44

; Loads data out of the save file into main ram
@LoadAPData:
    push r0-r3
    push lr
    mov r2, 0x20
    mul r0, r0, r2 ; (Offset is FileNum * 0x50)
    ldr r1, =0x1F00
    add r0, r0, r1 ; Add base offset + file offset
    ldr r1, = @ServerItemType
    bl 0x02011998 ;LoadData
    pop lr
    pop r0-r3
    b 0x02042FA4 ; load the rest of the file
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; When we get AP items (4F or 50), dont add them to the inventory
; This can also be purposed for a custom items handler for consumables greater than 0x5F
@SpecialItemHandler:
    cmp r0, 3
    beq @@GiveSpecialWeapon ; Use this to check for the Vampire Killer
    cmp r0, 2
    bne @@End ; Items like this will only be normal pickups...
    cmp r1, 0x4F
    beq @@SkipItem
    cmp r1, 0x50
    beq @@SkipItem; 0x4F and 0x50 are used for offworld items...
    cmp r1, 0x5F
    bge @@CustomItemHandler ; Use this for custom, new items.
@@End:
    b 0x021E4428
@@SkipItem:
    bx lr ; Just don't do the give routine
@@CustomItemHandler:
    sub r0, r1, 0x60
    mov r1, 8 ; Divide by this to figure out what to activate
    push lr
    bl 0x020BD93C
    pop lr
    push r2, r3, r4
    ldr r2, =@BossKeys
    mov r4, r0

    ldrb r0, [r2, r0] ; Index into the keys
    mov r3, 1
    mov r1, r3, lsl r1
    orr r0, r0, r1 ; Set the bit for this item
    strb r0, [r2, r4]
    
    pop r2,r3, r4
    bx lr
@@GiveSpecialWeapon:
    cmp r1, 1 ; Standard vampire killer
    beq @@StandardVK
    cmp r1, 0x0A
    beq @@TrueVK
    b 0x021E4428
@@StandardVK:
    push r0-r2,lr
    mov r0, 3
    mov r1, 0x0A
    bl 0x021E45A4 ; Do we have the True VK?
    cmp r0, 0 ; If not...
    pop r0-r2, lr
    movne r0, 3
    movne r1, 0x0A ; If we already have the true VK, convert this item to the normal one
    movne r2, 1
    bne @SpecialItemHandler
    push r0-r2,lr
    mov r0, 3
    mov r1, 1
    bl 0x021E45A4 ; Do we already have a copy of the normal one?
    cmp r0, 0 ; If we do already have the normal VK, upgrade it!
    pop r0-r2, lr
    movne r0, 3
    movne r1, 0x0A
    movne r2, 1
    bne @SpecialItemHandler ; If we have the
    b 0x021E4428 ; Give the regular VK
@@TrueVK:
    push r0-r2,lr
    mov r0, 3
    mov r1, 1
    mov r2, 0
    bl 0x021E4428 ; Wipe out the standard VK no matter what
    ldr r0, =0x0211217C
    ldrb r1, [r0] ; Check Jonathans' current weapon
    cmp r1, 1 ; Is the normal VK equipped?
    bne @@SkipEquip
    mov r1, 0x0A
    strb r1,[r0] ; Replace with old one with the new one
    bl 0x02208680 ; Recalculate stats if we auto-equipped it
@@SkipEquip:
    pop r0-r2, lr
    b 0x021E4428


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Clear out AP memory on a new file.
; Also, give the player a Magical Ticket to start with.
@InitializeNewGameData:
    push lr
    bl 0x021E4428
    mov r0, 2
    mov r1, 0x45
    mov r2, 1
    bl 0x021E4428 ; Give the player a magical ticket

    mov r1, 1
    ldr r0, = 0x02111EBC
    strb r1, [r0] ; Set the Nest of Evil quest to Seen as soon as the game is opened

    mov r0, 0x00 ; Clear
    ldr r1, =@ServerItemType
    mov r2, 0x50 ; 50 bytes
    bl 0x0209E570 ; Wipe the 0x50 bytes of AP memory when starting a new file

    ldr r0, =@BossKeys
    ldrh r1, [r0]
    orr r1, r1, 0x8000
    strh r1, [r0] ; Add the Return Gem bit


    ldr r0, =@OptionFlag_StartWithChangeCube
    ldrb r0, [r0]
    cmp r0, 0
    beq @@EndCubeCheck
    mov r0, 0
    mov r1, 1
    bl 0x02215308 ; Activate relic
    mov r0, 0x5C
    mov r1, 1
    bl 0x02215B2C ; Give the change cube
@@EndCubeCheck:
    ldr r0, =@OptionFlag_StartWithCallCube
    ldrb r0, [r0]
    cmp r0, 0
    beq @@EndCallCheck
    mov r0, 1 ; Set the call cube
    mov r1, 1 ; Enabled
    bl 0x02215308 ; Activate relic
    mov r0, 0x5D
    mov r1, 1
    bl 0x02215B2C
@@EndCallCheck:
    ldr r0, = @OptionFlag_RevealMap
    ldrb r0,[r0]
    cmp r0, 0
    beq @@End
    ldr r0, =0x021119D0
    ldr r1, = 0xFFFFFFFF
    str r1,[r0] ; Set all of the Map bits, revealing the full map
    str r1, [r0, 0x04]
@@End:
    pop lr
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;;;
@RamFlag_ItemColorOverride:
.db 0x00
.align 4


; Add a special handler to the DrawPopupWindow function
; We repoint to a new palette so I can add a new one
@ItemPalette_Cyan:
        .dh 0x0000
        .dh 0x0000
        .dh 0x014E
        .dh 0x0000
        .dh 0x1A32
        .dh 0x32D8
        .dh 0x573C
        .dh 0xFFFF
        .dh 0xFFFF
        .dh 0x7ECE
        .dh 0x0000
        .dh 0x0000
        .dh 0x65E6
        .dh 0x0000
        .dh 0x0000
        .dh 0x0000
@AddCyanPaletteToItemNames:
    cmp r0, 0x0E ; clearly oob so i use this for my stuff
    bne @@LoadNormalPalette
    ldr r5, = @ItemPalette_Cyan
    bx lr
@@LoadNormalPalette:
    add r5, r3, r0, lsl 0x05
    bx lr

; Use the Override color for item name displays, if one is present.
; This is used to change the color of AP items
@UseOverrideColor:
    ldr r0, = @RamFlag_ItemColorOverride
    ldrb r0, [r0] ; Is there an AP item primed?
    cmp r0, 0
    beq @@NormalColor
    push r0, r1
    ldr r0, =@RamFlag_ItemColorOverride
    mov r1, 0
    strb r1, [r0] ; Zero out the flag here
    pop r0, r1
    b 0x0204FEB4 ; We use our custom color instead
@@NormalColor:
    mov r0, 0x0A
    b 0x0204FEB4

; Use the item's flag as an index into the ItemColorTable
@LoadAPItemColor:
    ldrh r12, [r0, 0x3C] ; Get the flag val of the item
    push r0, r1
    ldr r0, = @ItemColorTable
    ldrb r0, [r0, r12]
    cmp r0, 0
    beq @@Skip
    ldr r1, = @RamFlag_ItemColorOverride
    strb r0, [r1] ; Store it for later

@@Skip:
    pop r0,r1
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;
;Stella's Locket is given to you in the cutscene, we handle it here instead
@GiveLocketItem:
    push r0-r2,lr
    bl 0x021D13EC ; Run the original code, runs end-of-battle cleanup on bosses
    ldr r2, = @RamFlag_ItemColorOverride
    ldr r1, = @StellaLocketItem
    ldrb r0, [r1, 2] ; Read the Item's Color
    strb r0,[r2] ; Transfer the item color so that we can use it if it's an ap item
    ldrb r0, [r1, 1] ; R0 = Item Type
    ldrb r1,[r1] ; R1 = Item ID
    cmp r0, 8
    beq @@LocketSkill
@@GiveLocketSkill:
    bl @GetItemArbitrary ; Pass off to the actual item routine
    ldr r0, =0x2111BE8
    ldrb r1,[r0]
    orr r1, r1,0x080
    strb r1,[r0] ; Write this Loc flag
    pop r0-r2,lr
    bx lr
@@LocketSkill:
    push r0,r1
    bl 0x0202C064  ; Stella's cutscene unloaded the font, so if we get a skill we need to reload it
    pop r0,r1
    b @@GiveLocketSkill
;;;;;;;;;;;;;;;;;;;;;;
; Normally this checks an event flag that Wind has been shown Stella's locket
; Instead, we only want to check that the item is owned
@CheckPresenceOfLocket:
    push lr
    mov r0, 7
    mov r1, 3 ; Load Stella's Locket
    bl 0x021E45A4 ; Check the item count
    cmp r0, 0
    pop lr
    bx lr

; This is the init for the cutscene when you haven't turned it in.
; Check if we have the locket, and cancel the cutscene if we do.
; This is to handle getting it while in the same room
@ForestPortraitSceneCheck:
    bl @CheckPresenceOfLocket
    bne @@EndForestScene
    mov r0, r4
    b 0x022EC8A4
@@EndForestScene:
    push r1
    ldr r0, = 0x02111BB1
    ldrb r1, [r0] ; Get the flag
    orr r1, r1, 0x0C ; Set the evnt flag that you've talked to wind about this
    strb r1, [r0]
    pop r1
    b 0x022EC87C ; Clean up and end the scene
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Prevent equipment from being applied on the glitchy character menus.
; This should patch out memory corruption
@DontEquipOnGlitchMenu:
    ldrsh r2,[r0,0xE4]
    cmp r2, 1
    bgt 0x0203B8DC
    b 0x0203B660
;;;;;;;;;;;;;;;
; Clamps position for the map, fixes suspend bug
@ClampXPosToRoomWidth:
  mov r0, r0, asr 14h ; Divide X by 0x100000 subpixels to get X in screens.
  cmp r0, 0h
  movlt r0, 0h ; X = 0 if X < 0
  ldr r2, = 0x02112458
  ldrb r2, [r2, 0x39]
  sub r2, r2, 1
  cmp r0, r2
  movgt r0, r2 ; X = room_width-1 if X > room_width-1
  bx r14
@ClampYPosToRoomHeight:
  ldr r12,=2AAAAAABh
  smull r12,r0,r12,r0 ; Divide Y in subpixels by 6
  mov r0, r0, asr 11h ; Further divide Y by 0x20000, divided by a total of 0xC0000 to get Y in screens
  cmp r0, 0h
  movlt r0, 0h ; Y = 0 if Y < 0
  ldr r2, = 0x02112458
  ldrh r2, [r2, 0x3A]
  push r0,lr
  mov r0, r2
  mov r1, 0xC0
  bl 0x020BD93C ; Divide pixels by C0 to get Screen Count
  mov r2, r0
  sub r2, r2, 1
  pop r0, lr
  cmp r0, r2
  movgt r0, r2 ; Y = room_height-1 if Y > room_height-1
  bx r14
.pool
;;;;;;;;;;;;;;;;;;
; Switches the underground passage/nest of evil to check portraits instead of a flag
@Undergroundpassage_Portraitcheck:
    push lr
    bl @CheckPortraitClearCount
    ldr r1, = @OptionFlag_NestPortraits
    ldrb r1,[r1] ; Check the set number
    cmp r0, r1 ; If cleared portraits >= required
    mov r0, 0
    bge @@ActivateCheck
    cmp r0, 0
    pop lr
    bx lr
@@ActivateCheck:
    push r0, r1
    ldr r0, =0x02111EBC
    mov r1, 0x0F ; Set the Nest of Evil quest as complete
    strb r1, [r0]
    pop r0, r1
    cmp r0, 1
    pop lr
    bx lr
;;;;;;;;;;;;;;;;;;
; Counts how many portraits have been cleared
@PortraitBossFlags:
    .db 0x01, 0x05, 0x06, 0x07, 0x8, 0x09, 0x0A, 0x0B
@CheckPortraitClearCount:
    push r1-r6
    ldr r1, =0x021119DC
    ldr r1,[r1] ; Load the bosses killed flags
    mov r0, 0
    mov r2, 0
    mov r6, 1
    ldr r3, =@PortraitBossFlags
@@Loop:
    ldrb r5, [r3,r2] ; Load the current flag
    lsl r5, r6, r5 ; Shift to get a bit
    ands r5, r5, r1 ; And this
    addne r0, r0, 1
    cmp r2, 7
    addne r2, r2, 1
    bne @@Loop
    pop r1-r6
    ;r0 = clear count
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;;;;;
; If Brauner Goal, teleport to ending.
; Else; teleport to portrait room
@PostBraunerCheck:
    push r0
    ldr r0, = 0x02111785
    ldrb r0, [r0] ; Get the current area
    cmp r0, 0x0B ; Are we in the Lost Galley?
    bne @@NormalPortrait
    pop r0
    push lr
    bl @UncallCharlotte
    pop lr
    ldr r0, = @OptionFlag_DraculaGoal
    ldrb r0, [r0]
    cmp r0, 1 ; Did the player choose Dracula goal?
    beq @@DraculaTeleport
    ldr r0, =0x021119DE
    ldrb r1, [r0]
    orr r1, r1, 0x02 ; Dracula
    strb r1,[r0] ; Set Dracula's defeat flag so the ending works
    mov r0, 0x0C
    mov r1, 0x00
    mov r2, 0x00
    mov r3, 0x00
    b 0x02032D90 ; Warp to the epilogue room
@@DraculaTeleport:
    mov r0, 0
    mov r1, 0x0B
    mov r2, 0x00
    mov r3, 0x100
    b 0x02032D90 ; Warp to the Portrait room, outside the studio portrait
@@NormalPortrait:
    pop r0
    b 0x02032D90 ; Do the normal warp instead of the special warp
;;;;;;;;;;;;;;;;;;;;;;;;;;;
@GetWhipMemItem:
    push r0-r2,lr
    ldr r2, = @RamFlag_ItemColorOverride
    ldr r1, = @WhipMemoryItem
    ldrb r0, [r1, 2] ; Read the Item's Color
    strb r0,[r2] ; Transfer the item color so that we can use it if it's an ap item
    ldrb r0, [r1, 1] ; R0 = Item Type
    ldrb r1,[r1] ; R1 = Item ID
    bl @GetItemArbitrary
    ldr r0, = 0x02111BE9
    ldrb r1,[r0]
    orr r1, r1, 0x01
    strb r1,[r0] ; Set the Loc flag for this check


    pop r0-r2,lr
    b 0x021CE664
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;Move the Dracula flag to HERE so it doesn't go off mid-fight
@EndDracula:
    push r0,r1
    ldr r0, =0x021119DE
    ldrb r1,[r0]
    orr r1, r1, 0x02
    strb r1,[r0]
    pop r0,r1
    b 0x02032D90
;;;;;;;;;;;;;;;;;;;;;;;;
; Check the AP requirements for Dracula's barrier here
@CheckDraculaBarrierRequirements:
    push r0
    ldr r0, =@OptionFlag_OpenThrone
    ldrb r0, [r0]
    cmp r0, 0
    bne @@SkipNestRequirement ; If the throne is Open, automatically activate the barrier

    ldr r0, =@OptionFlag_DraculaGoal 
    ldrb r0,[r0]
    cmp r0, 0
    popeq r0
    beq 0x022E8894 ; If the goal is to fight Brauner, we don't want to access Dracula at all, so we bail
    push lr
    bl @CheckPortraitClearCount ; Grab the cleared portraits
    pop lr
    ldr r1, = @OptionFlag_DraculaPortraits ; and the required portraits
    ldrb r1, [r1]
    cmp r0, r1
    poplt r0
    blt 0x022E8894 ; If Cleared portraits < required, bail
    ldr r0, =@OptionFlag_DraculaRequirements
    ldrb r0,[r0]
    ands r0,r0, @OptionFlag_BraunerRequired
    beq @@SkipBraunerCheck ; If Brauner is not set as required, we can just skip this
    ldr r0, =0x021119DC
    ldr r0,[r0] ; Get the boss death flags
    ands r0, r0, 0x8000 ; Check Brauner's death flag
    popeq r0
    beq 0x022E8894 ; Brauner is required but not defeated, so bail  
@@SkipBraunerCheck:
    ldr r0, =@OptionFlag_DraculaRequirements
    ldrb r0,[r0]
    ands r0,r0, @OptionFlag_NestRequired
    beq @@SkipNestRequirement
    ldr r0, = 0x02111BC5
    ldrb r0,[r0]
    ands r0,r0,0x20 ; This is the pickup flag for the final item in Nest of Evil. All of its flags are otherwise temporary, so this is the closest we can get to a clear check
    popeq r0
    beq 0x022E8894
@@SkipNestRequirement:
    push r1
    ldr r0, =0x02111BB1
    ldrb r1, [r0] ; Load the flags
    orr r1, r1, 0x20
    strb r1, [r0] ; Set the flag for having seen the Barrier cutscene so it doesn't bug out
    pop r1
    pop r0
    b 0x022E8884 ; All checks pass so delete the barrier
;;;;;;;;;;;;;;;;;;;;;;;;
; Checks the requirements to enter Brauner's portrait
@CheckBraunerRequirements:
    push lr
    bl @CheckPortraitClearCount
    pop lr
    ldr r1, = @OptionFlag_BraunerPortraits
    ldrb r1, [r1]
    cmp r0, r1 ; If we have cleared more than are required
    bge @@PortraitRequirementMet
    sub r0, r1, r0 ; Get the difference in portraits
    cmp r0, 4
    bge @@Draw4Chains
    mov r1, 1
    mov r1, r1, lsl r0
    sub r1, r1, 1
    strb r1, [r4,0x13C]
    b 0x02076BF4


@@PortraitRequirementMet:
    ldr r0, = @OptionFlag_DraculaGoal
    ldrb r0,[r0]
    cmp r0, 1
    beq 0x02076BF4 ; If Dracula is the goal, skip this and move on

    ldr r0, = @OptionFlag_DraculaRequirements
    ldrb r0,[r0]
    ands r0, r0, @OptionFlag_NestRequired
    cmp r0, 0
    beq 0x02076BF4 ; If Nest isn't required, don't check for it

    ldr r0, = 0x02111BC5
    ldrb r0,[r0]
    ands r0,r0,0x20 ; This is the pickup flag for the final item in Nest of Evil. All of its flags are otherwise temporary, so this is the closest we can get to a clear check
    bne 0x022E8894 ; If we've done it, just end
    mov r0, 1
    strb r0, [r4,0x13C] ; Store ONE chain as needing to be cleared
    b 0x02076BF4
@@Draw4Chains:
    mov r0, 0x0F
    strb r0, [r4,0x13C]
    b 0x02076BF4
;;;;;;;;;;;;;;;;
@ShowBreakableWalls:
    ldr r0, =@OptionFlag_RevealHiddenWalls
    ldrb r0,[r0]
    cmp r0, 0 ; the option is DISABLED
    beq @@CheckForDecay
    mov r0, 1
    bx lr
@@CheckForDecay:
    push lr
    mov r0, 3
    bl 0x02207C9C ; Check if Eye for Decay is equipped
    pop lr
    bx lr
;;;;;;;;;;;;;;;;;;;
; Vanilla quest rewards are bullshit.
;Instead, we do this-
@BetterQuestHandler:
    push r3
    push r0,r3
    ldr r3, = @RamFlag_SkipArbitrarayPopup
    mov r0, 1
    strb r0,[r3]
    pop r0,r3

    sub r3, r3, 4
    add r3, r3, r0
    ldr r1, [r3, 0x0C] ; Reward text pointer
    sub r3, r3, r0
    push r2
    ldr r2, =@ApItemNamePtr
    str r1, [r2]
    pop r2

    ldrh r3,[r3, r0] ; load reward id
    ands r1, r3, 0xFF ; Split this into item ID
    mov r0, r3, lsr 8 ; and item type
    bl @GetItemArbitrary
    ldr r3, = @RamFlag_SkipArbitrarayPopup
    mov r0, 0
    strb r0,[r3]
    pop r3
    b 0x02040844

    ;Convert the Reward text to get type/ID instead of global id
@GetQuestRewardText:
    push lr
    mov r0, r7, lsr 8 ; Funnel the TYPE into r0. the normal code does this by reverse ID searching
    mov r6,r0
    ands r1, r7, 0xFF
    cmp r0, 8
    bge @@GetQuestSkill
    cmp r0, 1
    beq @@GetQuestMoney
    mov r5, r1
    bl 0x021E476C ; Get the global ID for this item
    mov r7, r0
    pop lr
    b 0x02040AF8
@@GetQuestSkill:
    pop lr
    mov r6, r0
    mov r7, r1
    mov r0, r1
    b 0x02040AF4
@@GetQuestMoney:
    pop lr
    mov r0, 0xB0
    add r1, r1, r0
    mov r6, 9
    mov r7, r1
    mov r0, r1
    b 0x02040AF4

    ;Same, but for the item description
@GetQuestRewardDesc:
    push lr
    mov r0, r6, lsr 8
    ands r1, r6, 0xFF
    cmp r0, 8
    bge @@GetQuestSkill
    cmp r0, 1
    beq @@GetQuestMoney
    bl 0x021E476C ; Get the global ID for this item
    mov r6, r0
    ldr r0, =0x151
    pop lr
    bx lr
@@GetQuestSkill:
    pop lr
    ldr r0, =0x151
    add r6, r0, r1
    bx lr
@@GetQuestMoney:
    pop lr
    ldr r1, = 0x051F
    b 0x02040D18
;;;;;;;;;
@FixMapExploration:
        push r4-r10,r14
        
        ldr r4, =020FCAB0h
        ldr r5, =020FCC10h
        ldr r6, =02111778h
        ldrh r7, [r6] ; Read room's x pos from 02111778
        ldrh r8, [r6, 2h] ; Read room's y pos from 0211177A
        ldr r0, [r4] ; Read player 1's x pos from 020FCAB0
        bl @ClampXPosToRoomWidth
        add r0, r0, r7 ; Add player 1's x to room's x
        strh r0, [r6, 4h] ; Store player 1's x on map to 0211177C
        
        ldr r0, [r5] ; Read player 2's x pos from 020FCC10
        bl @ClampXPosToRoomWidth
        add r0, r0, r7 ; Add player 2's x to room's x
        strh r0, [r6, 6h] ; Store player 2's x on map to 0211177E
        
        ldr r0, [r4, 4h] ; Read player 1's y pos from 020FCAB4
        bl @ClampYPosToRoomHeight
        add r0, r0, r8 ; Add player 1's y to room's y
        strh r0, [r6, 8h] ; Store player 1's y on map to 02111780
        
        ldr r0, [r5, 4h] ; Read player 2's y pos from 020FCC14
        bl @ClampYPosToRoomHeight
        add r0, r0, r8 ; Add player 2's y to room's y
        strh r0, [r6, 0Ah] ; Store player 2's y on map to 02111782
        
        
        ; The rewritten first half of the function now correctly updates the players' positions on the map.
        ; But the second half of the function which updates the tile being explored needs certain values to be in certain registers to work correctly.
        ; So we initialize those registers here.
        ldrb r4, [r6, 0Dh] ; r4 has current area index read from 02111785
        mov r0, r4
        bl 02030570h ; MapGetExploredTileListForArea
        mov r5, r0 ; r5 has current area's explored tile list pointer
        mov r0, r4 ; ; r0 has current area index
        ldr r7, =020CA580h ; PointerToGameObject
        ldr r14, =1B50Ch
        ldr r6, =1B510h
        b 0202E6CCh
;;;;;;;;;;;;;;;;;;;;;;;
; Switch back to Jonathan after fighting Astarte, if you've been hit with Temptation
@SwapAfterAstarte:
    ldr r0, =0x02111F57
    ldrb r0, [r0]
    cmp r0, 1
    bne @@End ; We only should switch back if playing Charlotte
    ldr r0, =0x02111A9A
    ldrb r0, [r0]
    ands r0, 0x01
    bne @@End ; If we have Change, we don't need to swap back
    bl 0x021F5004 ; Switch back to Jonathan
@@End:
    mov r0, r5
    b 0x022D7C14

; Dismiss Charlotte during the City of Haze entrance cutscene, if necessary.
@CityPortrait_Dismiss:
    push lr
    bl @UncallCharlotte
    pop lr
    b 0x021D13EC

; Dismiss Charlotte if we dont own the Call Cube
@UncallCharlotte:
    push r0, r1
    ldr r0, =0x02111A9A        
    ldrb r0, [r0]
    ands r0, 0x10 ; Call Cube
    bne @@End
    ldr r0, =0x0211210A
    mov r1, 0 ; Zero out the Called Partner var
    strb r1, [r0]
@@End:
    pop r0, r1
    bx lr

; Dismiss Charlotte after the Forest Portrait scene
@ForestPortrait_Dismiss:
    push r0, r1
    ldr r0, =0x02111A9A
    ldrb r0, [r0]
    ands r0, 0x10 ; Call Cube
    bne @@End
    ldr r0, =0x0211210A
    mov r1, 0 ; Zero out the Called Partner var
    strb r1, [r0]
@@End:
    pop r0, r1
    b 0x022EC944
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; If we have the stronger glove option on,
; Give a bigger strength boost.
@CheckStrongerGloveSpeed:
    cmp r0, 0
    beq @@End
    push r0
    ldr r0, =@OptionFlag_StrongerGlove
    ldrb r0, [r0] ; Check if this option is on
    cmp r0, 0
    pop r0
    beq @@NormalStr
    add r10, r10, 0x0B80 ; If we have Stronger Glove, boost the strength it gives
    bx lr
@@NormalStr:
    add r10, r10, 0x800
@@End:
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;;;;
@RamFlag_MapOpen:
    .db 0x00
.align 4
@OneScreen_OpenMap:
    push r0-r3, lr
    ldr r0, = @OptionFlag_OneScreenMode
    ldrb r0, [r0]
    cmp r0, 0
    beq @@SkipMap ; If the option is off, don't check this
    ldr r0, =0x020F628C ; Does the player have control?
    ldrb r0, [r0]
    cmp r0, 0
    bne @@SkipMap ; Not while playing text....
    ldr r0, = 0x020FC498
    ldrb r0, [r0]
    cmp r0, 0
    bne @@SkipMap ; This is for main player control. Also used for cutscenes/autowalks?
    ldr r0, = 0x0211174C
    ldr r0, [r0]
    ldr r1, = 0x80100041 ; We don't want to map while dying, in a cutscene, room transition, or otherwise in a no pausing state
    ands r0, r0, r1
    bne @@SkipMap

    ldr r0, =0x020FC48E ; Inputs this frame
    ldrb r0, [r0]
    ands r0, r0, 0x04 ; Select
    beq @@SkipMap
    ; Open the map if Select was pushed
    ldr r0, =@RamFlag_MapOpen
    mov r1, 1
    strb r1, [r0]

    mov r0, 3
    mov r1, 1
    bl 0x02051B38 ; Load objects for map markers

    ldr r0, =0x02111785 ; Current map
    ldrb r0, [r0] ; Put the current map in 0 so it draws the right map
    push r0
    bl 0x0202F138
    bl 0x0202E854 ; Actually draw it
    pop r0
    bl 0x0202DF18 ; Rendr objects

    ldr r1, = 0x020CA580
    ldr r0, [r1]
    mov r2, 4
    add r0, r0, 0x1B000
    strb r2, [r0, 0x4D4] ; Darken the screen for the map
    mov r2, 0
    strb r2, [r0, 0x4D5]
@@SkipMap:
    pop r0-r3, lr
    b 0x0203EC94

; Change the default top screen to Stats instead of Map
@SetDefaultMap:
    push r0,r1
    ldr r0, =@OptionFlag_OneScreenMode
    ldrb r0, [r0]
    cmp r0, 0
    beq @@End
    ldr r0, = 0x020CA580
    ldr r0, [r0]
    add r0, r0, 0x1B000
    mov r1, 1
    strb r1, [r0, 0x0CDC] ; Set the Top Screen to stats
@@End:
    pop r0, r1
    b 0x021D13EC

; Check if the bottom screen map is open. We don't want to display Warp Markers if it is.
@DontRenderWarpMarks:
    ldr r0, =@RamFlag_MapOpen
    ldrb r0, [r0]
    cmp r0, 1
    moveq r0, 0 ; Zero this out so we don't render the warp rooms
    bxeq lr
    ldrb r0, [r6, 0x3E]
    bx lr

;Reset the MapOpen var when closing the map
@OneScreen_CloseMap:
    push r0,r1
    ldr r0, = @RamFlag_MapOpen
    mov r1, 0
    strb r1, [r0] ; Reset the map flag for normal warp rooms
    pop r0,r1
    b 0x02052A2C

; Tell the One Screen map to use the Player's coordinates instead of Warp Room coordinates
@OneScreen_UsePlayerPositionX:
    push r1
    ldr r1, =@RamFlag_MapOpen
    ldrb r1, [r1]
    cmp r1, 0
    beq @@UseCoordNormal
    pop r1
    push r0
    ldr r0, =0x02111F57 ; Get the PlayerNum
    ldrb r0, [r0]
    ldr r1, =0x211177C ; Map Pos.
    add r1, r1, r0, lsl 1
    ldrb r1, [r1] ; Get the X position here
    pop r0
    bx lr
@@UseCoordNormal:
    pop r1
    ldrb r1, [r2, r1]
    bx lr

; Tell the One Screen map to use the Player's coordinates instead of Warp Room coordinates
@OneScreen_UsePlayerPositionY:
    push r2
    ldr r2, =@RamFlag_MapOpen
    ldrb r2, [r2]
    cmp r2, 0
    beq @@UseCoordNormal
    pop r2
    push r0
    ldr r0, =0x02111F57 ; Get the PlayerNum
    ldrb r0, [r0]
    ldr r2, =0x2111780 ; Map Pos.
    add r2, r2, r0, lsl 1
    ldrb r2, [r2] ; Get the Y position here
    pop r0
    bx lr
@@UseCoordNormal:
    pop r2
    ldrb r2, [r3, r2]
    bx lr

; Don't change off of Stats if One Screen is on.
@OneScreen_DontChangeTop:
    push r0
    ldr r0, =@OptionFlag_OneScreenMode
    ldrb r0, [r0]
    cmp r0, 1
    pop r0
    beq 0x02053DE8
    cmp r0, 0
    b 0x02053DD4
;;;;;;;;;;;;;;;;;;;;;
; Switch text IDs for the post-Brauner scene if it's Brauner goal.
@LoadBraunerGoalTex:
    ldr r1, =@OptionFlag_DraculaGoal
    ldrb r1, [r1]
    cmp r1, 1 ; If the goal is Dracula, use the normal text
    ldreq r1, =0x6D8
    ldrne r1, =0x6CD ; Text id for the other text
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;
; Dismisses Charlotte after the City of Haze portrait scene
; but only if it's shuffled.
@DismissCharlotteIfPortraitShuffle:
    ldr r0, =0x02304A4C ; The Hub painting's destination
    ldrh r0, [r0]
    cmp r0, 0x0001
    beq @@Skip ; Normally, the City cutscene dismisses charlotte
    push lr
    bl @UncallCharlotte ; The scene won't play if it's shuffled, so do it here instead
    pop lr
@@Skip:
    mov r0, r4
    bx lr

@LockPortraitForScene:
    push r1
    ldr r1, =@ROMFlag_TowerPortrait
    ldrb r1, [r1] ; Load the randomized portrait map
    cmp r0, r1
    pop r1
    bx lr
;;;;;;;;;;;;;;;;;;;
; Check the NEW portrait boss flags for clearing the portrait fires
@CheckPortraitRequired_Street:
    push r0
    ldr r0, =@ROMFlag_BraunerPortraits ; Check Portrait 1
    ldrb r0, [r0]

    ldr r1, =0x020F4E78 ; Table of portrait bosses
    ldrb r1, [r1, r0]
    pop r0
    bx lr

@CheckPortraitRequired_Paradise:
    push r0
    ldr r0, =@ROMFlag_BraunerPortraits ; Check Portrait 1
    ldrb r0, [r0, 3]
    ldr r1, =0x020F4E78 ; Table of portrait bosses
    ldrb r1, [r1, r0]
    pop r0
    bx lr

; Flag 0x8000 is a Portrait Identifier. If it's set, ignore the rest of the high byte.
@FilterPortraitHighFlag:
    ldrh r6, [r0, 0x3E]
    push r6
    ands r6, r6, 0x8000 ; If the high flag is set...
    pop r6
    bne @@PortraitFlagSet
    bx lr
@@PortraitFlagSet:
    and r6, r6, 0xFF
    bx lr

; Force portraits to always use their vanilla portrait. High byte of Var B = 0x80 + ID of the portrait.
@VanillaPortraitTable:
.db 0x00, 0x03, 0x05, 0x07
.db 0x04, 0x02, 0x06, 0x08
.db 0x09
.align 4

@InitPortraitAndGetVanillaPicture:
    ldrh r1, [r0, 0x3E] ; Read the varB
    ands r1, r1, 0x8000 ; If the flag is set
    bne @@LoadSpecificVanillaPortrait
    ldrh r1, [r0, 0x3C]
    bx lr
@@LoadSpecificVanillaPortrait:
    ldrh r1, [r0, 0x3E]
    and r1, r1, 0xFF00
    mov r1, r1, lsr 8 ; Shift into the lower byte
    and r1, r1, 0x7F ; AND out the 0x80 byte
    push r0
    ldr r0, = @VanillaPortraitTable
    ldrb r1, [r0, r1] ; Read what it's supposed to be
    pop r0
    bx lr
;;;;;;;;;;;;;;;;;;;;;;
; Allow the partner to be Dismissed without Call cube
@DismissWithoutCall:
    push lr
    bl 0x02215394 ; Check if the Call Cube is equipped
    pop lr
    cmp r0, 0
    bne 0x021F4EC8 ; If Call is equipped, always pass this regardless
    ldr r0, =0x0211210A ; Var for if the partner is out or not
    ldrb r0, [r0]
    cmp r0, 1 ; Partner is summoned
    beq 0x021F4EC8 ; If the partner is out, dismiss even if we don't have Call
    b 0x021F4F00

;Dismiss Charlotte during the true Dracula scene
@DismissCharlotteDracula:
    push lr
    bl @UncallCharlotte
    pop lr
    b 0x022E95EC

@DismissCharlotteDracula2:
    bl @UncallCharlotte
    bl 0x02032D90
    b 0x022E98E4
;;;;;;;;;;;;;;;;;;;;;;;;;
; Check if the current portrait is one of the 2 locked portraits in the gallery
@CheckPortraitLock1:
    push r1
    ldr r1, =@ROMFlag_LockedPortraits
    ldrb r1, [r1] ; Read the first locked portrait
    cmp r0, r1
    pop r1
    bne 0x02079114
    b 0x02078FE0

@CheckPortraitLock2:
    push r1
    ldr r1, =@ROMFlag_LockedPortraits
    ldrb r1, [r1, 1] ; Read the first locked portrait
    cmp r3, r1
    pop r1
    bne 0x02078FD4
    b 0x02078FB0
;;;;;;;;;;;;;;;;;;;;;;
; Gets the proper coordinates for the Return portraits
@BraunerPortraitPositions:
    .dh 0x0040 ; Forgotten City
    .dh 0x0090 ; 13th Street
    .dh 0x0170 ; Burnt Paradise
    .dh 0x01C0 ; Dark Academy

@GetPortraitPosition:
    cmp r0, 0  ; We want to IGNORE this outright unless we're teleporting into the castle
    bne @@SkipPositionCheck
    push r0-r2
    ldr r3, =@ROMFlag_BraunerPortraits
    mov r1, 0
    ldr r0, = 0x02111785
    ldrb r0, [r0] ; Get the ID of the current area
@@CheckNextPortrait:
    ldrb r2, [r3, r1]
    cmp r0, r2 ; Check if this is one of the Brauner Gallery portraits
    beq @@IsBraunerPortrait
    add r1, r1, 1
    cmp r1, 4
    bne @@CheckNextPortrait
    mov r3, 0x80 ; All standard portraits use 0x80 as their X-pos
    pop r0-r2
@@SkipPositionCheck:
    b @PostBraunerCheck
@@IsBraunerPortrait:
    ldr r3, = @BraunerPortraitPositions
    mov r1, r1, lsl 1
    ldrh r3, [r3, r1]
    pop r0-r2
    b @PostBraunerCheck
;;;;;;;;;;;;;;;;;;;;;;;;;
; Removes quests from the Quest List after accepting them.
@CheckQuestCompletion:
    push r1
    mov r1, r0
    ands r0, r0, 0x08 ; Check if the quest is actually completed, like normal
    bne @@DisableQuest
    mov r0, r1
    ands r0, r0, 0x04 ; If the quest is completable, we want to count it again
    bne @@EnableQuest
    mov r0, r1
    ands r0, r0, 0x02 ; Otherwise, if we've accepted it, disable
    bne @@DisableQuest
@@EnableQuest:
    pop r1
    strb r8, [r6, r7]
    add r7, r7, 1
    b 0x0203F930
@@DisableQuest:
    pop r1
    b 0x0203F930

; Updates the quest menu. Actually removes it from the physical list.
@UpdateQuestMenuOnAccept:
    bl 0x0203F554 ; Count how many quests we still have
    sub r0, r0, 1
    cmp r0, 0
    bgt @@CloseQuestMenu
    b 0x02040850
@@CloseQuestMenu:
    mov r0, 0
    bl 0x0203F620 ; Refresh the quest listings
    bl 0x0203FC04
    b 0x02040780

; Flags all Quests as unlocked (or more specifically, ignores the unlock requirement)
@UnlockAllQuests:
    cmp r8, 0x10
    beq 0x0203F954 ; NEVER unlock Nest of Evil
    cmp r8, 0x24
    beq @@CheckGergothUnlock
@@EnableGergoth:
    push r0
    ldr r0, =@OptionFlag_UnlockAllQuests
    ldrb r0, [r0]
    cmp r0, 0
    pop r0
    bne 0x0203F914
    cmp r8, 0x24
    b 0x0203F670
@@CheckGergothUnlock:
    push r0
    ldr r0, = @ROMFlag_NestDisabled
    ldrb r0, [r0]
    cmp r0, 1 ; If Nest is disabled, we want to fail the Gergoth quest
    pop r0 ; so that it never shows up
    beq 0x0203F954
    b @@EnableGergoth

; Switch Text for quest descriptions to show the reward when holding Xs in the Quest menu
@QuestMenu_SwapText:
    push lr,r3,r2
    ldr r2, = 0x7FFF
    cmp r1, r2
    beq @@Skip
    bl @SwitchQuestText
@@Skip:
    pop lr,r3,r2
    b 0x0204100C

; Switch quest text on the Guide menu
@RamFlag_LastQuest:
    .dh 0x00
.align 4

@QuestGuide_SwapText:
    push r1,r2
    ldr r2, =0x020FC48D
    ldrb r2, [r2]
    tst r2, 0x04 ; Check if the player is holding X
    beq @@Normal
    ldrh r1, [r1, 0xE8] ; Get the current quest number
    ldr r0, =0x02111EAC
    ldrb r0, [r0, r1]
    tst r0, 0x01 ; Check if we've registered this quest
    ldreq r0, =0xFFFF
    beq @@Normal
    bl @ConvertQuestToRewardTex
    mov r0, r1
    cmp r0, 0x5B
    blt @@Normal
    cmp r0, 0x5C
    bgt @@Normal ; We want to do a special refresh on AP items...
    add r1, r4, 0x200
    ldr r0, = @RamFlag_LastQuest
    ldrh r2, [r0] ; Check the last quest we processed
    ldrh r1, [r1, 0xE8]
    cmp r1, r2
    beq @@APItem_Normal
    strh r1, [r0]
    popne r1,r2
    b 0x020357C8 ; If the Current Quest is NOT equal to the last one, force a redraw if it's an AP item...
 @@APItem_Normal:
    mov r0, 0x5B
@@Normal:
    pop r1,r2
    cmp r0, r2
    b 0x020357C0 ; Check and render the description as we normally would...


;Switches text for quest description/reward based on holding X
@RamFlag_LastKnownQuest:
.db 0x00
.align 4
@SwitchQuestText:
    push r0
    ldr r0, =0x020FC48D
    ldrb r0, [r0] ; Get the current HELD input
    ands r0, r0, 0x04 ; Check if holding X
    bne @@SwitchText
    ldr r0, =@RamFlag_LastKnownQuest
    push r1
    mov r1, 0
    strb r1, [r0]
    pop r1
@@NormalText:
    pop r0
    bx lr
@@SwitchText:
    push r1
    ldr r0, = @RamFlag_LastKnownQuest
    ldrb r1, [r0]
    cmp r1, r8
    strb r8, [r0]
    bne @@ReloadText
@@Unreload:
    pop r1
    sub r1, r1, 0x600
    cmp r1, 0x4C
    addlt r1, r1, 0x600
    blt @@NormalText
    cmp r1, 0x70
    addgt r1, r1, 0x600
    bgt @@NormalText ; We only want to switch the description, not any other text
    sub r1, r1, 0x4C ; Convert the quest to an ID number
    push lr
    bl @ConvertQuestToRewardTex
    pop lr
    b @@NormalText
@@ReloadText:
    ldr r0, =0x02110F00
    ldr r0, [r0, 0x158]
    add r0, r0, 0x200
    mov r1, 0
    strh r1, [r0, 0x92]
    b @@Unreload

;;;;;;;;;;;;;;;;;;;;;;;;;;;
@QuestInstructions:
    .db 0x01, 0x00
    .db 0xED, 0x1A, 0x00, 0x21, 0x43, 0x43, 0x45, 0x50, 0x54, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF
    .db 0xFF, 0xEF, 0x1A, 0x00, 0x33, 0x48, 0x4F, 0x57, 0x00, 0x52, 0x45, 0x57, 0x41, 0x52, 0x44
    .db 0xEA
.align 4

@ConvertQuestToRewardTex:
    ;r1 - Quest ID
    push r0, r2, lr
    ldr r0, =0x020DFD40 ; Quest data table
    mov r2, r1, lsl 4
    ldrh r0, [r0, r2]
    ands r1, r0, 0xFF ; Set the ID in r1
    mov r0, r0, lsr 8 ; Set the TYPE in r0
    bl 0x021E4288 ; Get the Item's name ID
    mov r1, r0
    pop r0, r2, lr
    bx lr

; For quest ID r1, load the quest's Unused3 into the Item Override Pointer
@LoadQuestRewardPointer:
    push r0, r1
    ldr r0, =0x020DFD40 ; Quest data table
    mov r1, r1, lsl 4
    add r0, r0, r1
    ldr r0, [r0, 0x0C] ; Get the pointer
    ldr r1, =@ApItemNamePtr
    str r0, [r1]
    pop r0, r1
    bx lr
.pool

;;;;;;;;;;;;;;;;;;;;;;
; Check if the APItemName pointer is 0. If it's not use, that instead.
@ApItemNamePtr:
    .dw 0x00000000
@RenderAPItemName:
    push r1
    mov r1, r0
    ldr r0, = @ApItemNamePtr
    ldr r0, [r0]
    cmp r0, 0
    beq @@DrawNormalName
    push r2
    ldr r2, =@ApItemNamePtr
    mov r1, 0
    str r1, [r2]
    pop r2
    pop r1
    bx lr
@@DrawNormalName:
    mov r0, r1
    pop r1
    b 0x02008D80
    

@SwapQuestToAPText:
    sub r13, r13, 0x1C
    push r1,lr
    push r2
    ldr r2, = 0x7FFF
    cmp r1, r2 ; If we're in the the accept text
    pop r2
    beq @@GetQuest_Menu
    cmp r0, 0x5B
    blt @@End
    cmp r0, 0x5C
    bgt @@End ; We want to check to make sure that it's actually the text for an AP item...
    ldr r1, = 0x020357D0
    cmp r1, r14 ; We're in the Guide routine
    beq @@GetAPName_InGuide
@@GetQuest_Menu:
    mov r1, r8
@@GetQuest:
    bl @LoadQuestRewardPointer
@@End:
    pop r1, lr
    b 0x0203F348
@@GetAPName_InGuide:
    add r1, r4, 0x200
    ldrh r1, [r1, 0xE8]
    b @@GetQuest
    

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@SkipCharSelect:
; Skip the Character screen if we haven't beaten the game yet
    ldrb r0, [r6, 0x11]
    ands r0, r0, 0x40 ; Check the beaten flag
    bne 0x022D7D28
    b 0x022D7CE0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Have endgame quests check the Underground Passage instead of Nest of Evil's quest
@Quests_CheckNestUnlock:
    push lr
    bl @CheckPortraitClearCount
    pop lr
    ldr r1, =@OptionFlag_NestPortraits
    ldrb r1, [r1]
    cmp r0, r1
    blt 0x0203F954 ; Skip the quest
    b 0x0203F8C0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Triggers the Item Log and Quest Unlocks for arbitrary item id in r0
@UnlockAdditionalInfo:
    push r0-r5, lr
    mov r5, r0
    bl 0x021E40CC ; Register the item in the Log
    bl 0x0203FC24 ; Check if this item unlocked a Quest
    mvn r1, 0
    cmp r0, r1
    beq @@End
    bl 0x0203FA74
    mov r0, 0x3C
    bl 0x0204D6B0 ; Play the sound
@@End:
    pop r0-r5, lr
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;;;;
; Clears the memory used for the elevator room to prevent softlocks on reload
@ResetElevatorMemory:
    push lr
    push r0-r2
    bl 0x02007970 ; Load the overlay
    mov r0, 0
    ldr r1, =0x020F7020 ; Used for the invisible door walls in the elevator room
    ldr r2, =0x1AF
    bl 0x0209E570 ; Clear memory
    pop r0-r2
    pop lr
    bx lr
;;;;;;;;;;;;;;;;;;;;
; Makes sure not to check owl for Great Sage if it's excluded
@CheckExcludedOwl:
    push lr
    cmp r0, 0x28 ; Owl morph
    bne @@CheckAsNormal
    ldr r0, =@OptionFlag_ExcludeOwl
    ldrb r0, [r0]
    cmp r0, 1
    moveq r0, 1
    beq @@SkipCheck
    mov r0, r4
@@CheckAsNormal:
    bl 0x02215BBC
@@SkipCheck:
    pop lr
    bx lr
;;;;;;;;;;;;;;;;;;;;;
; Loads specific graphics for Relics instead of all being Cubes
;b @ 021E37F0
@RelicGFX:
    .dh 0x017C ; Lizard Tail
    .dh 0x017D ; Stone of Flight
    .dh 0x017E ; Griffon Wing
    .dh 0x0048 ; Strength Glove
    .dh 0x0178 ; Spinning Art
    .dh 0x0178 ; Martial Art
    .dh 0x0179 ; Critical Art
    .dh 0x017A ; Whip Skill
    .dh 0x017A ; Whip Skill
    .dh 0x0141 ; Book of Spirits
@LoadBespokeRelicGraphics:
    cmp r5, 0x62
    blt 0x021E38BC ; These are the actual Cubes, they can use normal gfx
    sub r0, r5, 0x62
    mov r0, r0, lsl 1
    ldr r1, =@RelicGFX
    ldrh r0, [r1, r0]
    b 0x021E38D0
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Check for custom items separately from normal items
@CheckCustomInventory:
    cmp r0, 2 ; We only want to run this from the Consumable inventory. consumables are always 2 here
    bne @@NormalItemCheck
    cmp r4, 0x60 ; Item IDs 0-5F are for normal consumables
    blt @@NormalItemCheck
    sub r0, r4, 0x60
    mov r1, 0x8
    bl 0x020BD93C ; Divide the CustomID by 8
    push r2
    ldr r2, =@BossKeys ; Start of custom item data?
    ldrb r0, [r2, r0]
    mov r2, 1
    mov r1, r2, lsl r1
    ands r0, r0, r1
    movne r0, 1 ; Pretend the owned count is 1 in this case
    pop r2
    b 0x0203E6C4
@@NormalItemCheck:
    bl 0x021E45A4
    b 0x0203E6C4
;;;;;;;;;
@CustomItemData:
    @BossKeyData:
        .dh 0x0150 ; Item ID num
        .dh 0x014A ; Icon
        .dw 0 ; Price
        .db 0x04 ; Set it as a key item
        .db 0x00
        .dh 0x0000
.align 4
; Redirect the game to loading our Custom item pointers if necessary
@GetCustomItemDataPointers:
    cmp r1, 0x60 ; Custom item range
    blt 0x021E46F4
    ; If I need to define items other than boss keys, set the pointer here
    ldr r2, =@BossKeyData ; All Boss Keys should have the same data, so we do this to save on space
    b 0x021E474C
;;;;;;;;;;;;;;;;;
@TexIDBase equ 0x749
@DescriptionIDBase equ @TexIDBase + 16
;Key list is Behemoth, Keremet, Stella, Death, Sisters, Dracula, Dullahan, Astarte, Legion, Dagon, werewolf, mummy, medusa, creature, Doppelganger, *maybe*.
;Doppelganger key; A key that unlocks the deepest chambers of the Nest of Evil.
; Tells the game to load expanded text ID values if we can tell it's a Custom item
@ExpandItemNameIds:
    cmp r1, 0x60 ; Is this a Custom item?
    blt 0x021E42C8
    sub r1, r1, 0x60
    ldr r0, =@TexIDBase
    add r0, r0, r1
    bx lr

; Converts item descriptions to custom IDs
@ExpandItemDescriptionIDs:
    cmp r1, 0x60 ; Custom item range
    blt 0x021E41FC
    sub r1, r1, 0x60
    ldr r0, = @DescriptionIDBase
    add r0, r0, r1
    bx lr

; Converts the item type/id into its new global id
@ExpandItemGlobalIDs:
    cmp r1, 0x60
    blt 0x021E4798
    ldr r0, =0x151 ; Global custom ID base
    sub r1, r1, 0x60
    add r0, r0, r1
    bx lr


;;;;;;;;;;;;;;;;;;
; Redirect the game into getting expanded text pointers from IDs
@LoadExpandedTextPointers_Menu:
    ldr r1, = 0x7FFF
    cmp r0, r1
    beq 0x02008D84
    ldr r1, =@TexIDBase
    cmp r0, r1
    ldrlt r1, =0x7FFF
    blt 0x02008D84 ; Return if this is normal text
    push lr
    sub r0, r0, r1
    mov r1, r0
    bl @GetExpandedTextPointer
    pop lr
    bx lr
;;;;;;;;;;;;;;
@ExpandedTextPointers:
    .dw @EntranceBossKey
    .dw @StairwayBossKey
    .dw @TowerKey1
    .dw @TowerKey2
    .dw @KeepKey
    .dw @ThroneKey
    .dw @CityHazeKey
    .dw @SandyGraveKey
    .dw @NationFoolsKey
    .dw @ForestofDoomKey
    .dw @ThirteenStretKey
    .dw @ForgottenCityKey
    .dw @BurntParadiseKey
    .dw @DarkAcademyKey
    .dw @DoppelgangerKey
    .dw @ReturnGem

    .dw @EntranceKeyDescription
    .dw @StairwayKeyDescription
    .dw @TowerKeyDescription
    .dw @DeathKeyDescription
    .dw @KeepKeyDescription
    .dw @ThroneKeyDescription
    .dw @CityKeyDescription
    .dw @SandyKeyDescription
    .dw @FoolsKeyDescription
    .dw @ForestKeyDescription
    .dw @StreetKeyDescription
    .dw @ForgottenKeyDescription
    .dw @BurntKeyDescription
    .dw @AcademyKeyDescription
    .dw @DoppelKeyDescription
    .dw @ReturnGemDescription
@BossDoorPointers:
    .dw @EntranceDoor
    .dw @StairwayDoor
    .dw @TowerDoor1
    .dw @TowerDoor2
    .dw @KeepDoor
    .dw @ThroneDoor
    .dw @CityDoor
    .dw @SandyDoor
    .dw @NationDoor
    .dw @ForestDoor
    .dw @StreetDoor
    .dw @ForgottenDoor
    .dw @BurntDoor
    .dw @AcademyDoor
    .dw @DoppelDoor

@CustomItemNames:
    @EntranceBossKey:
        .db 0x01, 0x00, 0x23, 0x4F, 0x4C, 0x4F, 0x53, 0x53, 0x45, 0x55, 0x4D, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Colosseum Key
    @StairwayBossKey:
        .db 0x01, 0x00, 0x23, 0x41, 0x56, 0x45, 0x52, 0x4E, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Cavern Key
    @TowerKey1:
        .db 0x01, 0x00, 0x34, 0x4F, 0x57, 0x45, 0x52, 0x00, 0x22, 0x41, 0x53, 0x45, 0x00, 0x2B, 0x45, 0x59 ; Tower base key
        .db 0xEA
    @TowerKey2:
        .db 0x01, 0x00, 0x23, 0x4C, 0x4F, 0x43, 0x4B, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Clock Key
    @KeepKey:
        .db 0x01, 0x00, 0x27, 0x41, 0x4C, 0x4C, 0x45, 0x52, 0x59, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Gallery Key
    @ThroneKey:
        .db 0x01, 0x00, 0x34, 0x48, 0x52, 0x4F, 0x4E, 0x45, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Throne Key
    @CityHazeKey:
        .db 0x01, 0x00, 0x23, 0x49, 0x54, 0x59, 0x00, 0x2B, 0x45, 0x59, 0xEA ; City Key
    @SandyGraveKey:
        .db 0x01, 0x00, 0x33, 0x41, 0x4E, 0x44, 0x59, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Sandy Key
    @NationFoolsKey:
        .db 0x01, 0x00, 0x23, 0x49, 0x52, 0x43, 0x55, 0x53, 0x00, 0x21, 0x52, 0x45, 0x4E, 0x41, 0x00, 0x2B ; Circus Arena Key
        .db 0x45, 0x59, 0xEA
    @ForestofDoomKey:
        .db 0x01, 0x00, 0x26, 0x4F, 0x52, 0x45, 0x53, 0x54, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Forest Key
    @ThirteenStretKey:
        .db 0x01, 0x00, 0x33, 0x54, 0x52, 0x45, 0x45, 0x54, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Street Key
    @ForgottenCityKey:
        .db 0x01, 0x00, 0x26, 0x4F, 0x52, 0x47, 0x4F, 0x54, 0x54, 0x45, 0x4E, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Forgotten Key
    @BurntParadiseKey:
        .db 0x01, 0x00, 0x22, 0x55, 0x52, 0x4E, 0x54, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Burnt Key
    @DarkAcademyKey:
        .db 0x01, 0x00, 0x21, 0x43, 0x41, 0x44, 0x45, 0x4D, 0x59, 0x00, 0x2B, 0x45, 0x59, 0xEA
    @DoppelgangerKey:
        .db 0x01, 0x00, 0x2E, 0x45, 0x53, 0x54, 0x00, 0x2B, 0x45, 0x59, 0xEA ; Nest Key
    @ReturnGem:
        .db 0x01, 0x00, 0x32, 0x45, 0x54, 0x55, 0x52, 0x4E, 0x00, 0x27, 0x45, 0x4D, 0xEA ; Return Gem
@CustomItemDescriptions:
    @EntranceKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the arena within the Entrance.
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x41, 0x52, 0x45, 0x4E, 0x41
        .db 0x00, 0x57, 0x49, 0x54, 0x48, 0x49, 0x4E, 0xE6, 0x54, 0x48, 0x45, 0x00, 0x25, 0x4E
        .db 0x54, 0x52, 0x41, 0x4E, 0x43, 0x45, 0x0E, 0xEA
    @StairwayKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the alchemic lab
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x41, 0x4C, 0x43, 0x48, 0x45 ; beneath the Great Stairway.
        .db 0x4D, 0x49, 0x43, 0x00, 0x4C, 0x41, 0x42, 0xE6, 0x42, 0x45, 0x4E, 0x45, 0x41, 0x54
        .db 0x48, 0x00, 0x54, 0x48, 0x45, 0x00, 0x27, 0x52, 0x45, 0x41, 0x54, 0x00, 0x33, 0x54
        .db 0x41, 0x49, 0x52, 0x57, 0x41, 0x59, 0x0E, 0xEA
    @TowerKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the chamber beneath the Tower of Death
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x43, 0x48, 0x41, 0x4D, 0x42
        .db 0x45, 0x52, 0xE6, 0x42, 0x45, 0x4E, 0x45, 0x41, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x34, 0x4F, 0x57, 0x45, 0x52, 0x00, 0x4F, 0x46, 0x00, 0x24, 0x45, 0x41, 0x54
        .db 0x48, 0x0E, 0xEA
    @DeathKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the doors to the great clock atop the Tower of Death.
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x53
        .db 0x00, 0x54, 0x4F, 0x00, 0x54, 0x48, 0x45, 0xE6, 0x47, 0x52, 0x45, 0x41, 0x54, 0x00
        .db 0x43, 0x4C, 0x4F, 0x43, 0x4B, 0x00, 0x41, 0x54, 0x4F, 0x50, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x34, 0x4F, 0x57, 0x45, 0x52, 0x00, 0x4F, 0x46, 0x00, 0x24, 0x45, 0x41, 0x54
        .db 0x48, 0x0E, 0xEA
    @KeepKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x53, 0x54, 0x41, 0x49, 0x4E, 0x45, 0x44, 0x00, 0x4B, 0x45 ; A stained key that opens the door to the chamber leading to Brauner's gallery.
        .db 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F, 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54
        .db 0x48, 0x45, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x54, 0x4F, 0xE6, 0x54, 0x48, 0x45
        .db 0x00, 0x43, 0x48, 0x41, 0x4D, 0x42, 0x45, 0x52, 0x00, 0x4C, 0x45, 0x41, 0x44, 0x49
        .db 0x4E, 0x47, 0x00, 0x54, 0x4F, 0x00, 0x22, 0x52, 0x41, 0x55, 0x4E, 0x45, 0x52, 0x07
        .db 0x53, 0x00, 0x47, 0x41, 0x4C, 0x4C, 0x45, 0x52, 0x59, 0x0E, 0xEA
    @ThroneKeyDescription:
        .db 0x01, 0x00, 0x21, 0x4E, 0x00, 0x4F, 0x52, 0x4E, 0x41, 0x54, 0x45, 0x00, 0x4B, 0x45 ; An ornate key that opens the way to the throne room
        .db 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F, 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54
        .db 0x48, 0x45, 0x00, 0x57, 0x41, 0x59, 0xE6, 0x54, 0x4F, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x34, 0x48, 0x52, 0x4F, 0x4E, 0x45, 0x00, 0x32, 0x4F, 0x4F, 0x4D, 0x0E, 0xEA
    @CityKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F, 0x50 ; A key that opens the boss chamber in the City of Haze
        .db 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x42, 0x4F, 0x53, 0x53, 0x00, 0x43
        .db 0x48, 0x41, 0x4D, 0x42, 0x45, 0x52, 0xE6, 0x49, 0x4E, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x23, 0x49, 0x54, 0x59, 0x00, 0x4F, 0x46, 0x00, 0x28, 0x41, 0x5A, 0x45, 0x0E, 0xEA
    @SandyKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the upper chamber of the Sandy Grave pyramid
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x55, 0x50, 0x50, 0x45, 0x52
        .db 0x00, 0x43, 0x48, 0x41, 0x4D, 0x42, 0x45, 0x52, 0xE6, 0x4F, 0x46, 0x00, 0x54, 0x48
        .db 0x45, 0x00, 0x33, 0x41, 0x4E, 0x44, 0x59, 0x00, 0x27, 0x52, 0x41, 0x56, 0x45, 0x00
        .db 0x50, 0x59, 0x52, 0x41, 0x4D, 0x49, 0x44, 0x0E, 0xEA
    @FoolsKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x4F, 0x00, 0x54, 0x48, 0x45 ; A key to the central arena in the Nation of Fools
        .db 0x00, 0x43, 0x45, 0x4E, 0x54, 0x52, 0x41, 0x4C, 0x00, 0x41, 0x52, 0x45, 0x4E, 0x41
        .db 0xE6, 0x49, 0x4E, 0x00, 0x54, 0x48, 0x45, 0x00, 0x2E, 0x41, 0x54, 0x49, 0x4F, 0x4E
        .db 0x00, 0x4F, 0x46, 0x00, 0x26, 0x4F, 0x4F, 0x4C, 0x53, 0x0E, 0xEA
    @ForestKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the boss chamber in the Forest of Doom
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x42, 0x4F, 0x53, 0x53, 0x00
        .db 0x43, 0x48, 0x41, 0x4D, 0x42, 0x45, 0x52, 0xE6, 0x49, 0x4E, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x26, 0x4F, 0x52, 0x45, 0x53, 0x54, 0x00, 0x4F, 0x46, 0x00, 0x24, 0x4F, 0x4F
        .db 0x4D, 0x0E, 0xEA
    @StreetKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the boss chamber of 13th Street
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x42, 0x4F, 0x53, 0x53, 0x00
        .db 0x43, 0x48, 0x41, 0x4D, 0x42, 0x45, 0x52, 0xE6, 0x4F, 0x46, 0x00, 0x11, 0x13, 0x54
        .db 0x48, 0x00, 0x33, 0x54, 0x52, 0x45, 0x45, 0x54, 0x0E, 0xEA
    @ForgottenKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the central chamber in the forgotten city
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x43, 0x45, 0x4E, 0x54, 0x52
        .db 0x41, 0x4C, 0x00, 0x43, 0x48, 0x41, 0x4D, 0x42, 0x45, 0x52, 0xE6, 0x49, 0x4E, 0x00
        .db 0x54, 0x48, 0x45, 0x00, 0x26, 0x4F, 0x52, 0x47, 0x4F, 0x54, 0x54, 0x45, 0x4E, 0x00
        .db 0x23, 0x49, 0x54, 0x59, 0x0E, 0xEA
    @BurntKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x53, 0x4F, 0x4F, 0x54, 0x0D, 0x53, 0x54, 0x41, 0x49, 0x4E ; A soot-stained key that opens the bottom chamber in the Burnt Paradise
        .db 0x45, 0x44, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F, 0x50
        .db 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0xE6, 0x42, 0x4F, 0x54, 0x54, 0x4F, 0x4D
        .db 0x00, 0x43, 0x48, 0x41, 0x4D, 0x42, 0x45, 0x52, 0x00, 0x49, 0x4E, 0x00, 0x54, 0x48
        .db 0x45, 0x00, 0x22, 0x55, 0x52, 0x4E, 0x54, 0x00, 0x30, 0x41, 0x52, 0x41, 0x44, 0x49
        .db 0x53, 0x45, 0x0E, 0xEA
    @AcademyKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x4F ; A key that opens the western lab in the Dark Academy
        .db 0x50, 0x45, 0x4E, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x57, 0x45, 0x53, 0x54, 0x45
        .db 0x52, 0x4E, 0x00, 0x4C, 0x41, 0x42, 0xE6, 0x49, 0x4E, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x24, 0x41, 0x52, 0x4B, 0x00, 0x21, 0x43, 0x41, 0x44, 0x45, 0x4D, 0x59, 0x0E, 0xEA
    @DoppelKeyDescription:
        .db 0x01, 0x00, 0x21, 0x00, 0x4B, 0x45, 0x59, 0x00, 0x54, 0x48, 0x41, 0x54, 0x00, 0x55, 0x4E, 0x4C ; A key that unlocks the deepest passage in the Nest of Evil
        .db 0x4F, 0x43, 0x4B, 0x53, 0x00, 0x54, 0x48, 0x45, 0x00, 0x44, 0x45, 0x45, 0x50, 0x45, 0x53, 0x54
        .db 0x00, 0x50, 0x41, 0x53, 0x53, 0x41, 0x47, 0x45, 0x00, 0x49, 0x4E, 0xE6, 0x54, 0x48, 0x45, 0x00
        .db 0x2E, 0x45, 0x53, 0x54, 0x00, 0x4F, 0x46, 0x00, 0x25, 0x56, 0x49, 0x4C, 0x0E, 0xEA
    @ReturnGemDescription:
        .db 0x01, 0x00, 0x21, 0x4E, 0x00, 0x45, 0x4E, 0x43, 0x48, 0x41, 0x4E, 0x54, 0x45, 0x44
        .db 0x00, 0x47, 0x45, 0x4D, 0x53, 0x54, 0x4F, 0x4E, 0x45, 0x00, 0x54, 0x48, 0x41, 0x54
        .db 0x00, 0x43, 0x41, 0x4E, 0x00, 0x52, 0x45, 0x54, 0x55, 0x52, 0x4E, 0xE6, 0x59, 0x4F
        .db 0x55, 0x00, 0x54, 0x4F, 0x00, 0x41, 0x00, 0x50, 0x4F, 0x52, 0x54, 0x52, 0x41, 0x49
        .db 0x54, 0x07, 0x53, 0x00, 0x45, 0x4E, 0x54, 0x52, 0x41, 0x4E, 0x43, 0x45, 0x00, 0x49, 0x4E
        .db 0x00, 0x41, 0x4E, 0x00, 0x49, 0x4E, 0x53, 0x54, 0x41, 0x4E, 0x54, 0x0E, 0xEA
@BossDoorText:
    @EntranceDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x23, 0x4F, 0x4C, 0x4F, 0x53, 0x53, 0x45, 0x55, 0x4D, 0x00, 0x2B, 0x45, 0x59, 0x0E
        .db 0xEA
    @StairwayDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x23, 0x41, 0x56, 0x45, 0x52, 0x4E, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @TowerDoor1:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x34, 0x4F, 0x57, 0x45, 0x52, 0x00, 0x22, 0x41, 0x53, 0x45, 0x00, 0x2B, 0x45, 0x59
        .db 0x0E, 0xEA
    @TowerDoor2:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x23, 0x4C, 0x4F, 0x43, 0x4B, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @KeepDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53, 0x00
        .db 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45, 0x41
        .db 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45, 0x00
        .db 0x27, 0x41, 0x4C, 0x4C, 0x45, 0x52, 0x59, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @ThroneDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x34, 0x48, 0x52, 0x4F, 0x4E, 0x45, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @CityDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x23, 0x49, 0x54, 0x59, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @SandyDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x33, 0x41, 0x4E, 0x44, 0x59, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @NationDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x23, 0x49, 0x52, 0x43, 0x55, 0x53, 0x00, 0x21, 0x52, 0x45, 0x4E, 0x41, 0x00
        .db 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @ForestDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x26, 0x4F, 0x52, 0x45, 0x53, 0x54, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @StreetDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x33, 0x54, 0x52, 0x45, 0x45, 0x54, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @ForgottenDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x26, 0x4F, 0x52, 0x47, 0x4F, 0x54, 0x54, 0x45, 0x4E, 0x00, 0x2B, 0x45, 0x59
        .db 0x0E, 0xEA
    @BurntDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x22, 0x55, 0x52, 0x4E, 0x54, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @AcademyDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x21, 0x43, 0x41, 0x44, 0x45, 0x4D, 0x59, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA
    @DoppelDoor:
        .db 0x01, 0x00, 0x34, 0x48, 0x49, 0x53, 0x00, 0x44, 0x4F, 0x4F, 0x52, 0x00, 0x49, 0x53
        .db 0x00, 0x4C, 0x4F, 0x43, 0x4B, 0x45, 0x44, 0x00, 0x41, 0x4E, 0x44, 0x00, 0x53, 0x45
        .db 0x41, 0x4C, 0x45, 0x44, 0xE6, 0x00, 0x57, 0x49, 0x54, 0x48, 0x00, 0x54, 0x48, 0x45
        .db 0x00, 0x2E, 0x45, 0x53, 0x54, 0x00, 0x2B, 0x45, 0x59, 0x0E, 0xEA

.align 4
@GetExpandedTextPointer:
    ldr r0, =@ExpandedTextPointers
    mov r1, r1, lsl 2
    ldr r0, [r0, r1]
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
@GetExtendedGlobalItemName:
    cmp r1, 0x150
    blt 0x0204FF1C
    sub r1, r1, 0x150
    ldr r0, =@TexIDBase
    add r0, r0, r1
    b 0x0204FF1C
;;;;;;;;;;;;;;;;;;;;;;
; Always return 1 for custom items, so the items menu doesn't show 0 for them
@ItemCount_CustomItems:
    cmp r0, 2 ; Only check customs for consumables
    bne 0x021E45A4 
    cmp r1, 0x60
    blt 0x021E45A4 ; Only check Customs
    mov r0, 1 ; Spoof this value to say we always have 1
    bx lr
;;;;;;;;;;;;;;;;;;;
; Modification of the GetItemName branch for type 1.
; Displays money names for Item Type 1
@GetMoneyName:
    ldr r0, =0x4E7
    add r0, r0, r1
    bx lr
;;;;;;;;;;;;;;;;;;;;;;;;;;
; Boss door handler to lock doors based on VarB's high byte
@BossKeyList:
    .db 0x02, 0x04, 0x0D, 0x10, 0x0E, 0x11, 0x01, 0x07, 0x05, 0x06, 0x08, 0x0A, 0x0B, 0x09, 0x19
.align 4

@LockBossDoors:
    ldrb r0, [r4, 4]
    cmp r0, 0x11 ; Dracula door
    beq @@CheckDracDoor
@@DracDoorConPass: ; After all of that, we still want to check for the Throne Key.
    ldrb r0, [r4, 6] ; Check the door's VarB
    cmp r0, 0
    beq 0x02071A18
    push r1-r3
    ldrb r0, [r4, 4]
    mov r1, 0
    ldr r2, =@BossKeyList
@@CheckNextLock:
    ldrb r3, [r2, r1]
    cmp r3, r0
    beq @@LockedDoor
    cmp r1, 0x0E ; We've exhausted the lock list
    popeq r1-r3
    beq 0x02071A18 ; Go back to opening as normal
    add r1, r1, 1
    b @@CheckNextLock
@@LockedDoor:
    mov r0, r1
    mov r3, r0
    mov r1, 1
    lsl r1, r1, r0 ; Shift to get the bit of the Key ID
    ldr r0, =@BossKeys
    ldrh r0, [r0]
    ands r0, r0, r1 ; And the bit and the owned keys
    bne @@KeyOwned
    ldrb r0, [r4, 0x0F]
    cmp r0, 0
    bne @@SkipPopupDisplay
    mov r0, 1
    strb r0, [r4, 0x0F] ; Set this so we don't display the popup again


    ldr r0, = ((@BossDoorPointers - @ExpandedTextPointers) / 4 + @TexIDBase)
    add r0, r0, r3
    push lr
    bl 0x02050544
    pop lr
    @@SkipPopupDisplay:
    mov r1, 0
    strb r1, [r5, 0x0D] ; Reset the door state so that it goes back to being unopened
    pop r1-r3
    b 0x02071E24
    @@KeyOwned:
    pop r1-r3
    b 0x02071A18
@@CheckDracDoor:
    ldr r0, =@OptionFlag_DraculaGoal
    ldrb r0, [r0]
    cmp r0, 0
    beq @@SkipPopupDisplay ; We want this to always fail on Brauner goal
    push lr
    bl @CheckPortraitClearCount
    pop lr
    ldr r1, =@OptionFlag_DraculaPortraits
    ldrb r1, [r1]
    cmp r0, r1
    blt @@SkipPopupDisplay  ; If we haven't cleared enough portraits, close the door

    ldr r0, =@OptionFlag_DraculaRequirements
    ldrb r0,[r0]
    ands r0,r0, @OptionFlag_BraunerRequired
    beq @@SkipBraunerCheck ; If Brauner is not set as required, we can just skip this
    ldr r0, =0x021119DC
    ldr r0,[r0] ; Get the boss death flags
    ands r0, r0, 0x8000 ; Check Brauner's death flag
    beq @@SkipPopupDisplay ; If Brauner is required but not defeated, lock the door
@@SkipBraunerCheck:
    ldr r0, =@OptionFlag_DraculaRequirements
    ldrb r0,[r0]
    ands r0,r0, @OptionFlag_NestRequired
    beq @@DracDoorConPass
    ldr r0, = 0x02111BC5
    ldrb r0,[r0]
    ands r0,r0,0x20 ; This is the pickup flag for the final item in Nest of Evil. All of its flags are otherwise temporary, so this is the closest we can get to a clear check
    beq @@SkipPopupDisplay ; If Nest if required but not cleared, block
    b @@DracDoorConPass



;;;;;;;;;;;;;;;
@StoreLockedDoorFlag:
    strb r3, [r6, 4]
    mov r3, r3, lsr 8
    strb r3, [r6, 6]
    bx lr
;;;;;;;;;;;;;;;;
; Adds an item for the Return Gem to warp to portrait starts
@PortraitStartingRooms:
    .db 0xFF
    .db 0x1A
    .db 0x07
    .db 0x00
    .db 0x00
    .db 0x21
    .db 0x20
    .db 0x00
    .db 0x06
    .db 0x00
.align 4
@AddReturnGem:
    cmp r4, 0x45
    beq 0x0203A23C
    cmp r4, 0x6F ; ID used for the gem
    bne 0x0203A320
    ldr r0, = 0x02111785
    ldrb r0, [r0] ; Load the ID number of the current area
    cmp r0, 0
    beq 0x0203A320 ; Ignore this if we're in Dracula's castle
    ldr r1, =0x020CA580
    ldr r1, [r1]
    add r1, r1, 0x1B000
    ldr r1, [r1, 0x4DC]
    ands r1, r1, 0x80000007
    bne 0x0203A270 ; Don't use gem if unsafe

    ldr r1, =@PortraitStartingRooms
    ldrb r2, [r1, r0]
    cmp r0, 8
    moveq r1, 1 ; Dark academy is in sector 1
    movne r1, 0
    mov r3, 0x80
    mov r5, 0xA0
    b 0x0203A29C
;;;;;;;;;;;;;;
; This might be a data overflow from the greater item IDs?
@ReloadQuestStates:
    push lr
    mov r0, 1
    bl 0x0203F620
    mov r0, 1
    pop lr
    bx lr
;;;;;;;;;;;;;;;;
; Skip logging expanded items
@LogNormalItem:
    cmp r0, 0x150
    bgt 0x021E4108 ; Skip if it's an Expanded ID
    bl 0x021E4148 ; Log it
    b 0x021E40D8
;;;;;;;;;;;;;;;;;;
; Automatically reports skills as Mastered if mastery is disabled
@AutoMasterSkill:
    push r0-r2,lr
    mov r1, r4
    mov r0, 0x08
    bl 0x021E45A4 ; Check if we own this item or not
    cmp r0, 0
    pop r0-r2,lr
    beq @@WeaponNotMastered ; NEVER count as mastered if we don't actually own the item
    ldrh r1, [r1, r2] ; Get the required SP for this
    cmp r1, 0
    beq @@MasterWeapon
    b 0x02214C60
@@WeaponNotMastered:
    mov r0, 0
    b 0x02214C94 ; Force weapon to report as unmastered
@@MasterWeapon:
    mov r0, 1
    b 0x02214C94










.pool

.org @APItemNames
    .fill 0x15E0


.endarea
.close