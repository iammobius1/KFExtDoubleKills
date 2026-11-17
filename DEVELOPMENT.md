# Build KFExtDoubleKills

Use a Windows KF1 development install with the Killing Floor SDK and `System/UCC.exe`. The resulting package runs on Windows and Linux dedicated servers.

1. Copy this repository’s `Classes` directory to `<SDK>/KFExtDoubleKills/Classes`, alongside the SDK’s `System` directory. Use a clean package source directory for each build.
2. In `<SDK>/System`, copy `Default.ini` to `KFExtDoubleKillsBuild.ini`. Under `[Editor.EditorEngine]`, add `EditPackages=KFExtDoubleKills` immediately after the last stock `EditPackages=` line. Keep the stock entries in their original order.
3. If rebuilding, move the previous `System/KFExtDoubleKills.u` outside the SDK first. UCC skips packages that already exist. From `<SDK>/System`, run this in PowerShell:

   ```powershell
   .\UCC.exe make ini=KFExtDoubleKillsBuild.ini -nohomedir
   ```

4. Check for a successful exit and a new `System/KFExtDoubleKills.u`. Install that file alongside the repository’s `KFExtDoubleKills.ucl` using the [server instructions](README.md). The example INI is optional.

To distribute a build, put the compiled `.u`, the `.ucl` and the example INI under `System/`. Include the matching source, build instructions and [license](LICENSE) with the archive. SDK and game files stay in the development install.
