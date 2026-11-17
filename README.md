# Double lifetime kill credit

Request extra lifetime `Kills` credit for player-attributed zed deaths: **2× by
default**. Scoreboard kills, cash, damage, other perk counters and achievements
are not multiplied.

## Install

1. [Compile the package](DEVELOPMENT.md), then stop the server and copy
   `KFExtDoubleKills.u` and `KFExtDoubleKills.ucl` to its `System/` directory.
2. Add `KFExtDoubleKills.DoubleKills` to the startup URL's comma-separated
   `Mutator` list.
3. Start the server.

```text
KF-WestLondon?game=KFMod.KFGameType?Mutator=KFExtDoubleKills.DoubleKills
```

Clients need no download. Do not add the package to `ServerPackages`.
No other mod or native extension is required. **Stock progression checks still
decide whether the requested credit is accepted and persisted.**

## Configure

Open **Configuration & maps → Double kill credit** in stock WebAdmin or
ModernAdmin. Saving applies to subsequent kills immediately and persists to
`System/KFExtDoubleKills.ini`.

| Setting | Default | Effect |
| --- | --- | --- |
| Enabled | On | Allow bonus lifetime credit. Off leaves the mutator installed but inactive. |
| Kill multiplier | 2 | Total credit per eligible kill, from 1 to 100. Set 1 for no bonus. |

Optional INI:

```ini
[KFExtDoubleKills.Rules]
bEnabled=True
KillMultiplier=2
```

Manual file edits require a restart. The mod reads in-memory defaults per kill,
not the file. Existing stats are unchanged.

## Upgrade or remove

Preserve your INI when replacing the package. Remove the startup mutator entry
and restart to uninstall; its files can then be removed. Do not run the older
`KFExtServerMods.DoubleKills` together with this version.

[Build instructions](DEVELOPMENT.md) ·
[GPL-3.0-only](LICENSE)
