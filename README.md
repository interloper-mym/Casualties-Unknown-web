# Casualties: Unknown, web port

Project and finished build for running **Casualties: Unknown** (v1.1.0) in a browser as a single HTML file.

Casualties: Unknown is made by **Orsoniks**. This is an unofficial fan port by mym, Phaaze Games ([Discord](https://discord.gg/gnndNWXZtC)).

**Keep this repository private.** It holds the whole game: art, sound, scenes and recovered game code, all belonging to Orsoniks. Do not share it or make it public without their permission.

To play, download `CasualtiesUnknown.html` (Git LFS) and open it in a browser.

## What is here

| File | What it does |
|---|---|
| `CasualtiesUnknown.html` | The finished game, one file |
| `Assets/`, `Packages/`, `ProjectSettings/` | The Unity project |
| `Assets/Editor/WebBuild.cs` | Unity WebGL build settings and build command |
| `Assets/Plugins/WebGL/WebPort.jslib` | Browser side: saving, file download and upload, clipboard, watermark |
| `Assets/Scripts/Assembly-CSharp/WebPort.cs` | Browser versions of desktop-only calls |
| `Assets/Scripts/Assembly-CSharp/WebPortFiles.cs` | Save anywhere, save to file, load from file, season button |
| `tools/template.html` | The page that unpacks and starts the game |
| `tools/pack.py` | Packs a finished WebGL build into one HTML file |
| `tools/build.sh` | Builds with Unity, then packs (Windows, Git Bash) |

## How it was built

1. The Unity project was recovered from an installed copy of the game with AssetRipper.
2. These files were added to that project.
3. Small edits were made to the game's own scripts so that they call this code.
4. `tools/build.sh` built the project with Unity 2022.3.31f1 and its WebGL module, and wrote `CasualtiesUnknown.html`.

The finished page needs a current browser with WebGL 2.
