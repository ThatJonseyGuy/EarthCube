# EarthCube

EarthCube 1.2 is a Minecraft Classic compatible client written in C, built on [ClassiCube](https://github.com/ClassiCube/ClassiCube). It adds new shader styles, extra chat commands and an Earth colour theme. Make sure to register at https://classichate.vincs.nl because it doesn't use ClassiCube services.

## Special thanks

A big thank you to **TheEarthGuy** for making the EarthCube source, and to **ThatJonseyGuy** for making the compiled Android version. 🌍

## Contents

- [Features](#features)
- [Commands](#commands)
- [Install on Android](#install-on-android)
- [Build it yourself](#build-it-yourself-termux)
- [Troubleshooting](#troubleshooting)
- [Credits and license](#credits-and-license)

## Features

- New shader styles, including map sun shadows and painted sky clouds (OpenGL ES 2 / GL2)
- Extra client commands for movement, visuals, world tools and fun
- Earth colour theme for the game and launcher
- Optional "third options" that add extra twists to some commands
- Survival 0.23a test


## Commands

Type them in chat as `/client <command>`.

### Movement

| Command | What it does |
| --- | --- |
| `fly [on/off] [pancake]` | Fly. `pancake` adds noclip |
| `noclip [on/off] [soap/brick]` | Noclip. `soap` slides, `brick` doesn't |
| `speed [0-50] [zoomies]` | Set speed. `zoomies` doubles it |
| `jumps [1-100] [frogsoup]` | Set max jumps. `frogsoup` adds full block step |
| `step [on/off]` | Walk up full blocks |
| `slide [on/off]` | Noclip sliding |
| `push [on/off]` | Pushback block placing |

### Visuals

| Command | What it does |
| --- | --- |
| `sky [hex] [lasagna]` | Sky colour. `lasagna` matches fog and clouds |
| `fog [hex]` | Fog colour |
| `clouds [hex]` | Cloud colour |
| `cloudheight [y]` | Cloud height |
| `cloudspeed [0-1000]` | Cloud speed |
| `horizon [y]` | Height of the outside water |
| `weather [sun/rain/snow]` | Weather, on your screen only |
| `day` / `night` / `sunset` | Change the time of day look |
| `fullbright` | No shadows |

### World and display

| Command | What it does |
| --- | --- |
| `pos` | Show your position |
| `respawn` / `setspawn` | Return to spawn, or set it |
| `waypoint [set/go]` | Save a spot and return to it |
| `mapsize` | Show map size |
| `reach [1-100]` | Block reach (needs ref mode online) |
| `fov [1-150]` | Field of view |
| `view [8-4096]` | View distance |
| `camera` | Cycle camera view |
| `hud [on/off]` | Show or hide the HUD |
| `names [on/off] [giant]` | Player names |
| `fps [vsync/30/60/120/144/none]` | FPS limit |
| `title [word]` | Change the window title |

### Sound, fun and other

| Command | What it does |
| --- | --- |
| `music [0-100]` / `sounds [0-100]` | Volume |
| `roll [sides]` / `coin` | Roll a die or flip a coin |
| `8ball` | Answer a question |
| `calc [a] [+ - x /] [b]` | Calculator |
| `clock` | Current time |
| `hax` | Show which hacks are on |
| `panic` | Turn ref, fly and noclip off |
| `earthmode [on/off]` | Earth colours |
| `thirdoption [on/off]` | Turn third options on or off |
| `about` | About EarthCube |

> **Warning:** `/client ref confirm` ignores server hack rules. You might get kicked or banned.

## Install on Android

1. Download the APK from this repository's **Releases** page.
2. Open it on your device.
3. Allow installs from your browser or file manager if asked.

## Build it yourself (Termux)

Run these one at a time.

```bash
pkg upgrade -y
```

```bash
pkg install -y x11-repo
```

```bash
pkg install -y clang openjdk-21 aapt d8 apksigner zip unzip curl git libglvnd-dev
```

```bash
git clone https://github.com/earth-droid/EarthCube
```

```bash
cd EarthCube
```

```bash
bash build-termux.sh
```

The APK is saved as `EarthCube.apk` in the project folder. To copy it to your Downloads folder:

```bash
termux-setup-storage
```

```bash
cp EarthCube.apk ~/storage/downloads/
```

## Troubleshooting

- **The build looks frozen:** compiling prints nothing while it works. Give it a few minutes.
- **`Unable to locate package zipalign`:** don't install it separately. Use the package line above.
- **An update won't install:** it was signed with a different key. Keep `~/earthcube.keystore` to reuse yours. Uninstalling the old app also works, but may delete its data.

## Credits and license

- **TheEarthGuy:** EarthCube source
- **ThatJonseyGuy:** compiled Android version
- **UnknownShadow200 and contributors:** ClassiCube, which EarthCube is built on

ClassiCube is under the BSD 3-Clause license. See [license.txt](license.txt) and [credits.txt](credits.txt).

EarthCube is not affiliated with or endorsed by ClassiCube, Mojang, Microsoft or Minecraft.

