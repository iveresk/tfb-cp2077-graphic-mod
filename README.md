# TFB Observer for Cyberpunk 2077

Record a local timing trace while you play Cyberpunk 2077. Use a single hotkey to capture a drive, a fight, or a walk through the city, then open the recording in a spreadsheet.

This standalone Cyber Engine Tweaks mod records update intervals. It leaves graphics settings, game saves, and NPC behavior untouched. Once Cyber Engine Tweaks is installed, the recorder runs entirely inside the game. You don't need to start a separate application.

## Installation

1. Install [Cyber Engine Tweaks](https://github.com/maximegmd/CyberEngineTweaks) for your PC version of Cyberpunk 2077.
2. Download this repository using **Code → Download ZIP** and extract it.
3. Copy the [`TFB.Observer.Public`](TFB.Observer.Public) folder into `bin/x64/plugins/cyber_engine_tweaks/mods/` inside your game directory.

The installed script should be at `bin/x64/plugins/cyber_engine_tweaks/mods/TFB.Observer.Public/init.lua`.

## Record a session

1. Launch the game and open the Cyber Engine Tweaks overlay.
2. In **Bindings**, assign an unused key to **TFB Observer - Toggle recording**.
3. Close the overlay, load a save, and press the key to start recording. The Cyber Engine Tweaks console logs `Recording to` followed by the file name.
4. Press the same key again to stop. Look for `Saved` and the matching file name before opening the CSV.

## Find and read a recording

Open the `TFB.Observer.Public` folder you installed. Each session gets a file named `capture-YYYYMMDD-HHMMSS-N.csv`. The date and time mark the start of the recording. The final number keeps recordings separate if they start in the same second.

The CSV has one column, `update_seconds`. Each row gives the time in seconds between game updates as reported by Cyber Engine Tweaks. A larger value means a longer gap between updates. Displayed frame rates can differ from the game’s update rate.

## Troubleshooting

| What you see | What to do |
| --- | --- |
| The recording key has no effect | Open the Cyber Engine Tweaks console and look for `[TFB Observer] Ready.` Check the installation path and the key assigned in **Bindings**. |
| `Load a save before recording.` | Wait until you can control your character, then press the key again. |
| `Could not start recording.` | Check that your account can write files in the installed mod folder. |
| `The file may be incomplete` | Recording has stopped. Check available disk space and folder permissions, then start a new recording. Keep the partial file separate. |

## Privacy and removal

Recordings stay on your computer. The mod sends no data over the network and captures no video or audio.

To uninstall, close the game, move any recordings you want to keep, and remove the `TFB.Observer.Public` folder.

## License

[GNU Affero General Public License v3.0](LICENSE)
