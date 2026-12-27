# TFB Observer for Cyberpunk 2077

Record a local timing trace while you play Cyberpunk 2077. Use a single hotkey to capture a drive, a fight, or a walk through the city, then open the recording in a spreadsheet.

This standalone Cyber Engine Tweaks mod records update intervals. It leaves graphics settings, game saves, and NPC behavior untouched.

## Installation

1. Install [Cyber Engine Tweaks](https://github.com/maximegmd/CyberEngineTweaks) for your PC version of Cyberpunk 2077.
2. Download this repository using **Code → Download ZIP** and extract it.
3. Copy the [`TFB.Observer.Public`](TFB.Observer.Public) folder into `bin/x64/plugins/cyber_engine_tweaks/mods/` inside your game directory.

The installed script should be at `bin/x64/plugins/cyber_engine_tweaks/mods/TFB.Observer.Public/init.lua`.

## Record a session

1. Launch the game and open the Cyber Engine Tweaks overlay.
2. In **Bindings**, assign an unused key to **TFB Observer - Toggle recording**.
3. Close the overlay, load a save, and press the key to start recording.
4. Press the same key again to stop. The Cyber Engine Tweaks console shows the file name.

Each recording is a separate CSV file in the mod folder. The `update_seconds` column contains the time intervals reported by Cyber Engine Tweaks. Displayed frame rates can differ from the game’s update rate.

## Privacy and removal

Recordings stay on your computer. The mod sends no data over the network and captures no video or audio.

To uninstall, close the game, move any recordings you want to keep, and remove the `TFB.Observer.Public` folder.

## License

[GNU Affero General Public License v3.0](LICENSE)
