# Filo Scripts fork of tr_minigames

Fork of [TR-Scripts67/tr_minigames](https://github.com/TR-Scripts67/tr_minigames) 1.2.1, set up for [Filo Vehicle Keys](https://filoscripts.com/docs). Distributed under the original GPL-3.0 license (see LICENSE). Requires the [Filo Scripts fork of tr_core](https://github.com/filo-studios/tr_core).

Changes from upstream:
- Hotwire: export `hotwire`. The key mapping is only registered when `key` is set, and the prompt only shows when `prompt` is not false. Config defaults: `key = false`, `prompt = false`.
- Lockpick: the key mapping is only registered when `key` is set. Config defaults: `key = false`, `prompt = false`, `target = false`, `item = 'lockpick'`.
- Lock ox_inventory while a minigame runs, so the hotbar keys (1-3) can't use items mid-game.

filo_vehiclekeys handles the input and prompts, and these resources run the minigames.
