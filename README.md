# Casualties: Unknown, in your browser

An unofficial web port of **Casualties: Unknown** (v1.1.0) by **Orsoniks**. The whole game is in one HTML file: nothing to install, and no server needed.
> **Content warning:** the game contains depictions of violence, self harm and general misery. Some content may affect photosensitive players.

![The title screen of the web port](docs/title.jpg)

## Play

1. Open [`CasualtiesUnknown.html`](CasualtiesUnknown.html) and click **Download raw file** (415 MB).
2. Open the downloaded file in a current desktop browser. It is tested in Microsoft Edge; Chrome and Firefox should work too.

"Download ZIP" may give you only a small placeholder for this file, because it is stored with Git LFS. Use the download button on the file itself, or clone with Git LFS installed.

You need a computer with a mouse, a keyboard and WebGL 2. If the game does not start, turn on hardware acceleration in your browser settings.

## Controls

| Key | Action |
|---|---|
| A / D | Move left and right |
| W / S | Up and down |
| Space | Jump |
| Left mouse | Attack |
| Right mouse | Use an item |
| Q | Switch hands |
| T | Throw |
| C | Craft |
| Tab | Inventory |
| R | Health view |
| X | Ragdoll |
| 1 / 2 / 3 | Game speed |
| Esc | Pause and save |

These are the default keys. See Settings → Controls for the rest.

## Added in this port

- **Save anywhere** from the pause menu, without ending the run
- **Save to file** and **load from file**, to back up a run or move it to another computer
- **Season button** on the title screen: Auto, Normal, Halloween or Holidays
- **Cheat code** on the title screen: ↑ ↑ ↓ ↓ ← → ← → B A unlocks every character

Saves are kept in your browser. Clearing the browser's site data deletes them, so download the runs you care about.

Pages opened straight from Google Drive or Dropbox on a Chromebook get no browser storage. Saves then last only as long as the tab, so save to a file before closing it.

## Build it yourself

You need Windows, Git Bash, Python 3 and Unity 2022.3.31f1 with the WebGL module.

```bash
tools/build.sh
```

This builds the Unity project and packs it into `CasualtiesUnknown.html`, in the folder above the project. The Unity project was recovered from the PC version with AssetRipper.

| Path | What it is |
|---|---|
| `Assets/`, `Packages/`, `ProjectSettings/` | The Unity project |
| `Assets/Scripts/Assembly-CSharp/WebPort*.cs` | Browser saves, files and season button |
| `Assets/Plugins/WebGL/WebPort.jslib` | The browser side of the same |
| `tools/` | The web page, packer and build script |

## Credits

- **Orsoniks**: Casualties: Unknown. The game, its art, sound and code belong to them. If you like it, support the original.
- **mym, Phaaze Games**: web port. [Discord](https://discord.gg/gnndNWXZtC)

This is a fan project. It is not made or endorsed by Orsoniks.
