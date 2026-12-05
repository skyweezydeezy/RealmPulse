# RealmPulse

RealmPulse adds a floating heartbeat badge with a color-changing latency light to World of Warcraft: Forever. It starts on the lower-left rim of the minimap. Left-click and drag it anywhere on screen. The addon remembers its position after you log out or reload the UI. Hover over it for World and Home latency. The light uses the World reading.

| Light | World latency |
| --- | --- |
| Green | Below 100 ms |
| Yellow | 100–199 ms |
| Red | 200 ms or higher |
| Gray | Reading unavailable |

The light displays the latest reading from WoW's built-in `GetNetStats()` API. WoW normally refreshes its latency averages about every 30 seconds.

[Download RealmPulse.zip](https://github.com/skyweezydeezy/RealmPulse/raw/main/RealmPulse.zip)

## Install

1. Exit WoW Forever.
2. Extract the ZIP and copy the inner `RealmPulse` folder into `World of Warcraft\_forever_\Interface\AddOns`.
3. Check that `AddOns\RealmPulse\RealmPulse.toc` exists. Start WoW Forever and enable **RealmPulse** in the character selection screen's **AddOns** menu if needed.

Targets WoW Forever 1.60.1 (interface 16001). Uses the built-in UI API and requires no dependencies.

## Part of the Forever Addons family

RealmPulse works on its own and also comes in the [Forever Addons](https://github.com/skyweezydeezy/ForeverAddons) bundle with:

- [Wayflare](https://github.com/skyweezydeezy/Wayflare): search NPCs on the World Map
- [Coinwise](https://github.com/skyweezydeezy/Coinwise): decides what to vendor, auction or keep

The [Windows setup](https://github.com/skyweezydeezy/ForeverAddons/releases/latest/download/ForeverAddons-Setup.exe) installs all three with a few clicks. They don't depend on each other, and each keeps its own settings.

## License

RealmPulse is free software under the [GNU General Public License v3](LICENSE.md). A copy of the license ships inside the addon folder.
