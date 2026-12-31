# Casualties: Unknown, web port tools

Tools and code for running **Casualties: Unknown** (v1.1.0) in a browser as a single HTML file.

Casualties: Unknown is made by **Orsoniks**. This is an unofficial fan port by mym, Phaaze Games ([Discord](https://discord.gg/gnndNWXZtC)).

**The game is not in this repository.** It has no game art, sound, scenes or game code, so it does not run by itself. You need your own copy of the game.

## What is here

| File | What it does |
|---|---|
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
3. Small edits were made to the game's own scripts so that they call this code. Those edits are not included, because they contain game code. The files here do not compile without them.
4. `tools/build.sh` built the project with Unity 2022.3.31f1 and its WebGL module, and wrote `CasualtiesUnknown.html`.

The finished page needs a current browser with WebGL 2.
