# Building Carrot OS

Complete guide to build **Carrot OS** from [duo-carrot](https://github.com/Andriuskevicius/duo-carrot) and flash it on your Surface Duo.

## Requirements

| Resource | Minimum | Recommended |
|----------|---------|-------------|
| **OS** | Ubuntu 22.04 (Linux) | Same |
| **Disk** | 250 GB free | 350 GB |
| **RAM** | 16 GB | 32 GB |
| **CPU** | 8 cores | 16+ cores |
| **Time (first build)** | 4–8 hours | Depends on hardware |
| **Internet** | Stable, ~100 GB download | Wired Ethernet |

**Mac note:** AOSP builds inside Docker on Mac are very slow and often run out of disk/RAM. Use a **Linux PC**, **Linux VM with 250GB+ disk**, or a **cloud VM** (Hetzner, AWS, etc.) if possible.

---

## Step 1 — Get the source

On your **build machine** (Linux):

```bash
sudo apt update
sudo apt install -y git docker.io
sudo usermod -aG docker $USER
# log out and back in so docker group applies

git clone -b carrot-mods https://github.com/Andriuskevicius/duo-carrot.git
cd duo-carrot
```

---

## Step 2 — Build the Docker image

```bash
docker build -f build/Dockerfile -t carrot-os .
```

---

## Step 3 — Run the full build (~4–8 hours first time)

```bash
mkdir -p duo-carrot/builds

docker run --rm -it \
  --privileged \
  -v "$(pwd)/duo-carrot/builds:/aosp/duo-carrot/builds" \
  -v aosp-carrot-src:/aosp \
  carrot-os bash
```

Inside the container:

```bash
cd /aosp
export LOCAL_BUILD=1
bash treble_aosp/build.sh
```

What happens:
1. Downloads Android 15 AOSP (~100 GB)
2. Applies trebledroid + duo + **carrot** patches
3. Compiles Carrot OS vanilla (`treble_arm64_bvN`)
4. Outputs: `duo-carrot/builds/carrot-arm64-ab-vanilla-15.0-YYYYMMDD.img.xz`

**`LOCAL_BUILD=1`** (default) skips private signing keys — fine for unlocked Duo + fastboot flash.

---

## Step 4 — Copy image to your Mac

```bash
scp duo-carrot/builds/carrot-arm64-ab-vanilla-15.0-*.img.xz user@your-mac:~/my-duo/
```

---

## Step 5 — Flash on Surface Duo (from duo-de)

```bash
cd ~/my-duo
xz -dk carrot-arm64-ab-vanilla-15.0-*.img.xz

adb devices
adb reboot fastboot
fastboot devices

fastboot flash system carrot-arm64-ab-vanilla-15.0-*.img
fastboot reboot
```

First boot: 5–15 minutes. Reboot once after setup.

---

## Step 6 — After install

1. **Settings → Carrot OS Settings → Posture → Split screens when open** → ON
2. Developer options → freeform windows
3. Reboot

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| `repo sync` fails | Re-run build inside container |
| Out of disk | Need 250GB+ on Docker volume `aosp-carrot-src` |
| Out of RAM | Change `-j$(nproc --all)` to `-j4` in `build.sh` |
| Patch apply fails | Build from `carrot-mods` branch |
| Keys / sign error | Keep `LOCAL_BUILD=1` |

---

Build from branch **`carrot-mods`**.
