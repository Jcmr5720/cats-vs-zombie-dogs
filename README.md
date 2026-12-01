<div align="center">
  <img src="docs/images/hero.svg" alt="Cats vs Zombie Dogs — survive the horde, rescue the colony" width="100%">
  <h1>Cats vs Zombie Dogs</h1>
  <p><strong>One cat. A zombie outbreak. A colony worth saving.</strong></p>
  <p>Open-source 2D survival roguelite built with Godot and GDScript.<br>
  Un juego de supervivencia 2D: esquiva hordas, rescata gatos y reconstruye tu refugio.</p>

  [![Validate and build](https://github.com/Jcmr5720/cats-vs-zombie-dogs/actions/workflows/validate.yml/badge.svg?branch=main)](https://github.com/Jcmr5720/cats-vs-zombie-dogs/actions/workflows/validate.yml)
  [![License: MIT](https://img.shields.io/badge/license-MIT-78D2C0)](LICENSE)
  [![Godot](https://img.shields.io/badge/Godot-4.6.3-478CBF?logo=godotengine&logoColor=white)](https://godotengine.org/)
  [![Preview](https://img.shields.io/badge/status-preview-F9B955)](CHANGELOG.md)

  **[Downloads / Descargas](https://github.com/Jcmr5720/cats-vs-zombie-dogs/releases)** ·
  [English guide](docs/README.en.md) · [Guía en español](docs/PLAYER_GUIDE.md) ·
  [Roadmap](docs/ROADMAP.md) · [Contribute](CONTRIBUTING.md)
</div>

## Meet the colony / Conoce la colonia

![Real gameplay showing a cat, zombie dogs and XP drops in a deserted city](docs/screenshots/gameplay-wave.png)

| Play your way / Juega a tu manera | Build your colony / Reconstruye tu colonia |
| --- | --- |
| Six story chapters and four difficulties | Rescue police, medic and engineer cats |
| Three biomes and procedural environments | Collect Sardines and permanent upgrades |
| Auto-firing weapons, hordes and bosses | Buy, place and upgrade shelter items |
| Keyboard and controller movement | Local saves, audio and accessibility settings |

**Offline single-player.** No account, API key or server required. / Sin cuenta, claves ni servidor.

<table>
<tr>
<td width="50%"><img src="docs/screenshots/menu.png" alt="Actual main menu screenshot"><br><b>Choose your mode / Elige tu modo</b></td>
<td width="50%"><img src="docs/screenshots/gameplay.png" alt="Actual gameplay screenshot"><br><b>Fight and level up / Lucha y mejora</b></td>
</tr>
</table>

*Screenshots show the real game in development. The top banner is original promotional artwork, not gameplay.*

## Play in three steps / Juega en tres pasos

1. Download a ZIP for your system from [Releases](https://github.com/Jcmr5720/cats-vs-zombie-dogs/releases), or build from source if no release is available. / Descarga y extrae el ZIP completo.
2. Launch the executable. Move using **WASD**, arrow keys, left stick or D-pad. Weapons fire automatically. / Muévete y esquiva; el disparo es automático.
3. Collect XP, choose upgrades, rescue companions and invest Sardines in the shelter. **Esc / Start** pauses. / Recoge experiencia y mejora la colonia.

| Platform | Status |
| --- | --- |
| Linux x86_64 | Export and automated launch smoke test |
| Windows x86_64 | Export supported; native Windows playtest pending |
| macOS, web, mobile | Not validated |

This is a playable development preview, not a finished commercial game. English menus and quick-start guide are available; the story and some UI remain in Spanish. Executables are not commercially signed; verify the published SHA-256 checksums before running.

## Develop / Desarrollo

Open `project.godot` with [Godot 4.6.3 standard](https://godotengine.org/) (Compatibility renderer, no .NET), wait for import, press **F5**.

```bash
git clone https://github.com/Jcmr5720/cats-vs-zombie-dogs.git
cd cats-vs-zombie-dogs
godot --editor --path .
```

Run the sequential, isolated headless test suites:

```bash
godot --headless --editor --path . --import --quit
python3 tools/check_test_runner.py
python3 tools/test.py
```

| Folder | Responsibility |
| --- | --- |
| `scenes/` | Game and UI scenes |
| `scripts/` | Modular gameplay, UI, save, audio and systems |
| `data/` | Enemies, weapons, maps, story and shelter resources |
| `assets/` | Original audio |
| `tests/` | Godot regression suites |
| `tools/` | Test and validation utilities |
| `docs/` | Guides, screenshots and development history |

Read the [technical history](docs/DEVELOPMENT_HISTORY.md), [release guide](docs/RELEASING.md) and [changelog](CHANGELOG.md). Contributions can be made without installing third-party plugins or providing secrets.

## Join the project / Participa

- Found a bug? Use the [issue tracker](https://github.com/Jcmr5720/cats-vs-zombie-dogs/issues).
- Want to help? Start with the [roadmap](docs/ROADMAP.md) and [contributing guide](CONTRIBUTING.md).
- Have a security concern? Follow [SECURITY.md](SECURITY.md), not a public bug report.

If this game inspires your own Godot project, consider giving the repository a star and sharing your feedback. ¡Toda contribución es bienvenida!

## License / Licencia

[MIT](LICENSE) — code, documentation and original resources including the UI sounds by Jcmr5720. Use, modify and redistribute them with the copyright and license notice. See [third-party notices](THIRD_PARTY_NOTICES.md) for the Godot engine and asset attribution requirements.
