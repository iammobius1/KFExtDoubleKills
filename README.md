# Double lifetime kill credit

A server-only KF1 mutator that requests additional lifetime `Kills` credit
for each player-attributed zed death (2x by default). It does not multiply scoreboard kills, money,
weapon damage, all perk counters or achievements.

## Install

1. Stop the server and copy `System/KFExtDoubleKills.u` and
   `System/KFExtDoubleKills.ucl` into the server's `System` directory. The `.ucl`
   registers the mutator for stock WebAdmin discovery.
2. Add `?Mutator=KFExtDoubleKills.DoubleKills` to the startup map URL. If a Mutator
   parameter already exists, append the class to its comma-separated list.
3. Start the server normally.

## Configuration

In stock WebAdmin or ModernAdmin, open Configuration & maps and select the
**Double kill credit** settings group for the game type using this mutator.
The mod exposes ordinary PlayInfo fields; no mod-specific frontend is needed.
Save applies the settings to subsequent kills immediately and persists them to
`System/KFExtDoubleKills.ini`. Existing stats and scoreboard kills are unchanged.

```ini
[KFExtDoubleKills.Rules]
bEnabled=True
KillMultiplier=2
```

`KillMultiplier` is total lifetime credit, from 1 to 100; 1 adds no bonus.
`bEnabled=False` disables bonus credit while leaving the mutator installed.
Stock progression checks still govern whether stat writes succeed.
Descriptions supplied by PlayInfo explain timing beside each field or on hover.

The INI example is optional and is not installed automatically. To edit the file
manually, stop the server, edit it and restart; file edits are not watched.
WebAdmin saving updates the in-memory defaults without that restart. The rules
read those defaults once per kill; they do not read the disk per kill.

Do not add this package to `ServerPackages`. Clients need no download. Neither
the death-grenade package nor a native server extension is required to load and
run this mutator. Stock progression restrictions still apply: requesting an
extra stat increment does not guarantee the stock server accepts or persists it.
This package does not modify or bypass those restrictions.

To use both independent mods, install each package and use:

```text
?Mutator=KFExtDoubleKills.DoubleKills,KFExtDeathNades.DeathNades
```

To uninstall, remove this class from the startup URL and restart the server;
its `.u`, `.ucl` and INI files can then be removed. Disable the old `KFExtServerMods.DoubleKills`
entry when migrating from the earlier combined example; do not load both versions.

## Build from this repository

Build commands below run from the companion `kf1-server-extension` repository
root, with this independent checkout at `mods/KFExtDoubleKills`. See
[development instructions](DEVELOPMENT.md) for checkout layout and Git workflow.


```powershell
./tools/compile-script.ps1 -SdkDirectory PATH_TO_KF1_SDK -Package KFExtDoubleKills -SourceDirectory mods/KFExtDoubleKills
```

The helper compiles in a disposable copy of the SDK. The output path is recorded
in `private/compiled-KFExtDoubleKills-path.txt`. The compiled UnrealScript package
is used by the Linux server; the Windows compiler does not make it a Windows DLL.

## License

This mod's original source code and documentation are licensed under
**GPL-3.0-only**. See [LICENSE](LICENSE) for the full license text.
