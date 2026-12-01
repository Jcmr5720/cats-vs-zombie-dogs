# Cats vs Zombie Dogs

An open-source, top-down survival game built with **Godot 4.6.3 standard** and GDScript. Rescue companion cats, dodge zombie dogs, collect XP, and improve your colony and shelter between runs.

![Gameplay](screenshots/gameplay-wave.png)

## Play

Download the ZIP for your system from [Releases](https://github.com/Jcmr5720/cats-vs-zombie-dogs/releases), extract everything, and launch the executable. If no release is available yet, use the source project or a build artifact from GitHub Actions (sign-in may be required). Verify the SHA-256 checksum from the official release before launching; binaries are not commercially signed. Windows builds need manual Windows validation; Linux is the development platform used here. No macOS/mobile release is verified.

Move with WASD, arrows, left stick or D-pad. Weapons fire automatically. Collect XP and choose upgrades when leveling up. Stay inside rescue zones to recruit companion cats. Esc or Start pauses the run. Spend Sardines on permanent upgrades and shelter items, and **place purchased items** to activate their bonuses.

The main menu includes an in-game quick-start guide. Options allows rebinding movement keys; arrow keys remain available. Choose English for the main menus and quick-start guide. **Story dialogue and some UI remain in Spanish**; this is not a complete English localization.

## Develop

Install Godot **4.6.3 stable**, import `project.godot`, wait for the import, and press F5. Compatibility rendering is the default. No .NET or API credentials are required.

```bash
godot --headless --editor --path . --import --quit
python3 tools/check_test_runner.py
python3 tools/test.py
```

The runner isolates saved data and rejects script errors even if Godot exits successfully. See [CONTRIBUTING](../CONTRIBUTING.md) and the [release instructions](RELEASING.md). The project uses MIT, including Jcmr5720's original UI sounds. Preserve the copyright notice and license when reusing it. See [LICENSE](../LICENSE) and [credits](../THIRD_PARTY_NOTICES.md).
