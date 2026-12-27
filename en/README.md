# FACS – FLYers Adventure Construction Set (English)

![FLYers Adventure Construction Set](../logo.png)

FACS is an editor for text adventures on the Atari 800 XE, 130 XE and Ataris with 320 KB of memory. You build the game from rooms, items and conditions, test it right in the editor and export it as an `.xex` file that runs on a real Atari or in an emulator.

**Open it on a computer or a phone: [flyerscze.github.io/FACS/en](https://flyerscze.github.io/FACS/en/)**

For offline use, just download `en/index.html` and open it in a browser. The logo and the engine are inside the file, nothing else is needed.

The editor keeps your game in the browser as you work. When you close it and open it again in the same browser, the game will still be there. Still, make backups to a file (see Saving and game management).

Czech version: [flyerscze.github.io/FACS](https://flyerscze.github.io/FACS/)

## What's new

News by date, newest first. Open a date to see all versions from that day.

<details markdown="1">
<summary>27 December 2026</summary>

- **ver. 1.16 (CZ 1.179):** XEX 320 KB export for an Atari with expanded memory; while loading the game finds the banks itself (Compy Shop, Rambo and bigger expansions); the message after export shows the size of the texts.
- **ver. 1.15 (CZ 1.178):** fix: Load now loads the same file even when chosen twice in a row.
- **ver. 1.14 (CZ 1.177):** Death and Win in a room have conditions and their own text; fix: after the second death or win items did not return to their places.
- **ver. 1.13 (CZ 1.176):** the TAKEN and DROPPED messages use the name of the current state (BURNING TORCH), a countdown started at the beginning of the game takes a move with the first command, the MADS export includes characters and countdowns.
- **ver. 1.12 (CZ 1.175):** Dark rooms, light from items (see [Rooms and exits](#rooms-and-exits)).
- **ver. 1.11 (CZ 1.174):** the What's new chapter in the in-editor guide is highlighted in red.
- **ver. 1.10 (CZ 1.173):** the What's new chapter in the guide.
- **ver. 1.09 (CZ 1.172):** the [Characters](#characters) tab (STANDING HERE line, a character in several rooms, moving characters), the [Countdowns and move counting](#countdowns-and-move-counting) tab (a limited number of moves once started, the MOVES command, the number of moves at the end of the game), the engine in two parts with more room for new features.
- **ver. 1.08 (CZ 1.171):** TALK understands TALK WITH PARROT and other name forms and repeats the full name, the Repeat option for codes and passwords, the MADS export covers the new features.
- **ver. 1.07 (CZ 1.170):** the Talk tab: TALK GUARD or TALK TO GUARD (see [Command actions](#command-actions-and-item-moves)).
- **ver. 1.06 (CZ 1.169):** the [Codes and passwords](#codes-and-passwords) tab: ENTER CODE 2741 and SAY SESAME, death on a wrong answer.
- **ver. 1.05 (CZ 1.168):** Win in a room (see [Rooms and exits](#rooms-and-exits)).
- **ver. 1.04 (CZ 1.167):** death on an exit when its condition fails.
- **ver. 1.03 (CZ 1.166):** Death in a room, a new game starts after the game ends.

</details>

<details markdown="1">
<summary>12 December 2026</summary>

- **ver. 1.02:** the test game understands English directions only.
- **ver. 1.01:** flags for switching between the Czech and English version.
- **ver. 1.00:** the first English version of FACS (editor, engine and guide); both versions in one file FACS.html.

</details>

## Contents

1. [What's new](#whats-new)
2. [The program](#the-program)
3. [Saving and game management](#saving-and-game-management)
4. [Adventure settings and title screen](#adventure-settings-and-title-screen)
5. [Rooms and exits](#rooms-and-exits)
6. [Items](#items)
7. [Characters](#characters)
8. [Conditions (flags)](#conditions-flags)
9. [Command actions and item moves](#command-actions-and-item-moves)
10. [Codes and passwords](#codes-and-passwords)
11. [Countdowns and move counting](#countdowns-and-move-counting)
12. [Command list and your own words](#command-list-and-your-own-words)
13. [Testing and XEX export](#testing-and-xex-export)
14. [How the game looks on the Atari](#how-the-game-looks-on-the-atari)
15. [Example: the locked door](#example-the-locked-door)
16. [Tips](#tips)
17. [Files in the repository](#files-in-the-repository)

## The program

At the top is the **Adventure title**. Saved and exported files are named after it.

Below it are three blue drop-down menus: **Adventure settings**, **Saving and game management** and **Title screen**.

Under the line are the tabs where you build the game: **Rooms, Items, Characters, Conditions**, the commands **Take, Drop, Use, Open, Close, Give, Talk**, then **Codes and passwords**, **Countdowns**, **Command list** and finally **Play**.

<img src="../docs/img/en/01_main.png" alt="Top of the editor" width="380">

## Saving and game management

Everything about files is in the blue menu **Saving and game management**.

<img src="../docs/img/en/02_saving.png" alt="Saving and game management menu" width="380">

| Button | What it does |
| --- | --- |
| Save | Downloads the whole game as a JSON file. This is your backup. |
| Load | Opens a previously saved JSON file and restores the game from it. |
| Import | Opens a box for JSON as text: you can show the game, copy it or paste it from text. Handy on a phone, where files are harder to move. |
| XEX | Exports the game for the Atari 800 XE (64 KB). |
| XEX 130XE | Exports the game for the Atari 130 XE. The texts go into the extra memory banks, so a much longer game fits. |
| XEX 320 KB | Exports the game for an Atari with a 320 KB or larger memory expansion. The texts go into up to 16 banks (about 220 KB of text). |
| Export | Opens the tab with source code for the MADS assembler and the project JSON to copy. |

Back up with **Save** after every bigger piece of work. Browser storage can be wiped (by clearing browser data), a JSON file cannot.

## Adventure settings and title screen

**Adventure settings** apply to the whole game:

- **Show room names:** when ticked, the game prints the room name above its description. Untick it if you want the description only.
- **Maximum number of items in the inventory:** 0 means no limit. When the limit is reached, the game answers TAKE with "YOU CAN'T CARRY ANY MORE." Item moves into the inventory do not check the limit.
- **Character set:** a font file (exactly 1024 bytes). The editor keeps it and uses it in the adventure. Remove takes you back to the Atari font.

The colours are fixed: black background and white text.

The **Title screen** appears after the game starts and waits for a key press. Filling in a single field is enough to switch the title screen on.

| Field | Note |
| --- | --- |
| Scroller at the top | Max. 70 characters. "FLYers Text Engine (c)2026 fly.atari.org" is added after your text automatically. The scroller keeps running during the game. |
| Title (3 lines) | Centred on the screen. |
| Authors and date (6 lines) | Centred. |
| Free lines (7 lines) | Centred, max. 40 characters each. |

An empty line shows as a gap in the game, so you can use it to lay out the text.

## Rooms and exits

In the **Rooms** tab, **+ Room** adds a room and **Start room** chooses where the game begins.

Every room has:

- **ID (no spaces):** a short code, e.g. `01` or `cellar`. Exits and items refer to the room by it.
- **Name:** printed in the game above the description (if Show room names is on).
- **Room description (basic description):** the text the player sees on entering the room or typing LOOK.
- **+ Another description:** a different room text that applies only under certain conditions. When its conditions are met, it replaces the basic description. The last description in the list whose conditions are met wins. Another description can also have **Item moves** (e.g. a crate appears once the light is on).
- **Death:** the player dies on entering the room. Ticking it opens a panel with **death conditions** (+ Condition, all must hold) and a **death text**. Death happens only when the conditions hold, e.g. "does not carry MASK" in a gas cave; otherwise the room behaves normally. Without conditions it happens right on entering. The game prints the room description, an empty line, the death text (if filled in) with an empty line, GAME OVER, the number of moves and PRESS A KEY. After a key press a new game starts from the beginning: the player is in the start room, items are back in place and conditions are reset.
- **Win:** the player wins on entering the room. The panel has **win conditions** (e.g. "carries TREASURE") and a **win text** with the congratulation. The win happens only when the conditions hold; without conditions right on entering. The game prints the room description, an empty line, the win text with an empty line, YOU WIN!, the number of moves and PRESS A KEY, and a new game starts. Death and Win exclude each other: ticking one unticks the other.

  <img src="../docs/img/en/14_win.png" alt="Win with the TREASURE condition and a win text" width="380">

- **Dark:** the room is dark and without light the player sees nothing. Ticking it opens a panel:
  - **Description in the dark:** what the game prints instead of the description, e.g. "IT IS DARK, YOU FEEL DAMP AIR.". If you leave it empty, it prints IT IS DARK HERE.
  - **Show in the dark:** Description, Standing here, You see, Exits. Whatever you leave unticked is not printed in the dark. For example only Exits: the player sees the dark text and the exits.
  - **Removes the dark:** with **+ Item** you add an item that gives light and choose its state next to it. For example TORCH in state "1: BURNING TORCH" lights only when it burns; "any state" always lights. Any one item from the list is enough, when the player carries it or it lies in the room. A new dark room takes the items from the previous dark room.
  - In the dark without You see ticked nothing can be taken: the game answers YOU FIND NOTHING IN THE DARK. Leaving the room always works. With light the room is printed normally.

  <img src="../docs/img/en/13_dark.png" alt="Dark room: description in the dark, what to show and the torch that removes the dark" width="380">

The **Exits** are north, south, east, west, up and down. For each exit you set:

- **Target:** the room the exit leads to.
- **Exit conditions:** the way is open only when they are met (e.g. an unlocked door).
- **Message when the way is closed:** what the game prints when the conditions are not met, e.g. "THE DOOR IS LOCKED!".
- **Death (on an exit):** when ticked and the exit conditions are not met, the message is shown as a death: an empty line, GAME OVER and PRESS A KEY, then a new game starts. Without it the player just stays where he is. Handy for "YOU FELL INTO A PIT IN THE DARK." when the player has no lamp.

<img src="../docs/img/en/03_room.png" alt="Room with a north exit and a condition" width="380">

## Items

The **Items** tab has two kinds of items:

- **Portable** (key, lamp, coin): the player can take it, drop it and give it.
- **Fixed** (door, chest, statue): it stays in the room and can only be examined, used, opened and closed.

For an item you fill in:

- **Flag:** the item's starting state, set when the game starts. The recommended form is three letters of the name and a number, e.g. `key0`. While it is missing, the field glows red.
- **Name (as typed in the game):** the word the player types, e.g. KEY.
- **Description:** what the game prints on EXAMINE.
- **Location:** where the item is at the start: in a room, with the player (INV), or nowhere. An item that is "nowhere" can appear later through a move.

**More descriptions (Examine)** are other EXAMINE texts that apply only under certain conditions. The last description whose conditions are met wins. A description can set **Resulting conditions** and have **Item moves** (you examine the chest and find a compass).

**Another item state** changes the item's name and description by a flag. Example: KEY with flag `key1` turns into BROKEN KEY. The last state whose flag is set wins.

<img src="../docs/img/en/04_item.png" alt="Fixed item DOOR with another state" width="380">

In the game, items in a room are listed as "YOU SEE: …", an empty room as "YOU SEE: NOTHING." The inventory is listed as "YOU CARRY: …".

## Characters

In the **Characters** tab, **+ Character** adds a character: a guard, an innkeeper, a cat. In the game a character is shown on its own line **STANDING HERE:** above YOU SEE. When there is no character in the room, the STANDING HERE line is not shown.

| Field | Meaning |
| --- | --- |
| Flag | The character's starting state, the same as for an item. |
| Name | The word the player types, e.g. GUARD. |
| Description | What the game prints on EXAMINE. |
| Location | Tick the rooms where the character is. |
| Moving character | A fixed character stands in all ticked rooms at once. A moving character is always in one of them and appears at random in another one after every move of the player. |

<img src="../docs/img/en/11_characters.png" alt="Moving character CAT in the Characters tab" width="380">

You can talk to a character (Talk tab), examine it and use an item on it. It cannot be taken, the game answers YOU CAN'T TAKE THAT. A move to "nowhere" (e.g. in a Talk action) makes the character leave for good.

```
STREET
A NARROW STREET.

EXITS: EAST, WEST
STANDING HERE: GUARD, CAT.
YOU SEE: NOTHING.
```

## Conditions (flags)

A flag is a switch the game remembers: it is either set or not. Flags let the game know that a door is unlocked, a lamp is lit or a key is broken.

- **Where a flag comes from:** at the start (an item's flag, e.g. `key0`), or when an action or another description that has it in **Resulting conditions** is carried out.
- **Where a flag is checked:** in the conditions of actions, descriptions and exits. All conditions must be met at once.
- **Flags of one item exclude each other:** when `key1` is set, `key0` is cleared automatically. That is how an item switches to a new state.

The **Conditions** tab shows all flags in the game and where they are used. You can also add your own flag that belongs to no item (e.g. `light`).

Tip: name flags by item and state (`doo0` locked, `doo1` unlocked). Then it is clear in the menus what they mean.

## Command actions and item moves

The **Take, Drop, Use, Open, Close, Give and Talk** tabs decide what happens when the player uses a command on an item. Actions are grouped by item. Take, Drop and Give list portable items only.

**Talk** works like Give, but you choose a character instead of an item. A character is a fixed or a portable item (a guard, a parrot). The player types `TALK GUARD` or `TALK TO GUARD`. When the character has no action, the game answers YOU GET NO ANSWER. When the character is neither in the room nor carried, it answers THERE IS NOBODY LIKE THAT HERE., and without a name WHO SHALL I TALK TO? The game skips the word TO or WITH, tries the name without its last one or two letters and finally by its first 4 letters, so GUARDS finds GUARD. Just watch out for characters whose names start with the same 4 letters.

Every action has:

| Field | Meaning |
| --- | --- |
| Item | What the player uses the command on. |
| Must be carried | The action applies only when the player has the item in the inventory. |
| Combine with another item | For USE X ON Y, e.g. the key on the door. |
| Where used | Only in a certain room, or anywhere. |
| Action conditions | Flags that must be set. |
| Action text | What the game prints. |
| Resulting conditions | Flags the action sets. |
| Item moves | Items the action moves: into the inventory, into a room, or nowhere. |

<img src="../docs/img/en/05_action.png" alt="Action in the Use tab: key on the door" width="380">

**Order of actions:** actions are read from the bottom, so the lower one in the list wins. Put an action with a condition below an action without one.

**Item moves** are in actions and in the extra descriptions of items and rooms. Pick the item from the list or type its name. Only an item that is currently nowhere is moved into the inventory or a room, so a reward appears only once. An item can disappear (nowhere) from anywhere.

## Codes and passwords

In the **Codes and passwords** tab you set a code or a password and the game checks whether the player typed it right. A code is entered with `ENTER CODE 2741` (a safe, a lock, a hatch), a password with `SAY SESAME` (a guard, a riddle, a magic word). The shorter `ENTER 2741` works too.

**+ Code or password** adds a new card. Its heading shows the name and the correct answer.

| Field | Meaning |
| --- | --- |
| Name | Only for you, e.g. "Hatch code". It is not shown in the game. |
| Type | Code (ENTER CODE) or Password (SAY). ENTER CODE checks codes only, SAY checks passwords only. |
| Correct answer | Digits and letters, a password can have several words. |
| Where it works | The room where the code works, or anywhere. |
| Conditions | Same as in actions. Until they are met, the correct answer counts as wrong, but it never kills. |
| Text when it is right | What the game prints. Empty = CORRECT. |
| Text when it is wrong | Empty = WRONG CODE., for a password THAT IS NOT THE RIGHT PASSWORD. |
| Death on a wrong answer | A wrong answer kills the player: the text, an empty line, GAME OVER and a new game. |
| Repeat | The code or password reacts every time and is never solved. Handy for funny answers that should repeat. |
| Resulting conditions | Flags the correct answer sets (same as in actions). |
| Item moves | Items the correct answer moves (same as in actions). |

<img src="../docs/img/en/10_codes.png" alt="Codes and passwords tab with the Hatch code card open" width="380">

How codes behave in the game:

- Case and extra spaces do not matter. The answer must be complete, it is not shortened to 3 letters.
- A solved code does not react again and does not kill: the game answers YOU HAVE ALREADY DONE THAT. After a new game it is unsolved again. The exception is a code or password with Repeat ticked.
- Several codes in one room: all unsolved ones of that type are checked. When none fits, the wrong text and death of the one lowest in the list apply.
- When there is no code in the room, the game answers THERE IS NOWHERE TO ENTER A CODE HERE., for a password NOBODY ANSWERED YOU.
- A command without an answer: WHAT CODE?, for a password WHAT SHALL I SAY?
- The whole command must fit on the line (24 characters). When the answer is too long, the editor warns you in red on the card.

Flags from codes and passwords also show in the **Conditions** tab.

## Countdowns and move counting

The game counts moves. A move is every command the game understands. The game shows the number of moves at the end of the game (under GAME OVER or YOU WIN!) and any time on the **MOVES** command. A new game counts from zero again.

In the **Countdowns** tab, **+ Countdown** sets that from a certain moment the player has only a limited number of moves. For example he uses a detonator and has 3 moves to run to a shelter.

| Field | Meaning |
| --- | --- |
| Name | Only for you, e.g. "Bomb". |
| Start flag | The countdown starts as soon as this flag is set (by an action, a code, a password, talking or a description). |
| Number of moves | How many moves the player has from then on (1 to 254). |
| Stop conditions | When they are met, the countdown ends with no effect, e.g. m:03 = the player reached room 03. |
| Text when it runs out | What the game prints when the moves run out. |
| Death when it runs out | The player dies: the text, an empty line, GAME OVER, the number of moves and a new game. |
| Resulting condition | Without death this flag is set when it runs out (e.g. a candle burns out and it gets dark). |
| Report the moves left | On the last moves the game prints MOVES LEFT: 3, 2, 1. |

<img src="../docs/img/en/12_countdowns.png" alt="Countdown Bomb in the Countdowns tab" width="380">

A countdown running from the start of the game: set its start flag as set at the start in the Conditions tab. The countdown then runs from the start: the player's first command already takes a move.

## Command list and your own words

The **Command list** tab shows every command the game understands. Each one is a drop-down: the heading shows the main form, the built-in short forms in brackets and the number of words you added.

| Command | Built-in forms |
| --- | --- |
| NORTH, SOUTH, EAST, WEST, UP, DOWN | N, S, E, W, U, D |
| LOOK | L |
| INVENTORY | I, INV |
| TAKE | GET |
| DROP, USE, OPEN, CLOSE, GIVE | |
| EXAMINE | X |
| HELP | |
| ENTER CODE | ENTER |
| SAY | |
| TALK | |
| MOVES | |

When you open a command, you get five "another word" fields. Type one word in each, e.g. `HAND` and `OFFER` for GIVE, or `WAIT` for LOOK. Such a word does exactly the same as the main command.

- Words can be shortened to their beginning, at least 3 letters: `EXA KEY` means EXAMINE KEY.
- Built-in words win when shortening.
- When a word belongs to another command or contains anything other than letters, the editor marks it red and leaves it out of the game.

<img src="../docs/img/en/06_commands.png" alt="Command list with added words" width="380">

## Testing and XEX export

The **Play** tab runs the game right in the editor (Test game). You type commands as on the Atari and see at once whether actions, conditions and moves work. Test the game here after every change.

**Play again from the start** puts the test game back to the start; it does not delete your adventure. The first click turns it into "Really start again?" and only the second click restarts the game.

<img src="../docs/img/en/07_play.png" alt="Play tab with the example game" width="380">

When the game is finished:

1. Open the **Saving and game management** menu.
2. Click **XEX** (Atari 800 XE), **XEX 130XE** if the game is long, or **XEX 320 KB** if it does not fit even into the 130 XE.
3. Run the downloaded `.xex` file on the Atari or in an emulator (Altirra, Atari800, an emulator on your phone). In an emulator it is opened as a binary file or program.

For the 130 XE and 320 KB the message after export also shows how many KB of texts the game has and in how many banks.

**XEX 320 KB:** a game for an Atari with expanded memory. While loading it finds out which expansion the computer has: Compy Shop, Rambo or a bigger one (576 KB, 1 MB, Ultimate 1MB). If there is too little memory, it prints THIS GAME NEEDS 320 KB OF MEMORY. A small game exported as 320 KB also runs on a plain 130 XE if it fits into its 4 banks. The file is large (16 KB per bank), so run it from an ATR image, SIO2SD or in an emulator. In Atari800 choose 320XE (Compy Shop) or Rambo, in Altirra a 320 KB memory expansion.

The **Export** tab (in the Saving and game management menu) shows the result of the export: the file size, warnings about small things (e.g. a moved item that is not in the game), or "XEX failed" with the reason, e.g. a scroller that is too long.

## How the game looks on the Atari

The screen is divided from top to bottom like this:

1. **Scroller:** the running text from the title screen. It keeps going round, even during the game.
2. An empty line.
3. **Text window (25 lines):** new text is added at the bottom and older text moves up.
4. An empty line.
5. **Command line:** `ENTER COMMAND:` and the cursor. 24 characters fit.

<img src="../docs/img/en/08_atari_title.png" alt="Title screen on the Atari" width="380"> <img src="../docs/img/en/09_atari_game.png" alt="Game screen on the Atari" width="380">

A room looks like this:

```
CELLAR
YOU ARE IN A DAMP CELLAR.

EXITS: NORTH
YOU SEE: KEY, DOOR.

>TAKE KEY
```

When there are characters in the room, there is also a STANDING HERE: line with their names above YOU SEE.

After Return the game repeats the command in the text in its full form: the short `exa key` is printed as `>EXAMINE KEY` with the answer below it. An unknown command is repeated as typed and answered with "I DON'T UNDERSTAND."

## Example: the locked door

A small 5-minute game: the player takes the key, unlocks the door and goes north.

1. **Rooms:** add `01` Cellar and `02` Corridor. The start room is `01`.
2. **Exit:** in the Cellar set north, target `02`, exit condition `doo1` and the message "The door is locked!".
3. **Items:** a portable KEY in the Cellar (flag `key0`) and a fixed DOOR in the Cellar (flag `doo0`). For the door add Another item state: flag `doo1`, name OPEN DOOR.
4. **Action in Use:** item KEY, combine with DOOR, condition `doo0`, text "You unlocked the door.", resulting condition `doo1`.
5. **Play:** type `TAKE KEY`, `USE KEY ON DOOR` and `N`. The player ends up in the Corridor.

## Tips

- The game prints everything in capital letters; use plain letters without accents.
- Choose names that differ in the first 3 letters, so short forms (`KEY`, `DOO`) are unambiguous.
- Put an action with a condition lower in the list than an action without one.
- Test the game in the Play tab after every change and save a backup now and then (Save).

## Files in the repository

| File | Contents |
| --- | --- |
| `en/index.html` | English editor, including the assembled engine |
| `FACS.html` | Czech and English version in one file, switched by the flags |
| `en/README.md` | this guide |
| `engine/engine_en.asm` | source code of the English engine (6502) |
| `engine/asm6502.py` | a simple assembler used to build the engine |
| `docs/img/en/` | pictures for this guide |

© 2026 FLYers
