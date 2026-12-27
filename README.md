# Slime City

Drive down Russian Hill at golden hour, pick up a package at the pier, then beat the clock across town. Slime City is a single-player 3D action game set in a fictional, condensed San Francisco waterfront. It runs in a browser and uses [Slime 0.0.8 in development](https://github.com/robzilla1738/slime/tree/6f1e67f8d11bb0c5a80480a3040f16ef7cd1d991).

![Driving from Russian Hill toward the Golden Gate at sunset](screenshots/russian-hill.jpg)

## Play

[Download the standalone page](https://github.com/robzilla1738/slime-city/raw/refs/heads/main/index.html) and open it in a desktop browser with WebGL 2 and hardware acceleration. All art, fonts, shaders, audio synthesis and game code are embedded. If your browser restricts local pages, serve this directory with `python3 -m http.server 3000 --bind 127.0.0.1` and open [localhost](http://127.0.0.1:3000/). Sound starts with your first key or tap.

**Your first run** starts in a Veloce GT. Drive straight downhill and brake before the lime marker. Stop, press **F**, walk around the car to the deli on the right and press **E**. Walk up to the counter and press **E** again. You have 105 seconds to get the parcel to June's Mart. A successful delivery unlocks the coastal sprint.

| Action | Driving | Walking |
| --- | --- | --- |
| Move | W / S to accelerate and brake or reverse, A / D to steer | WASD to move, left / right arrows to turn |
| Look | Drag to orbit, Q to look back, C to cycle cameras | Hold right mouse and drag to turn |
| Shift | Boost | Sprint |
| Space | Handbrake | Fire, or left-click |
| F | Exit when stopped | Enter a stopped car or leave a shop |
| E / G | | E to enter or transact, G to rob a register |
| Q / 1–3 / R | | Cycle, select or reload a weapon |
| M / P | City map / pause and controls | Same |
| V / H / T | Mute / hide HUD / recover at the start | Same |

Landscape touch controls are available. Keyboard and mouse provide the full set of actions.

| | |
| --- | --- |
| ![The coupe on a hill](screenshots/angle.jpg) | ![Walking toward the bay](screenshots/courier.jpg) |
| ![Inside the deli](screenshots/shop.jpg) | ![Waterfront and suspension bridge](screenshots/water.jpg) |

## Around town

* **Pier 39 Deli** starts deliveries and sells food for health. **June's Mart** accepts packages and sells body armor.
* **Pacific Arms** stocks a shotgun, a carbine and ammunition. The player starts with a pistol.
* **Sunset Auto** repaints the last car you drove. Parked and stopped traffic vehicles are driveable.
* Gunfire and robberies attract patrols. Break their line of sight and keep moving until the stars clear.

This is a playable prototype with 48 blocks, four enterable businesses and two repeatable jobs. The bridge, distant skyline and boats are scenery. Vehicle physics, pedestrian routines, collisions and police pursuit are simplified. Progress lasts for the current page session.

## What runs in Slime

| Source | Responsibility |
| --- | --- |
| [play](src/play.slime), [simulation](src/simulation.slime), [jobs](src/jobs.slime) | Input interpretation, cameras, traffic, driving, combat, pursuit, commerce and missions |
| [bay](src/bay.slime), [blocks](src/blocks.slime), [mesh](src/mesh.slime) | Terrain, street grid, facades, bridge cables, palms and triangle generation |
| [garage](src/garage.slime), [actors](src/actors.slime) | Vehicle body sections, moving wheels, articulated characters and shop interiors |
| [light](src/light.slime) | Slime GPU vertex and fragment stages, shadow projection, surface materials, environment reflections and water |
| [hud](src/hud.slime), [interface](src/interface.slime), [print](src/print.slime) | Vector display lists, touch layout, map, instruments and sign atlas |
| [sound](src/sound.slime) | PCM synthesis for engines, sirens, impacts, gunfire and notifications |
| [pack](host/pack.slime) | Native offline packer using C standard I/O |
| [game tests](tests/game.slime) | Input replay and simulation checks |

The [browser adapter](host/page.html) is HTML, CSS and JavaScript. It loads the WebAssembly module, forwards raw input, handles browser memory, submits WebGL buffers, executes Canvas commands and queues Web Audio samples. Game logic and shader source are in Slime. Naga translates the Slime-generated WGSL to GLSL ES at build time.

## Rebuild

The checked-in `index.html` needs no build step. For development, use GNU Make, a native linker, Clang and LLD with wasm32 support, a recent Rust toolchain and Naga CLI 24. The tested Linux build used Rust 1.101, Clang and LLD 19, and the Slime revision below. The upstream compiler is experimental. Its public 0.0.6 binary is older.

```sh
# From the root of this repository
git clone --branch codex/v0.0.8 https://github.com/robzilla1738/slime.git ../slime
git -C ../slime checkout 6f1e67f8d11bb0c5a80480a3040f16ef7cd1d991
cargo build --locked --manifest-path ../slime/Cargo.toml -p slime-cli
cargo install naga-cli --version 24.0.0 --locked
export PATH="$PWD/../slime/target/debug:$PATH"
slime --version
make -B
make test
```

The Makefile combines the Slime files into one compilation unit in `build/`. Only run the native packer with the trusted project template. It reads local files named by the template.

## Art and fonts

The surface textures in [assets](assets/) were AI-generated for this project. The screenshots are real WebGL frames from the game. The embedded fonts are Anton and Barlow SemiBold under the SIL Open Font License. See [Anton](assets/anton-OFL.txt) and [Barlow](assets/barlow-OFL.txt).
