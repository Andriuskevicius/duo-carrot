# duo-carrot mods

Lean, hackable fork of [duo-de](https://github.com/Archfx/duo-de) for Surface Duo 1/2.

## Goals

- **Vanilla only** — no GApps, no Google services
- **No personal/ponces bloat patches** — skips OmniJaws, FaceSense, GMS spoofing, etc.
- **Stock-like dual screens when open** — app on one panel, keyboard on the other (not merged tablet mode)
- **Maximum tweakability** — small `patches/carrot/` layer on top of upstream duo-de

## Carrot-specific changes

### 1. Split screens when open (default ON)

When the device is fully open, duo-de normally merges both panels into one tablet display (2784×1800). duo-carrot defaults to **phone-style split** instead:

- App runs on the **left** screen (or right — configurable)
- **Keyboard** uses the other panel

**Setting:** `Settings → Duo-DE Treble Settings → Posture → Split screens when open`

System property: `persist.sys.phh.duo.disable_tablet_mode=1` (default)

Patches:
- `patches/carrot/packages_thain_services_PostureProcessor/`
- `patches/carrot/treble_app/`

### 2. Vanilla-only build

`build.sh` builds only `treble_arm64_bvN` (no GApps variant).

### 3. Skipped patch sets

| Skipped | Reason |
|---------|--------|
| `patches/personal/` | GApps import, weather, face unlock, GMS spoofing |

## Build (Linux, ~250GB disk)

```bash
git clone -b main-15 https://github.com/Andriuskevicius/duo-carrot.git
cd duo-carrot
# Uncomment initRepos, syncRepos, applyPatches in build.sh
docker build -f build/Dockerfile -t duo-carrot .
# ... follow duo-de build docs
```

## Flash

Same as duo-de vanilla — see README flashing steps. Use `adb reboot fastboot` (fastbootd) for partition deletion.

## Roadmap

- [ ] Strip `vendor/ponces` packages (OmniJaws, ParanoidSense, ThemePicker)
- [ ] Fix home screen widgets on wide display
- [ ] Per-app span control (stock-like)
- [ ] main-16 branch sync
