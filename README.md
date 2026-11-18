# Double Kill Credit

A player who kills one zed can receive **two lifetime kills** while scoring one kill in the match and earning the usual cash. The multiplier applies only to KF1's lifetime `Kills` stat. The game's normal progression checks determine whether that credit persists.

## Configure

In stock WebAdmin or ModernAdmin, open **Double kill credit**. **Kill multiplier** is the total credit per qualifying kill, from 1 to 100. It defaults to 2. Set it to 1 or clear **Enabled** to stop awarding the bonus. Saving applies to the next kill.

### Which kills count?

With the default multiplier, a player who starts at 100 lifetime kills and kills three zeds is credited with 106 if the game accepts the stat update. Their match scoreboard shows three kills. A teammate who assisted earns no extra lifetime kills from this mod. A zed killed by the environment with no credited player also awards no bonus.

For a triple-credit event, use the following section in `System/KFExtDoubleKills.ini` while the server is stopped, or set **Kill multiplier** to **3** in WebAdmin during play. Returning it to 2 changes future kills only. [Example INI](KFExtDoubleKills.ini.example)

```ini
[KFExtDoubleKills.Rules]
bEnabled=True
KillMultiplier=3
```

## Install

1. [Build with the KF1 SDK](DEVELOPMENT.md). Stop the server and copy `KFExtDoubleKills.u` and `KFExtDoubleKills.ucl` into `System/`.
2. Add `KFExtDoubleKills.DoubleKills` to the startup URL's `?Mutator=` list and any map-vote profiles that should run it. Start the server.

The mutator runs server-side. Leave it out of `ServerPackages`. If upgrading from the old combined package, remove `KFExtServerMods.DoubleKills` from the same lists.

[GPL-3.0-only](LICENSE)
