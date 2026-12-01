# Security policy / Política de seguridad

## Supported versions

The latest development preview on the default branch receives fixes. Older preview builds are not maintained; update to the latest release or rebuild from the current source.

## Report a vulnerability

Please report exploitable issues privately via GitHub's **Security → Advisories → Report a vulnerability** when available. If private reporting is unavailable, open a minimal issue asking for a private reporting channel; do not include exploit details, credentials, personal data, or save files in a public issue.

Include the version, affected component, reproduction steps, impact, and any suggested mitigation. Allow maintainers time to investigate before publishing details. Do not test against other people's devices, accounts or data.

## Security and privacy model

- Offline single-player game. No accounts, external backend, telemetry integration or API credentials required by the game.
- Save files and settings live under Godot's `user://`, never in the repository. JSON is parsed as data, bounded to 2 MiB per file; invalid settings fall back to defaults, and corrupt main saves are preserved for recovery.
- CI uses read-only permissions for forks and builds. Only the isolated tag-release job receives contents-write permission. Action dependencies are pinned to commit SHAs.
- Release archives include SHA-256 sums and licensing notices. The binaries are not commercially code-signed; download only from the official repository and verify checksums. Checksums detect corruption but are not an independent signature.
- Do not submit private keys or personal paths/logs. Keep local credentials out of Git.

No software is guaranteed free from all vulnerabilities. Please help improve this project responsibly.

## Español

Usa los reportes privados de GitHub para vulnerabilidades cuando estén disponibles. No publiques credenciales ni archivos personales. Describe versión, pasos e impacto. El juego funciona sin cuentas ni servidor, y los guardados son locales.
