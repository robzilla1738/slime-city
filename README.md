# Slime City

Start at the crest of Russian Hill in a Veloce GT. Run a delivery down to the waterfront, ride a Powell line cable car, or leave the car behind and explore on foot. This is an original single-player game set in a condensed, fictional San Francisco.

[**Download the standalone game**](https://github.com/robzilla1738/slime-city/raw/refs/heads/main/index.html) · [Slime 0.0.8 compiler revision](https://github.com/robzilla1738/slime/tree/6f1e67f8d11bb0c5a80480a3040f16ef7cd1d991) · [Game source](src) · [Tests](tests/game.slime)

![The Powell cable car, hillside shops, wet pavement and the Veloce GT at sunset](screenshots/russian-hill.jpg)

## Play

Save `index.html` and open it in a desktop browser with WebGL 2 and hardware acceleration. The file includes the game, textures, fonts, shaders and audio synthesis. Sound starts with the first key or tap. For a stable local save location, run `python3 -m http.server 3000 --bind 127.0.0.1` in this directory and visit [localhost](http://127.0.0.1:3000/).

**First delivery.** Drive straight down the hill. Brake at the lime marker by Pier 39 Deli, press **F** to get out, then walk over to the right-hand storefront. Press **E** to go inside. Walk up to the counter and press **E** again to take the parcel. You have 105 seconds to reach June’s Mart. Deliver it for $850 and a shot at the 72-second coastal sprint.

**A shorter session.** Press **B** anywhere for the Breakwater challenge. The first shot starts a 45-second round. Five moving targets award points for hits, bullseyes and streaks. The range lends you the whole collection, pays $1 for every 10 points, and restores your street equipment when you leave. Press **Enter** after the round for another try or **B** to return.

| Control | In a vehicle | On foot |
| --- | --- | --- |
| W A S D | Throttle, brake or reverse, steer | Move and strafe |
| Shift / Space | Boost / handbrake | Sprint / fire |
| Mouse | Drag to look around | Left-click to fire, hold right to aim |
| Arrows | Drive and steer | Turn, look up and down in first person |
| C | Cycle chase, wide and hood views | Switch first and third person |
| F | Exit at low speed | Enter your car, hold to steal another, or leave a shop |
| E | Sell a stolen car at Sunset Auto | Enter, buy, take or deliver a parcel, board a stopped cable car |
| G | | Rob the register at a counter |
| Q | Look back | Cycle guns |
| 1–5 / R | | Select a weapon / reload |
| M / P | Map / pause and controls | Same |
| N / J | Cycle lighting / orbit downtown | Same outdoors |
| V / H / T | Mute / hide HUD / recover at Russian Hill | Same |
| I / B | Inspect weapons / pier challenge | Same |

Use a keyboard and mouse for all actions. Landscape touch controls cover movement, vehicles, commerce, combat and the range. In first person, click for relative mouse movement. Escape releases the pointer. In the **J** skyline view, drag or use left and right to orbit, use up and down for altitude, and press **J** to return. Street time stops while the skyline, map, inspection view or range is open.

| Pacific daylight | Rain at blue hour |
| --- | --- |
| ![Looking down Powell in daylight](screenshots/daylight.jpg) | ![Wet pavement, night windows and headlights](screenshots/rain.jpg) |

## Around town

The 48-block grid has 107 enterable shop addresses across eight business types. Branches reuse layouts, with a separate register and cooldown at each address. The four main destinations are marked on the map.

| Destination | What to do |
| --- | --- |
| D · Pier 39 Deli | Start the delivery or buy a meal during a run |
| A · Pacific Arms | Buy the next weapon with E or replenish owned ammunition for $95 with R |
| S · Sunset Auto | Go inside for a $180 respray or stop at the street marker to sell a stolen car |
| J · June’s Mart | Hand over the parcel or buy body armor |
| Caffe Roma / Bay Market | Buy coffee for 25 health or groceries for 85 health |
| Golden State | Change your jacket for $65 |
| Beacon Books | Buy a $25 parking guide to show parked cars on the map |

**Traffic and witnesses.** Pedestrians gather outside shops, wait at crossings, flee danger and report visible thefts. Hold **F** beside a stopped vehicle. Letting go or moving out of range cancels the attempt. An occupied car triggers an immediate report. A witness to a parked-car theft takes a moment to call. Break sight with patrols and wait for the stars to clear. With no active delivery or race, the route switches to Sunset Auto while you drive a stolen car. Stop at the marker and press **E** for $520. Returning to a car you already took requires a tap of **F**.

**Cable cars.** The orange marks on the map follow the two Powell cars. Walk up beside a stopped car, press **E** to board and **F** to leave at a stop. Look for the next one if the first has already left.

| Inside Bay Market | Evading a patrol |
| --- | --- |
| ![A shopkeeper and produce shelves at Bay Market](screenshots/market.jpg) | ![Taking a car across town after a witness reports the theft](screenshots/pursuit.jpg) |

## Pacific Arms

Press **I** to inspect any model. Drag or use the arrow keys to rotate it, select with **1–5**, and press **Space** to animate the action. The shop, first-person view, third-person view and inspector share the same procedurally built meshes.

| Key | Model | Capacity | Street price |
| --- | --- | --- | --- |
| 1 | Kestrel 9 pistol | 12 | Starting equipment |
| 2 | Bison 12 pump shotgun | 7 | $400 |
| 3 | Falcon R carbine | 30 | $650 |
| 4 | Overlook scoped rifle | 8 | $950 |
| 5 | Swift K compact automatic | 32 | $575 |

The shotgun loads one shell at a time and can interrupt a reload to fire. Hold right mouse for the rifle’s 4× sight. Recoil, recovery, reload time, sound and moving parts vary by weapon. Buildings, terrain and vehicles block shots.

| Kestrel 9 | Overlook |
| --- | --- |
| ![Serrated pistol slide and sculpted grip](screenshots/kestrel.jpg) | ![Scoped rifle with cutout stock and bipod](screenshots/overlook.jpg) |
| ![Compact automatic with a curved magazine](screenshots/swift.jpg) | ![Looking through the rifle sight on the pier](screenshots/scope.jpg) |

| At the Pacific Arms counter | Breakwater results |
| --- | --- |
| ![Shopkeeper with the five models on display](screenshots/pacific-arms.jpg) | ![Score, accuracy, best streak and cash earned](screenshots/breakwater.jpg) |

## Saves and scope

The browser stores cash, weapon ownership, selection, ammunition, completed runs, range best, weather and mute preference in `slime-city.profile` when local storage is available. Position, active missions, heat, vehicles, the parking guide and clothing reset on page load. Private browsing and local-file policies can limit saving.

This is a playable browser prototype. Its geography and streets are compressed. Bridges, headlands, boats and the distant skyline are scenery. Traffic, contact physics, crowd behavior and patrols use simplified simulations. Reflections and shadows are demanding on software renderers. Cycle **N** to dry golden hour to skip the reflection pass.

## What runs in Slime

| Source | Responsibility |
| --- | --- |
| [play](src/play.slime), [simulation](src/simulation.slime), [handling](src/handling.slime) | Input interpretation, cameras, driving, suspension, grip and skid marks |
| [civic](src/civic.slime), [market](src/market.slime), [jobs](src/jobs.slime), [profile](src/profile.slime) | Pedestrians, theft, witnesses, shops, combat, patrols, delivery, racing and save validation |
| [bay](src/bay.slime), [blocks](src/blocks.slime), [skyline](src/skyline.slime), [mesh](src/mesh.slime) | Terrain, architecture, bridges, waterfront and triangle generation |
| [garage](src/garage.slime), [transit](src/transit.slime), [actors](src/actors.slime) | Cars, cable cars, signals, articulated characters and interiors |
| [armory](src/armory.slime), [collection](src/collection.slime), [finish](src/finish.slime), [viewmodel](src/viewmodel.slime) | Five weapon meshes, moving parts, hand placement, cases and inspection |
| [light](src/light.slime) | Slime GPU stages, materials, projected shadows, weather, reflections and muzzle lighting |
| [breakwater](src/breakwater.slime), [range HUD](src/range_hud.slime) | Scoring, range targets, magnification, inspection and range displays |
| [hud](src/hud.slime), [interface](src/interface.slime), [print](src/print.slime) | Vector commands, touch layout, map, instruments and sign atlas |
| [sound](src/sound.slime), [pack](host/pack.slime) | PCM synthesis and the native standalone page packer |

The [browser adapter](host/page.html) is HTML, CSS and JavaScript. It loads WebAssembly, forwards raw input, submits WebGL buffers, executes Canvas commands, queues audio samples and stores a numeric profile. Gameplay, models, shaders, audio synthesis, UI logic, tests and the packer are written in Slime. Naga translates Slime-generated WGSL to GLSL ES at build time.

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
