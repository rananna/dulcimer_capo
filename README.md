# Parametric Mountain Dulcimer Capo (v11.8.5 Heavy-Duty Heirloom)

[![Launch Live 3D Configurator](https://img.shields.io/badge/Launch%20Live%203D%20Configurator-GitHub%20Pages-0f766e?style=for-the-badge)](https://rananna.github.io/dulcimer_capo/)
[![View on MakerWorld](https://img.shields.io/badge/MakerWorld-Model%20%233837485-16a34a?style=for-the-badge)](https://makerworld.com/en/models/3837485-parametric-mountain-dulcimer-capo)
[![GitHub Repository](https://img.shields.io/badge/GitHub-rananna%2Fdulcimer__capo-1e293b?style=for-the-badge)](https://github.com/rananna/dulcimer_capo)

A 100% support-free, side-clamping **M5×40** mountain dulcimer capo designed to fit virtually any fretboard (**26–55 mm wide**, **14–30 mm wood height**, **1.0–5.0 mm fret + string stack**). Defaults are tuned for the **Applecreek ACD200K** (`36.0 × 19.0 mm`), and every dimension, pad thickness, acoustic motif, and optional **1–3 character calligraphic back monogram** can be customized in the live browser app or directly on **[MakerWorld (#3837485)](https://makerworld.com/en/models/3837485-parametric-mountain-dulcimer-capo)**.

---

## Live Interactive 3D Web Configurator

**[Open the Live 3D Configurator → `https://rananna.github.io/dulcimer_capo/`](https://rananna.github.io/dulcimer_capo/)**

* Real-time **WebGL 3D studio preview** (Open/Clamped animation, Luthier Arch, 360° flush insets, and live back-monogram preview).
* **One-click Printer Workflow presets:** Dual-Nozzle 360° (e.g., Bambu Lab X2D), Single-Nozzle AMS Low-Swap, or 1-Color PETG.
* **Calibration Auto-Tune Wizard & One-Click Auto-Fix** for all 13 built-in safety guards.
* Exports a 100% self-contained `.scad` file and custom BOM / pad cut-list tailored to your exact instrument.

---

## Quick Links

* **Live 3D Web Configurator:** [https://rananna.github.io/dulcimer_capo/](https://rananna.github.io/dulcimer_capo/)
* **MakerWorld Model Page (Pre-Sliced Print Profiles & Live Customizer):** [https://makerworld.com/en/models/3837485-parametric-mountain-dulcimer-capo](https://makerworld.com/en/models/3837485-parametric-mountain-dulcimer-capo)
* **MakerWorld Direct Print Profile:** [https://makerworld.com/en/models/3837485-parametric-mountain-dulcimer-capo#profileId-4432198](https://makerworld.com/en/models/3837485-parametric-mountain-dulcimer-capo#profileId-4432198)

---

## Repository Contents

| File | Purpose |
| :--- | :--- |
| `index.html` | Live GitHub Pages & offline 3D WebGL Configurator + interactive workshop manual |
| `applecreek_acd200k_capo_v11_8_5.scad` | Self-contained OpenSCAD 2021.01+ / MakerWorld Customizer script (9 plates, 13 safety guards, 39-glyph calligraphic font) |
| `EXPORT_STLS_WINDOWS.bat` | One-click Windows 10/11 OpenSCAD batch plate exporter (`.3mf` / `.stl`) |
| `docs/User_Manual_v11_8_5.pdf` | Illustrated vector PDF User Manual (all 11 technical diagrams) |
| `docs/BOM_and_Cutlist.txt` | Default Applecreek ACD200K M5×40 hardware BOM & pad cut-list |
| `docs/GITHUB_PAGES_SETUP_GUIDE.pdf` | 2-page GitHub Pages & MakerWorld publishing quick-start guide |
| `assets/social-preview-1280x640.png` | 1280×640 GitHub repository Social Preview banner |

---

## Build Plates (`part_select` in OpenSCAD)

1. **`calibration_kit`** — Print first! (~15 min PETG: Fit Gauge, 2/3/4/5 mm Feeler Strip, M5 HW Block, Swivel Cap).
2. **`print_plate`** (+ `print_plate_inlays`) — Complete all-in-one single-spool PETG plate.
3. **`frame_plate`** (+ `frame_inlays`) & **`driver_plate`** (+ `driver_inlays`) — Split two-color plates or compact-bed layout.
4. **`pullback_upgrade`** — Spare reinforced 26.75 mm grooved-arm shoe + 2× deep-bore swivel caps + slim `1/4"` wrench.

---

## Required Hardware & Bambu Studio Settings

* **Hardware:** `1× M5 × 40 mm` full-thread hex bolt (DIN 933), `1× M5` standard hex nut (DIN 934, skip Nyloc), `1× M5` flat washer (DIN 125, nylon recommended).
* **Padding:** `1.5 mm` cork tape on side jaws (`FIX` & `SHOE`); `60A–65A` solid neoprene sliced to `6.4 mm` wide (`PAD`) using the included cutting jig.
* **Slicer:** **100% PETG** (PETG-on-PETG for inlays), `0.20 mm` layers, `7–8` walls (Arachne), `40–60%` Gyroid on frame, `6 walls / 100% Rectilinear` on `pressure_shoe`, Supports & Brim **OFF**, and **Elephant foot compensation = `0 mm`** (print accent inlay first on Layer 1).

---

## Licensing

* **Web Configurator, Scripts & Workflows:** MIT License — see [`LICENSE`](LICENSE).
* **3D-Printable OpenSCAD Model Geometry (`.scad`, `.3mf`, `.stl`):** CC BY-NC-SA 4.0 — see [`LICENSE-MODEL.txt`](LICENSE-MODEL.txt).
