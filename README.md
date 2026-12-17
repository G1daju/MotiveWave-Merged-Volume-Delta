# Merged Volume + Delta Profile — V1.8

A custom MotiveWave chart study that combines a volume profile and a bid/ask delta profile on the same price scale.

## V1.8 features

- Exact **Start Date & Time** selection.
- Profile end mode:
  - **Extend to Current Market Candle** (default): follows the newest market bar, even when the chart is scrolled back.
  - **Manual End Date & Time**: uses the exact end timestamp selected by the user.
- Independent **Volume Profile Side** and **Delta Profile Side** selectors (Left / Right).
- Independent volume and delta ticks-per-row aggregation.
- Positive and negative delta rendered in distinct colors in the same direction.
- Customizable VAH, VAL and POC lines, labels, styles, colors and opacity.
- Value-area outline color zones above VAH, inside value area and below VAL.
- Independent profile widths, horizontal shifts and spacing.

## Repository layout

- `src/study_examples/MergedVolumeDeltaProfile.java` — study source.
- `dist/MergedVolumeDeltaProfile_V1_8.jar` — packaged plugin for MotiveWave.
- `build/MANIFEST.MF` — plugin manifest.
- `build.ps1` / `build.sh` — native build scripts for Windows and macOS/Linux.
- `BUILD_VERIFICATION.txt` — build environment and verification notes.

## Install the plugin

1. Download `dist/MergedVolumeDeltaProfile_V1_8.jar`.
2. Close MotiveWave.
3. Copy the JAR directly into your `MotiveWave Extensions` folder.
4. Restart MotiveWave.
5. Add **Merged Volume + Delta Profile** from Studies.

Do not place the study JAR inside the extensions folder's `lib` or `ext` subfolders.

## Build from source

MotiveWave 7.1 uses Java 25. Install JDK 25 and obtain the official `mwave_sdk.jar` from the MotiveWave SDK download page.

Place the SDK file here:

```
lib/mwave_sdk.jar
```

Then run:

**Windows PowerShell**
```powershell
.\build.ps1
```

**macOS / Linux**
```sh
chmod +x build.sh
./build.sh
```

The scripts compile with `--release 25` and produce `dist/MergedVolumeDeltaProfile.jar`. The MotiveWave SDK is intentionally not committed to this repository; obtain it directly from MotiveWave and review its license/terms.

## Build and runtime verification

The V1.8 preview JAR was packaged from the study classes compiled in this workspace (Java 21 bytecode, class-file version 65) against a Java-21-readable copy of the public MotiveWave SDK API signatures. The JAR does not bundle MotiveWave SDK classes. The native Java 25 build scripts and source are provided for a MotiveWave 7.1 rebuild.

A clean signature-level compile is not the same as a live application test. The study has not been verified here inside the MotiveWave GUI or against a live Rithmic connection. Confirm rendering, historical bid/ask tick availability and live updates in your MotiveWave installation.

## Version

- Study: V1.8
- Plugin manifest: 1.8.0
