---
name: furina-codex-skin
description: Install, start, verify, update, or restore the Furina White Dew Theater skin for the Codex desktop app on macOS.
---

# Furina Codex Skin

Use the repository scripts rather than editing the official application bundle.

```bash
./install.sh
./verify.sh
./uninstall.sh
```

Safety requirements:

- Keep CDP on `127.0.0.1` only.
- Never modify `/Applications/ChatGPT.app`, `app.asar`, or the application signature.
- Preserve native Codex controls and readable code/task surfaces.
- Use `uninstall.sh` to remove the live skin and restore the saved appearance.
