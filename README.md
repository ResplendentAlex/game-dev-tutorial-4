# Tutorial 8
## Apakah updated movement system beserta partikel lari meningkatkan kualitas game?
Ya, walaupun perubahannya minim, tetapi partikel yang ditambahkan kepada player membuatnya terlihat lebih hidup dan memberikan player feeling yang lebih memuaskan. Ini juga membantu player untuk menyadari bahwa karakter yang dikendalikannya sedang bergerak atau berlari dengan lebih intuitif.

## Penjelasan pemilihan spawn rate
Pemilihan spawn rate sebesar 1.5 detik untuk Shooting Mouse dilakukan untuk menjaga keseimbangan permainan (game balance). Durasi ini memberikan tantangan yang cukup bagi pemain tanpa membuatnya terasa tidak adil, sehingga pemain masih memiliki waktu reaksi yang cukup untuk melompat atau menghindar sebelum mouse berikutnya muncul.


# Tutorial 6 Changes Summary

## What Was Added

- Main menu flow and stage selection:
  - `scenes/MainMenu.tscn`
  - `scenes/StageSelect.tscn`
  - `scenes/LinkButton.gd`
  - `scenes/StageSelect.gd`
- Global game state and scene transition handler:
  - `scripts/Global.gd` (autoload singleton)
- Loading screen system:
  - `scenes/LoadingScreen.tscn`
  - `scenes/LoadingScreen.gd`
- Life counter UI:
  - `scenes/LifeCounter.tscn`
  - `scenes/Lives.gd`
- Additional font assets and import metadata in `assets/Fonts/`

## What Was Changed

- Project settings (`project.godot`):
  - Main scene changed from Level 1 to Main Menu.
  - Added autoload singleton:
    - `Global="*uid://dfp5ec0phrna3"`
- Gameplay transition scripts:
  - `scenes/AreaTrigger.gd`
  - `scenes/FallingFish.gd`
  - `scenes/LoseScreen.gd`
  - `scenes/WinScreen.gd`
- Level scenes:
  - `scenes/Level1.tscn` and `scenes/Level2.tscn` now include the life counter.
- Player tuning:
  - `scenes/Player.gd`: `jump_speed` changed from `-400` to `-800`.
  - `scenes/Player.tscn`: script path fixed to `res://scenes/Player.gd`.
- Win/Lose scene layout and buttons:
  - Updated to include `Quit to Main Menu` behavior.

## Transition Logic (Current Behavior)

### Global transition API

`Global.gd` provides:

- `lives` (starts at `3`)
- `pending_scene_path` (target scene remembered before opening loading screen)
- `transition_to_scene(scene_path)`

Special case in `transition_to_scene`:

- If `lives <= 0` and target is Lose Screen, transition happens immediately (no loading screen).

### Loading screen

`LoadingScreen.gd` does a fixed-time fake loading process:

- Duration: `3.0` seconds (`LOADING_DURATION`)
- Progress bar and label increase over time
- After 3 seconds, switches to `Global.pending_scene_path`

### Area trigger behavior

`AreaTrigger.gd` now handles multiple transition scenarios:

1. If player falls/respawns in the same level:
   - Decrease life
   - If lives remain, reload same level directly (no loading screen)
2. If life reaches zero:
   - Send player to Lose Screen via `Global.transition_to_scene`
   - Global then skips loading for Lose Screen if lives are zero
3. If transition is Level 2 -> Win Screen:
   - Direct scene change (no loading screen)
4. Other level-to-level transitions:
   - Use loading transition through `Global.transition_to_scene`

### Enemy hit behavior

`FallingFish.gd` now:

- Reduces `Global.lives` when touching player
- Sends player to Lose Screen only when life becomes zero
- Otherwise just removes the fish (`queue_free()`)

## UI and Flow Changes

### Main Menu

`MainMenu.tscn` now has:

- `New Game` button -> uses `LinkButton.gd` and loads Level 1 through loading flow
- `Stage Select` button -> direct move to Stage Select scene (no loading screen)

`LinkButton.gd` behavior:

- `_on_New_Game_pressed()`:
  - Calls `Global.transition_to_scene("res://scenes/<scene>.tscn")`
  - Resets lives to 3
- `_on_Stage_Select_pressed()`:
  - Direct `change_scene_to_file("res://scenes/StageSelect.tscn")`

### Stage Select

`StageSelect.gd`:

- Level 1 / Level 2 buttons reset lives to 3
- Entering selected level uses loading transition (`Global.transition_to_scene`)

### Win/Lose Screens

- Retry / Play Again starts Level 1 via loading transition
- Quit to Main Menu is direct (no loading screen)

## Life Counter System

- `Lives.gd` updates a label each frame:
  - `text = "Lives : " + str(Global.lives)`
- `LifeCounter.tscn` is instanced into:
  - `Level1.tscn`
  - `Level2.tscn`

## How These Changes Were Implemented

1. Added a global singleton (`Global.gd`) and registered it in `project.godot` so all scenes can access shared lives and transition methods.
2. Introduced a dedicated loading scene and used a pending target path (`pending_scene_path`) for transition handoff.
3. Reworked scene change call sites to use either:
   - Global loading transition, or
   - direct scene change for selected exceptions (menu-to-menu, same-level respawn, Level2->WinScreen, zero-life lose case).
4. Added a reusable life counter scene and instanced it in both levels.
5. Refactored win/lose UI scenes and scripts for retry/play-again plus quit-to-main-menu flow.
6. Adjusted player jump settings and fixed script path consistency for player scene.
7. Added custom fonts and Godot import metadata for UI styling support.
