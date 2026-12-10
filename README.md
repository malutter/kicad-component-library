# kicad-component-library

Self-contained component library for **KiCad 10** (tested with 10.0.8).
Every part comes with everything it needs: a symbol with English fields, footprint,
3D model, local datasheet, plus fields for price and stock.
Prices and stock levels are filled in locally by the KiCad Engineering Desktop application;
they are **not** uploaded to the repository (see [Price, stock and status fields](#price-stock-and-status-fields)).

This repository contains the library only. The **KiCad Engineering Desktop** application
(setup, library download, price check, BOM, manufacturing data …) lives in its own repository
[kicad-engineering-desktop](https://github.com/malutter/kicad-engineering-desktop)
(locally `Documents\KiCad\kicad-engineering-desktop`) and is described in its README.

This library was vibe-coded with the help of Claude.

Version: **0.1.3** · Date: 2026-12-10 · Repository: `https://github.com/malutter/kicad-component-library` (branch `main`) ·
local: `C:\Users\VM\Documents\KiCad\LIBRARY`

Note: library, file and folder names (e.g. `Widerstand`, `Kondensator`) as well as menu items of
KiCad Engineering Desktop are German; the English meaning is given in the tables below.

---

## Contents

1. [Folder structure](#folder-structure)
2. [Setup on a new computer](#setup-on-a-new-computer)
3. [Libraries](#libraries)
4. [Symbol conventions](#symbol-conventions)
5. [Footprints and 3D models](#footprints-and-3d-models)
6. [Datasheets](#datasheets)
7. [Price, stock and status fields](#price-stock-and-status-fields)
8. [Project template and drawing sheet](#project-template-and-drawing-sheet)
9. [Workflows](#workflows)
10. [Git](#git)
11. [KiCad notes](#kicad-notes)
12. [Versions](#versions)

---

## Folder structure

```
LIBRARY/
├── symbols/            symbol libraries (*.kicad_sym), one file per part group
├── footprints/         footprint libraries (<Name>.pretty/*.kicad_mod)
├── 3dmodels/           3D models (<Name>.3dshapes/*.step or *.wrl)
├── datasheets/         local datasheets (<Library>/<Manufacturer>_<Part>_<LCSC>.pdf)
├── templates/          project template "Standard" (Standard.kicad_pro/.kicad_sch/.kicad_prl, meta/)
├── drawing_sheets/     drawing sheet Standard_Frame.kicad_wks
├── .misc/              currently empty (formerly application data, now in the kicad-engineering-desktop repository)
├── .gitfilters/        Git filter that clears price and stock fields on upload (einrichten.cmd = setup)
├── .gitattributes
├── .gitignore
└── README.md
```

Library name, symbol file, footprint folder, 3D folder and datasheet folder always share
the same name, e.g. `Kondensator.kicad_sym`, `Kondensator.pretty`, `Kondensator.3dshapes`,
`datasheets/Kondensator/`.

---

## Setup on a new computer

1. Clone the repository to `C:\Users\<User>\Documents\KiCad\LIBRARY` (another location is possible)
   and run `.gitfilters\einrichten.cmd` once (sets up the filter for the price and stock fields,
   see [Git](#git)). The price and stock fields are empty after cloning; *Preise prüfen*
   (check prices) in the application fills them.
2. **Close KiCad completely.**
3. Set the path variables and register all libraries globally in KiCad:
   - all files `symbols\*.kicad_sym` as symbol libraries,
   - all folders `footprints\*.pretty` as footprint libraries,
   - name = file name, path always via `${KICAD_LIBRARY}`.

   The easiest way is *KiCad einrichten* (set up KiCad) in KiCad Engineering Desktop
   (creates `.bak` backups first and sets `core.safecrlf false`); manually via
   KiCad → *Preferences → Manage Symbol Libraries / Manage Footprint Libraries*.
4. Download missing KiCad footprints, 3D models and datasheets
   (*Bibliothek laden* (load library) in the application).
5. Start KiCad.

> Caution: automatic setup registers every `.kicad_sym` file in `symbols\`.
> Delete obsolete libraries instead of only removing them from KiCad.

Path variables (KiCad → *Preferences → Configure Paths*):

| Variable | Value |
|---|---|
| `KICAD_LIBRARY` | path to this folder, e.g. `C:/Users/VM/Documents/KiCad/LIBRARY` |
| `KICAD_USER_TEMPLATE_DIR` | `${KICAD_LIBRARY}/templates` |

---

## Libraries

20 symbol libraries with 378 symbols: 350 parts with LCSC number in 16 libraries,
plus the symbol-only libraries Power, Ground, Power-Flag and Mechanik.

| Library | Content | Symbols | Footprints |
|---|---|---:|---|
| **Widerstand** (resistors) | chip resistors 0402/0603, thick film, thin film, 0 Ω jumpers | 144 | R_0402, R_0603 |
| **Kondensator** (capacitors) | MLCC 0201–1210 (C0G, X5R, X7R) | 56 | C_0201 … C_1210 |
| **ELKO** (electrolytic capacitors) | polymer tantalum, polymer aluminium, hybrid and aluminium electrolytics | 14 | CP_EIA-2012/3216/3528, CP_Elec_6.3x… /10x…, CP_Radial_D12.5 |
| **Shunt** | current sense resistors 1206/2512 (metal alloy) | 7 | R_Shunt_1206, R_Shunt_2512 |
| **Sicherung** (fuses) | resettable PTC fuses 1206/1812/2920, fuse holder 5×20 mm (XFCN PTF-77), holder for mini blade fuses (XFCN XF-508P-B-B) | 8 | Polyfuse_1206/1812/2920, Fuseholder_… (custom) |
| **Ferrit** (ferrites) | ferrite beads 0402–1812, 100 mA – 8 A | 9 | L_0402 … L_1812 |
| **Batterie** (battery) | CR2032 holders SMD (TE, MPD, Harwin) | 3 | BatteryHolder_… (custom) |
| **Diode** | Schottky diodes B5819W, SDM10U45, RB521S30, BAS40 (single, -04 series, -05 common cathode, -06 common anode), SS14, SS34, SM540BF; TVS ESD5Z5V0 | 11 | D_SOD-123, D_SOD-523, SOT-23, D_SMA, D_SMB-FL (custom) |
| **Transistor** | MOSFETs N-channel: 2N7002K, SI2302, HL3400, DMG7430LFG, AON7246E, 20N06D, AON7544, MDD50N03D, AON6354, AON6144, AON6512; P-channel: HL2303, HL3401, NX3008PBKW, AOD403, AONR21357, AO3401A | 17 | SOT-23, SOT-323_SC-70, TO-252-2, Diodes_PowerDI3333-8, TDSON-8-1 |
| **LED** | indicator LEDs 0603 and 0805 in red, orange, yellow, green, blue, white; white 2835 OSRAM DURIS E (2700/4000 K); RGB LEDs 1616 (separate), 3227 (common cathode), 3528 (common anode), 3510 side view (common anode) | 20 | LED_0603, LED_0805, LED_OSRAM_DURIS-E-2835, LED_RGB_… (custom) |
| **Spannungsregler** (voltage regulators) | LDO AMS1117-5.0; synchronous buck converter Diodes AP62600SJ-7 (4.5–18 V in, 0.6–7 V out, 6 A) | 2 | SOT-223-3_TabPin2, Diodes_V-QFN2030-12_TypeA_2x3mm_P0.5mm (custom) |
| **Taktgeber** (clock sources) | crystals YXC/TOGNJING: 2016 16 / 24 / 25 MHz, 3225 8 / 12 / 14.7456 / 16 / 20 / 24 / 25 / 48 MHz, 32.768 kHz 3215 (watch crystal); crystal oscillators (XO, CMOS, tri-state) SCTF SX3M 3225: 7.3728 MHz (3.3 V), 14.7456 / 25 / 50 MHz (1.62–3.63 V), YXC 2016 8 MHz (1.8–3.3 V); ceramic resonators Murata CERALOCK with built-in load capacitors: CSTNE 3213 8 / 16 / 20 MHz, CSTCR 4520 7.37 MHz | 22 | Crystal_SMD_2016-4Pin, Crystal_SMD_3215-2Pin, Crystal_SMD_3225-4Pin, Oscillator_SMD_2016-4Pin_2.0x1.6mm (custom), Oscillator_SMD_3225-4Pin_3.2x2.5mm (custom), Resonator_SMD_Murata_CSTNE-3Pin_3.2x1.3mm (custom), Resonator_SMD_Murata_CSTCR_4.5x2x1.15mm |
| **Taster** (push buttons) | tactile switches SPST: XKB TS-1187A, XUNPU TS-1088, ALPS SKRPACE010/SKRPARE010, SKQGAKE020, SKPMBHE010, Hroparts K2-1102SP (6×6), SHOU HAN TS36CA (side actuated) | 8 | SW_Push_1P1T_XKB_TS-1187A, SW_SPST_TS-1088-xR020, SW_SPST_SKQG_WithoutStem, SW_Push_1P1T_Alps_SKRP/SKPM, …_K2-1102SP, …_TS36CA (custom) |
| **Steckverbinder** (connectors) | USB-C (HRO TYPE-C-31-M-12, Molex 105450-0101 USB 3.2), USB-A 2.0 (vertical THT, SMD, dual THT), USB-A 3.0 (SMD, dual THT), HDMI-A SMD, DisplayPort SMD, pin headers 1×10/1×15/1×20, Faston tabs 6.35 mm (TE 63849-1) | 13 | USB_C_Receptacle_…, USB_A_/USB3_A_Receptacle_…, HDMI_A_…, DisplayPort_…, PinHeader_1x10/15/20, Faston_Tab_… (custom) |
| **Microcontroller** | AVR ATmega88PA-AU, ATmega328P-AU, ATmega128RFA1-ZU (2.4 GHz transceiver IEEE 802.15.4 / ZigBee), ATtiny816-MNR; Raspberry Pi RP2040, RP2350A, RP2350B, RP2354A, RP2354B (with 2 MB flash); Microchip ATSAMD21J18A, ATSAMD51J19A, ATSAMC21G17A (5 V, CAN FD); ST STM32F030C8T6; Espressif ESP32-C61HR8 (Wi-Fi 6, BLE), module ESP32-S3-WROOM-1-N16R8 | 15 | TQFP-32_7x7mm_P0.8mm, LQFP-48_7x7mm_P0.5mm, VQFN-20-1EP_3x3mm, VQFN-40-1EP_5x5mm, QFN-48-1EP_7x7mm, QFN-56/60/80 (RP), QFN-64-1EP_9x9mm_EP4.7x4.7mm, QFN-64-1EP_9x9mm_P0.5mm_EP5.65x4.75mm (custom), ESP32-S3-WROOM-1 |
| **Peripherie** (peripherals) | peripheral ICs: USB-UART FTDI FT232RQ | 1 | QFN-32-1EP_5x5mm |
| **Mechanik** (mechanical) | PCB-only elements without assembly (not in BOM/placement file): fiducial, test point, programming pads AVR-ISP (1×6) and ARM-SWD (2×5) for pogo-pin adapters | 4 | Fiducial_1mm_Mask2mm, TestPoint_Pad_D1.0mm, ProgPads_AVR-ISP_1x06/ARM-SWD_2x05, each as THT and _SMD variant (custom) |
| **Power** | supply symbols +24V, +19V, +12V, +5V, +3V3, +2V5, +1V8, +1V2, +1V1, +0V9, +0V8, VCC, VDD, VBAT, VIN, VSYS, VUSB, VCON | 18 | – |
| **Ground** | ground symbols GND, CGND, AGND, DGND, BATGND | 5 | – |
| **Power-Flag** | PWR_FLAG for the ERC (shows "PWR-IN") | 1 | – |

---

## Symbol conventions

### Names

Symbol names describe the part unambiguously, e.g.

- `R_10K_0402_1%_0.063W_THICK`, `C_100n_16V_0402_X7R`, `CP_100u_16V_D6.3x6_PolyAl`
- `LED_GREEN_0603`, `LED_WHITE_2835_JTLMS3_4000K`, `LED_RGB_CA_3528`
  (same colour and package: manufacturer suffix, e.g. `LED_WHITE_0805_HONGLI`)
- `Q_NMOS_2N7002K`, `Q_PMOS_AO3401A`, `D_Schottky_B5819W`
- `PTC_0.5A_6V_1206`, `FB_600R_0603_500mA`
- connectors with manufacturer and part number, e.g. `USB_C_HRO_TYPE-C-31-M-12`, `HDMI_A_SHOUHAN_HDMI-19PIN-043`

### Fields (always in English)

| Field | Content |
|---|---|
| `Reference` / `Value` | reference and value |
| `Footprint` | `<Library>:<Footprint>` from this library |
| `Datasheet` | local path `${KICAD_LIBRARY}/datasheets/<Library>/<File>.pdf` |
| `Datasheet URL` | online source of the datasheet (usually `https://www.lcsc.com/datasheet/C….pdf`) |
| `Description` | short English description, for multi-pin parts including the pinout |
| `MPN`, `Manufacturer` | manufacturer part number and manufacturer |
| `LCSC` | LCSC order number (C…) |
| `Price (EUR, 500 pcs)` | unit price in EUR for the price break in the field name (default 500 pcs), euro price directly from LCSC; local only, empty in the repository |
| `Package` | package, e.g. `0402`, `SOT-23`, `SMD 3225-4P` |
| `Operating Temperature`, `Height` | operating temperature and height according to the datasheet |
| part-specific | e.g. `Tolerance`, `Power`, `TCR`, `Technology`, `DC Bias @3.3V`; LED: `Color`, `Wavelength`, `Luminous Intensity`, `Forward Voltage`, `Forward Current (max)`, RGB additionally `Configuration`; MOSFET: `Polarity`, `Drain-Source Voltage`, `Continuous Drain Current`, `RDS(on)`, `Gate Threshold Voltage`, `Gate Charge`, `Power Dissipation`, `Input Capacitance`; push buttons: `Actuation`; receptacles: `Mounting`; MCU: `Flash`, `EEPROM`, `SRAM` … |

Values not given in the datasheet are marked `see datasheet`.

### Appearance

- Text size of reference and value: 1.016 mm (40 mil), exceptions see below.
- Additional information visible in the schematic (package, voltage, power, MPN)
  is shown small at 0.762 mm in violet directly at the symbol:
  - resistor: package and power/technology at the side
  - MLCC: value/reference on the left, voltage/package on the right, close to the plates
  - LED: package top left, reference top right, colour centred below
  - clock source, crystal (`Y`): package bottom right; symbol name includes the load capacitance (`XTAL_16MHz_3225_12pF`),
    the 32.768 kHz watch crystal has only 2 pins (no GND)
  - clock source, oscillator (`X`): reference and frequency top right next to the VDD pin, package bottom right;
    pins OE left, OUT right, VDD top, GND bottom
  - clock source, resonator (`Y`): crystal symbol with the two built-in capacitors to GND,
    pin 1 left, pin 3 right, GND (pin 2) bottom; reference, frequency and package on top
  - battery holder: MPN small below the text
- MLCC and electrolytic capacitors have compact plates (width 3.05 mm, pins still at ±3.81 mm).
- LED arrows point towards the cathode; the LED symbol is 5.08 mm long, pin 1 = cathode.
  RGB LEDs: three diodes stacked with R/G/B labels, pins `RK/GK/BK` or `RA/GA/BA`,
  common pin `A` or `K`.
- MOSFET: reference `Q` top left (0.889 mm), type and package vertical on the right of the symbol,
  drain/source at x = 0 at ±3.81 mm, gate on the left at −5.08 mm, pin length 1.27 mm,
  multiple source/drain pins are hidden on top of the visible pin.
- Push buttons: value `SPST-TOP` (actuated from the top) or `SPST-SIDE` (side actuated), plus field `Actuation` (Top/Side).
- Receptacles (USB, HDMI, DisplayPort): reference, name and mounting orientation (`Mounting`: Horizontal/Vertical)
  in black at 1.778 mm at the top of the body, signals on the right, shield (`SHIELD`) on the left.
- Pin headers: value `Pin Header 1xNN THT`.
- Power symbols: short bar, text 40 mil, 0.2 mm above the bar.
- Ground symbols: one bar, text 40 mil directly below.
- PWR_FLAG shows "PWR-IN".
- ATmega88PA and ATmega328P have an identical symbol and identical pinout.
- Programming port AVR-ISP: pin 1 VCC, 2 SCK, 3 MISO, 4 MOSI, 5 RESET, 6 GND.
  ARM-SWD: Cortex debug pinout 2×5, pitch 2.54 mm.

---

## Footprints and 3D models

- Standard footprints are **unmodified originals from the KiCad libraries 10.0.8**
  (gitlab.com/kicad/libraries). Only change: the 3D path points to
  `${KICAD_LIBRARY}/3dmodels/<Library>.3dshapes/...`.
  They are downloaded with *Bibliothek laden* (load library) in KiCad Engineering Desktop.
- Custom footprints (according to the manufacturer drawing or manufacturer land pattern):
  - **Batterie**: three CR2032 holders
  - **Shunt**: R_Shunt 1206/2512 (with KiCad 3D models)
  - **Diode**: D_SMB-FL (flat SMB package)
  - **LED**: OSRAM DURIS E 2835, RGB LEDs Yongyu SZYY1616 and SZYY1209, TUOZHAN 3528 (PLCC-4),
    Nationstar FM-3510 side view (light exits at the front edge +Y, pads at the back)
  - **Microcontroller**: for some KiCad footprints there is no exactly matching STEP model; they use the model
    of the closest KiCad package (QFN-64 EP4.1, UQFN-20 EP1.85, QFN-40 EP3.6, QFN-48 EP5.15). For QFN-60 and QFN-80 (RP2350/RP2354)
    KiCad has no 3D model at all, so there are custom .wrl models. QFN-64 9 × 9 mm for ATmega128RFA1 according to the Atmel package drawing "PI" (exposed pad 5.65 × 4.75 mm,
    pads 0.25 × 0.8 mm), custom 3D model (.wrl)
  - **Taktgeber**: oscillator 3225 according to the SCTF land pattern (pads 1.2 × 0.95 mm), 3D model of the KiCad crystal 3225;
    oscillator 2016 according to the YXC land pattern (pads 0.9 × 0.8 mm, like the KiCad crystal 2016), 3D model of the KiCad crystal 2016;
    resonator Murata CSTNE 3.2 × 1.3 mm (pads 0.4 × 1.9 mm, pitch 1.2 mm according to Murata catalogue P16E) with custom 3D model (.wrl);
    for the KiCad footprint CSTCR 4.5 × 2.0 mm there is no KiCad 3D model, hence a custom .wrl
  - **Mechanik**: fiducial 1 mm (mask 2 mm), test point Ø 1 mm,
    programming pads 1×6 and 2×5 (unpopulated, for pogo-pin adapters), round pads Ø 1.9 mm,
    as THT variant (drill 1.0 mm) and as pure SMD variant (`_SMD`)
  - **Sicherung**: Polyfuse 1206/1812/2920 (with KiCad 3D models), fuse holder 5×20 mm and mini blade fuse holder
  - **Steckverbinder**: pin headers 1×10/1×15/1×20 with round pads (Nano compatible), Faston tabs,
    USB-A/USB-C/HDMI/DisplayPort; orientation: receptacle opening points to +Y
    (board edge, marked as "PCB edge" in the footprint)
  - **Taster**: TS-1187A, K2-1102SP, SKRP, SKPM, TS36CA
  - **Spannungsregler**: Diodes V-QFN2030-12 (Type A) 2 × 3 mm for AP62600 according to the Diodes suggested pad layout
    (3 elongated pads PGND/VIN/SW 1.4 × 0.35 mm, other pads 0.35 × 0.6 mm, no exposed pad), custom 3D model (.wrl)
- 3D models: `.step` from the KiCad packages. Where KiCad has no model, there are self-made,
  simplified `.wrl` models (battery holders, receptacles, push buttons, fuse holders, Faston,
  OSRAM 2835 and RGB LEDs). D_SMB-FL uses the KiCad model D_SMB, scaled flat.
- Fiducial, test point and programming pads intentionally have no 3D model.

---

## Datasheets

- Location: `datasheets/<Library>/<Manufacturer>_<Part>_<LCSC>.pdf`
  (some older entries without LCSC number or as series datasheet)
- Every symbol points to the local file in the field `Datasheet` and to the online source in the field
  `Datasheet URL`.
- The source is usually LCSC (`datasheet.lcsc.com`), some come directly from the manufacturer
  (e.g. FOJAN, MPD, Molex). The Molex datasheet blocks script downloads and has to be saved
  in the browser if needed.

---

## Price, stock and status fields

These fields are part of the symbols and are maintained by KiCad Engineering Desktop
(*Preise prüfen*, check prices); the price reports are stored with the application, not in the library.

**Prices and stock levels are not uploaded.** The values of the fields `Price …` and `Stock …`
stay in the local working copy only; a Git filter clears them on upload (see [Git](#git)).
The fields themselves remain in the symbols. After a fresh clone, or when a pull replaces a
symbol file, the fields of that file are empty until *Preise prüfen* fills them again.
Your own stock is not stored in the library anyway, but with the application
(`%APPDATA%\KiCadEngineeringDesktop\stock.json`).

| Field | Content |
|---|---|
| `Price (EUR, 500 pcs)` | unit price at LCSC in EUR; the price break is part of the field name (for another quantity e.g. `Price (EUR, 1000 pcs)`) · local only |
| `Stock (LCSC)` | stock at LCSC as "pieces (date)" · local only |
| `Mouser`, `Price Mouser (EUR, 500 pcs)`, `Stock (Mouser)` | optional: order number (uploaded), price and stock at Mouser (local only) |
| `Lifecycle` | part status: **Mass Production**, **NRND** (not recommended for new designs), **EOL** (end of life), **Gesperrt** (blocked) |
| `Lifecycle Source` | origin of the status (Mouser/LCSC automatic, `Benutzer` = set manually by the user, kept) |

---

## Project template and drawing sheet

**Template "Standard"** (`templates/Standard`, in KiCad via *File → New Project from Template*):

- drawing sheet `${KICAD_LIBRARY}/drawing_sheets/Standard_Frame.kicad_wks` for schematic and PCB
- cross-references on global labels enabled, format `[page]`
  (prefix `[`, suffix `]`, no short form, own page not shown)
- default text size for new labels and texts: 40 mil
- title block with placeholders for title, date, company, revision, drawn/checked/approved

The projects themselves (`Documents\KiCad\Projekte`) are not part of this repository.

---

## Workflows

### Add a new part

1. Select the part at LCSC (C number).
2. Create the symbol with all fields in the matching library (see
   [conventions](#symbol-conventions)), create the price and stock fields (they are filled locally
   with *Preise prüfen*), check the values against the datasheet.
3. Footprint: use the KiCad original or create it according to the manufacturer drawing,
   check the pinout against the datasheet.
4. Put the datasheet into `datasheets/<Library>/`, custom 3D models into `3dmodels/<Library>.3dshapes/`.
   Add KiCad footprints, models and datasheets that should be downloaded to the application's download list.
5. New library? → give the symbol file, `.pretty`, `.3dshapes` and datasheet folder the same name and
   register it globally in KiCad (path via `${KICAD_LIBRARY}`).
6. Update the [Libraries](#libraries) table, commit.

### Edit a symbol manually

1. Open the symbol editor, edit the symbol, save (the file in `symbols/` is changed directly).
2. In the schematic: *Tools → Update Symbols from Library …*.
   Careful if pin positions have changed: wires may become disconnected.
3. Commit and push.

### Delete a part

1. Delete the symbol from the library, remove the entry from the application's download list.
2. Delete the PDF file in `datasheets/` manually (`git rm`).
3. Schematics that still use the symbol keep their own copy. The ERC reports
   that the symbol is missing from the library or no longer matches.

---

## Git

Workflow: `git pull` → edit → `git add` → `git commit` → `git push`
(with Git GUI, Git Bash or in KiCad Engineering Desktop).

- **`.gitattributes`**: text files are stored with LF in the repository and with CRLF in the
  Windows working copy (KiCad saves with CRLF as well). `.step`, `.stp`, `.wrl` are not converted, `.pdf` is binary.
  Git LFS can optionally be enabled for 3D models (lines in `.gitattributes`).
- **Line ending warnings** (`LF will be replaced by CRLF`), shown as "Index Error" in Git GUI,
  can be disabled with `git config core.safecrlf false` (once in Git Bash in the `LIBRARY` folder;
  *KiCad einrichten* in the application sets it automatically).
- **Price and stock fields** (`.gitattributes` → `filter=kicad-supplier-data`, rule in
  `.gitfilters/strip-supplier-data.sed`): when staging (`git add`, also via *Hochladen* (upload) in the application)
  the values of all fields `Price …` and `Stock …` in `*.kicad_sym` are cleared. The working copy
  is not changed, and pure price/stock changes no longer show up as modifications.
  The filter has to be **set up once on every computer**: run `.gitfilters\einrichten.cmd`
  or, in Git Bash in the `LIBRARY` folder:
  ```
  git config filter.kicad-supplier-data.clean "LC_ALL=C sed -E -f .gitfilters/strip-supplier-data.sed"
  git add --renormalize symbols
  ```
  Without the filter, prices would be uploaded again. Check: `git config --get filter.kicad-supplier-data.clean`.
- **`.gitignore`**: KiCad backups (`*.bak`, `*-backups/`, `_autosave-*`, `~*.lck`,
  `fp-info-cache`).
- **Large files**: `datasheets/Kondensator/HRE_CSA0603X5R105K500JT.pdf` is about 56 MB.
  GitHub warns from 50 MB and rejects files from 100 MB.

---

## KiCad notes

- Symbols are stored as a copy in every schematic. Changes in the library
  only reach the schematic via *Update Symbols from Library*.
  The ERC shows whether a symbol still exists in the library or differs from it.
- Only text size, label offset, global label margin, overbar offset and
  cross-reference format can be preset (*Schematic Setup → Formatting*).
  Italic, bold, justification and shape of labels are stored per label and can be changed
  in bulk afterwards (*Edit → Edit Text & Graphic Properties …*
  or select several labels and change them in the properties panel).
- The default text size applies to local labels, global labels and texts together.
- Libraries that are open in the symbol editor should be closed without saving and reloaded after
  external changes (e.g. by the application or a pull), otherwise KiCad overwrites the new version.

---

## Versions

Version numbers: with every new version the last digit is incremented (0.1.0 → 0.1.1 → 0.1.2 …).

| Version | Date | Changes |
|---|---|---|
| 0.1.3 | 2026-12-10 | new part: Diodes AP62600SJ-7 (LCSC C4748917), 6 A synchronous buck converter, in library Spannungsregler with custom footprint V-QFN2030-12 (Type A), custom 3D model and datasheet (378 symbols) |
| 0.1.2 | 2026-12-10 | README: note that the library was vibe-coded with the help of Claude; corrected library and part counts (16 libraries with LCSC parts, 377 symbols) |
| 0.1.1 | 2026-12-09 | README translated to English |
| 0.1.0 | 2026-12-09 | first version: symbols, footprints, 3D models, datasheets, project template, drawing sheet; prices and stock levels stay local (Git filter in `.gitfilters/`, setup with `einrichten.cmd`) |
