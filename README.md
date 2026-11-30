# RealmPulse

RealmPulse puts a small latency light on the lower-left rim of the World of Warcraft: Forever minimap. Hover over it for World and Home latency. The light uses the World reading.

| Light | World latency |
| --- | --- |
| Green | Below 100 ms |
| Yellow | 100–199 ms |
| Red | 200 ms or higher |
| Gray | Reading unavailable |

The light displays the latest reading from WoW's built-in `GetNetStats()` API. WoW normally refreshes its latency averages about every 30 seconds.

## Install

1. Exit WoW Forever.
2. Extract the ZIP and copy the inner `RealmPulse` folder into `World of Warcraft\_forever_\Interface\AddOns`.
3. Check that `AddOns\RealmPulse\RealmPulse.toc` exists. Start WoW Forever and enable **RealmPulse** in the character selection screen's **AddOns** menu if needed.

Targets WoW Forever 1.60.1 (interface 16001). Uses the built-in UI API and requires no dependencies.
