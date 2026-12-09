# kicad-component-library

Eigene, in sich geschlossene Bauteilbibliothek für **KiCad 10** (getestet mit 10.0.8).
Jedes Bauteil bringt alles mit, was es braucht: Symbol mit englischen Feldern, Footprint,
3D-Modell, lokales Datenblatt sowie Felder für Preis und Lagerbestand.
Preise und Lagerbestände trägt das Programm KiCad Engineering Desktop lokal ein; sie werden
**nicht** ins Repository hochgeladen (siehe [Preis-, Lager- und Statusfelder](#preis--lager--und-statusfelder)).

Dieses Repository enthält nur die Bibliothek. Das Programm **KiCad Engineering Desktop**
(Einrichten, Bibliothek laden, Preise prüfen, BOM, Fertigungsdaten …) liegt im eigenen Repository
[kicad-engineering-desktop](https://github.com/malutter/kicad-engineering-desktop)
(lokal `Dokumente\KiCad\kicad-engineering-desktop`) und ist dort im README beschrieben.

Version: **0.1.0** · Stand: 09.12.2026 · Repository: `https://github.com/malutter/kicad-component-library` (Branch `main`) ·
lokal: `C:\Users\VM\Documents\KiCad\LIBRARY`

---

## Inhalt

1. [Ordnerstruktur](#ordnerstruktur)
2. [Einrichtung auf einem neuen Rechner](#einrichtung-auf-einem-neuen-rechner)
3. [Bibliotheken](#bibliotheken)
4. [Konventionen für Symbole](#konventionen-für-symbole)
5. [Footprints und 3D-Modelle](#footprints-und-3d-modelle)
6. [Datenblätter](#datenblätter)
7. [Preis-, Lager- und Statusfelder](#preis--lager--und-statusfelder)
8. [Projektvorlage und Zeichnungsrahmen](#projektvorlage-und-zeichnungsrahmen)
9. [Arbeitsabläufe](#arbeitsabläufe)
10. [Git](#git)
11. [KiCad-Hinweise](#kicad-hinweise)
12. [Versionen](#versionen)

---

## Ordnerstruktur

```
LIBRARY/
├── symbols/            Symbolbibliotheken (*.kicad_sym), eine Datei pro Bauteilgruppe
├── footprints/         Footprint-Bibliotheken (<Name>.pretty/*.kicad_mod)
├── 3dmodels/           3D-Modelle (<Name>.3dshapes/*.step bzw. *.wrl)
├── datasheets/         lokale Datenblätter (<Bibliothek>/<Hersteller>_<Teil>_<LCSC>.pdf)
├── templates/          Projektvorlage "Standard" (Standard.kicad_pro/.kicad_sch/.kicad_prl, meta/)
├── drawing_sheets/     Zeichnungsrahmen Standard_Frame.kicad_wks
├── .misc/              derzeit leer (früher Programmdaten, jetzt im Repository kicad-engineering-desktop)
├── .gitfilters/        Git-Filter, der Preis- und Lagerfelder beim Hochladen leert (einrichten.cmd)
├── .gitattributes
├── .gitignore
└── README.md
```

Bibliotheksname, Symboldatei, Footprint-Ordner, 3D-Ordner und Datenblatt-Ordner heißen
immer gleich, z. B. `Kondensator.kicad_sym`, `Kondensator.pretty`, `Kondensator.3dshapes`,
`datasheets/Kondensator/`.

---

## Einrichtung auf einem neuen Rechner

1. Repository nach `C:\Users\<Benutzer>\Documents\KiCad\LIBRARY` klonen (anderer Ort ist möglich)
   und einmal `.gitfilters\einrichten.cmd` ausführen (richtet den Filter für Preis- und Lagerfelder ein,
   siehe [Git](#git)). Die Preis- und Lagerfelder sind nach dem Klonen leer; *Preise prüfen*
   im Programm füllt sie.
2. **KiCad komplett schließen.**
3. Pfadvariablen setzen und alle Bibliotheken global in KiCad eintragen:
   - alle Dateien `symbols\*.kicad_sym` als Symbolbibliotheken,
   - alle Ordner `footprints\*.pretty` als Footprint-Bibliotheken,
   - Name = Dateiname, Pfad immer über `${KICAD_LIBRARY}`.

   Am einfachsten geht das mit *KiCad einrichten* im Programm KiCad Engineering Desktop
   (legt vorher `.bak`-Sicherungen an und setzt `core.safecrlf false`); von Hand über
   KiCad → *Einstellungen → Symbolbibliotheken verwalten / Footprint-Bibliotheken verwalten*.
4. Fehlende KiCad-Footprints, 3D-Modelle und Datenblätter nachladen
   (*Bibliothek laden* im Programm).
5. KiCad starten.

> Achtung: Beim automatischen Einrichten wird jede `.kicad_sym`-Datei in `symbols\` eingetragen.
> Veraltete Bibliotheken deshalb löschen, nicht nur aus KiCad austragen.

Pfadvariablen (KiCad → *Einstellungen → Pfade konfigurieren*):

| Variable | Wert |
|---|---|
| `KICAD_LIBRARY` | Pfad zu diesem Ordner, z. B. `C:/Users/VM/Documents/KiCad/LIBRARY` |
| `KICAD_USER_TEMPLATE_DIR` | `${KICAD_LIBRARY}/templates` |

---

## Bibliotheken

20 Symbolbibliotheken, davon 17 mit Bauteilen (349 Bauteile mit LCSC-Nummer).

| Bibliothek | Inhalt | Symbole | Footprints |
|---|---|---:|---|
| **Widerstand** | Chip-Widerstände 0402/0603, Dickschicht, Dünnschicht, 0-Ω-Brücken | 144 | R_0402, R_0603 |
| **Kondensator** | MLCC 0201–1210 (C0G, X5R, X7R) | 56 | C_0201 … C_1210 |
| **ELKO** | Polymer-Tantal, Polymer-Alu, Hybrid- und Alu-Elkos | 14 | CP_EIA-2012/3216/3528, CP_Elec_6.3x… /10x…, CP_Radial_D12.5 |
| **Shunt** | Strommesswiderstände 1206/2512 (Metalllegierung) | 7 | R_Shunt_1206, R_Shunt_2512 |
| **Sicherung** | Rückstellbare PTC-Sicherungen 1206/1812/2920, Sicherungshalter 5×20 mm (XFCN PTF-77), Halter für Mini-Flachsicherungen (XFCN XF-508P-B-B) | 8 | Polyfuse_1206/1812/2920, Fuseholder_… (eigene) |
| **Ferrit** | Ferritperlen 0402–1812, 100 mA – 8 A | 9 | L_0402 … L_1812 |
| **Batterie** | CR2032-Halter SMD (TE, MPD, Harwin) | 3 | BatteryHolder_… (eigene) |
| **Diode** | Schottky-Dioden B5819W, SDM10U45, RB521S30, BAS40 (einzeln, -04 Serie, -05 gem. Kathode, -06 gem. Anode), SS14, SS34, SM540BF; TVS ESD5Z5V0 | 11 | D_SOD-123, D_SOD-523, SOT-23, D_SMA, D_SMB-FL (eigene) |
| **Transistor** | MOSFETs N-Kanal: 2N7002K, SI2302, HL3400, DMG7430LFG, AON7246E, 20N06D, AON7544, MDD50N03D, AON6354, AON6144, AON6512; P-Kanal: HL2303, HL3401, NX3008PBKW, AOD403, AONR21357, AO3401A | 17 | SOT-23, SOT-323_SC-70, TO-252-2, Diodes_PowerDI3333-8, TDSON-8-1 |
| **LED** | Anzeige-LEDs 0603 und 0805 in Rot, Orange, Gelb, Grün, Blau, Weiß; weiße 2835 OSRAM DURIS E (2700/4000 K); RGB-LEDs 1616 (getrennt), 3227 (gem. Kathode), 3528 (gem. Anode), 3510 Side-View (gem. Anode) | 20 | LED_0603, LED_0805, LED_OSRAM_DURIS-E-2835, LED_RGB_… (eigene) |
| **Spannungsregler** | LDO AMS1117-5.0 | 1 | SOT-223-3_TabPin2 |
| **Taktgeber** | Quarze YXC/TOGNJING: 2016 16 / 24 / 25 MHz, 3225 8 / 12 / 14,7456 / 16 / 20 / 24 / 25 / 48 MHz, 32,768 kHz 3215 (Uhrenquarz); Quarzoszillatoren (XO, CMOS, Tri-State) SCTF SX3M 3225: 7,3728 MHz (3,3 V), 14,7456 / 25 / 50 MHz (1,62–3,63 V), YXC 2016 8 MHz (1,8–3,3 V); Keramikresonatoren Murata CERALOCK mit eingebauten Lastkondensatoren: CSTNE 3213 8 / 16 / 20 MHz, CSTCR 4520 7,37 MHz | 22 | Crystal_SMD_2016-4Pin, Crystal_SMD_3215-2Pin, Crystal_SMD_3225-4Pin, Oscillator_SMD_2016-4Pin_2.0x1.6mm (eigene), Oscillator_SMD_3225-4Pin_3.2x2.5mm (eigene), Resonator_SMD_Murata_CSTNE-3Pin_3.2x1.3mm (eigene), Resonator_SMD_Murata_CSTCR_4.5x2x1.15mm |
| **Taster** | Taktile Taster SPST: XKB TS-1187A, XUNPU TS-1088, ALPS SKRPACE010/SKRPARE010, SKQGAKE020, SKPMBHE010, Hroparts K2-1102SP (6×6), SHOU HAN TS36CA (seitlich) | 8 | SW_Push_1P1T_XKB_TS-1187A, SW_SPST_TS-1088-xR020, SW_SPST_SKQG_WithoutStem, SW_Push_1P1T_Alps_SKRP/SKPM, …_K2-1102SP, …_TS36CA (eigene) |
| **Steckverbinder** | USB-C (HRO TYPE-C-31-M-12, Molex 105450-0101 USB 3.2), USB-A 2.0 (vertikal THT, SMD, 2-fach THT), USB-A 3.0 (SMD, 2-fach THT), HDMI-A SMD, DisplayPort SMD, Pin Header (Stiftleiste) 1×10/1×15/1×20, Faston-Flachstecker 6,35 mm (TE 63849-1) | 13 | USB_C_Receptacle_…, USB_A_/USB3_A_Receptacle_…, HDMI_A_…, DisplayPort_…, PinHeader_1x10/15/20, Faston_Tab_… (eigene) |
| **Microcontroller** | AVR ATmega88PA-AU, ATmega328P-AU, ATmega128RFA1-ZU (2,4-GHz-Transceiver IEEE 802.15.4 / ZigBee), ATtiny816-MNR; Raspberry Pi RP2040, RP2350A, RP2350B, RP2354A, RP2354B (mit 2 MB Flash); Microchip ATSAMD21J18A, ATSAMD51J19A, ATSAMC21G17A (5 V, CAN-FD); ST STM32F030C8T6; Espressif ESP32-C61HR8 (Wi-Fi 6, BLE), Modul ESP32-S3-WROOM-1-N16R8 | 15 | TQFP-32_7x7mm_P0.8mm, LQFP-48_7x7mm_P0.5mm, VQFN-20-1EP_3x3mm, VQFN-40-1EP_5x5mm, QFN-48-1EP_7x7mm, QFN-56/60/80 (RP), QFN-64-1EP_9x9mm_EP4.7x4.7mm, QFN-64-1EP_9x9mm_P0.5mm_EP5.65x4.75mm (eigene), ESP32-S3-WROOM-1 |
| **Peripherie** | Peripherie-ICs: USB-UART FTDI FT232RQ | 1 | QFN-32-1EP_5x5mm |
| **Mechanik** | Reine Platinenelemente ohne Bestückung (nicht in Stückliste/Bestückungsdatei): Fiducial, Testpunkt, Programmier-Kontaktfelder AVR-ISP (1×6) und ARM-SWD (2×5) für Nadeladapter | 4 | Fiducial_1mm_Mask2mm, TestPoint_Pad_D1.0mm, ProgPads_AVR-ISP_1x06/ARM-SWD_2x05, je als THT- und _SMD-Variante (eigene) |
| **Power** | Versorgungssymbole +24V, +19V, +12V, +5V, +3V3, +2V5, +1V8, +1V2, +1V1, +0V9, +0V8, VCC, VDD, VBAT, VIN, VSYS, VUSB, VCON | 18 | – |
| **Ground** | Massesymbole GND, CGND, AGND, DGND, BATGND | 5 | – |
| **Power-Flag** | PWR_FLAG für den ERC (Anzeige „PWR-IN“) | 1 | – |

---

## Konventionen für Symbole

### Namen

Symbolnamen beschreiben das Bauteil eindeutig, z. B.

- `R_10K_0402_1%_0.063W_THICK`, `C_100n_16V_0402_X7R`, `CP_100u_16V_D6.3x6_PolyAl`
- `LED_GREEN_0603`, `LED_WHITE_2835_JTLMS3_4000K`, `LED_RGB_CA_3528`
  (bei gleicher Farbe und Bauform Herstellerzusatz, z. B. `LED_WHITE_0805_HONGLI`)
- `Q_NMOS_2N7002K`, `Q_PMOS_AO3401A`, `D_Schottky_B5819W`
- `PTC_0.5A_6V_1206`, `FB_600R_0603_500mA`
- Steckverbinder mit Hersteller und Teilenummer, z. B. `USB_C_HRO_TYPE-C-31-M-12`, `HDMI_A_SHOUHAN_HDMI-19PIN-043`

### Felder (immer englisch)

| Feld | Inhalt |
|---|---|
| `Reference` / `Value` | Referenz und Wert |
| `Footprint` | `<Bibliothek>:<Footprint>` aus dieser Bibliothek |
| `Datasheet` | lokaler Pfad `${KICAD_LIBRARY}/datasheets/<Bibliothek>/<Datei>.pdf` |
| `Datasheet URL` | Online-Quelle des Datenblatts (meist `https://www.lcsc.com/datasheet/C….pdf`) |
| `Description` | englische Kurzbeschreibung, bei mehrpoligen Teilen mit Pinbelegung |
| `MPN`, `Manufacturer` | Herstellerteilenummer und Hersteller |
| `LCSC` | LCSC-Bestellnummer (C…) |
| `Price (EUR, 500 pcs)` | Stückpreis in EUR für die Preisstaffel im Feldnamen (Standard 500 Stück), Euro-Preis direkt von LCSC; nur lokal, im Repository leer |
| `Package` | Bauform, z. B. `0402`, `SOT-23`, `SMD 3225-4P` |
| `Operating Temperature`, `Height` | Betriebstemperatur und Bauhöhe laut Datenblatt |
| bauteilabhängig | z. B. `Tolerance`, `Power`, `TCR`, `Technology`, `DC Bias @3.3V`; LED: `Color`, `Wavelength`, `Luminous Intensity`, `Forward Voltage`, `Forward Current (max)`, RGB zusätzlich `Configuration`; MOSFET: `Polarity`, `Drain-Source Voltage`, `Continuous Drain Current`, `RDS(on)`, `Gate Threshold Voltage`, `Gate Charge`, `Power Dissipation`, `Input Capacitance`; Taster: `Actuation`; Buchsen: `Mounting`; µC: `Flash`, `EEPROM`, `SRAM` … |

Werte, die im Datenblatt nicht stehen, sind mit `see datasheet` gekennzeichnet.

### Darstellung

- Schriftgröße von Referenz und Wert: 1,016 mm (40 mil), Ausnahmen siehe unten.
- Zusatzinfos, die im Schaltplan sichtbar sind (Package, Spannung, Leistung, MPN),
  stehen klein mit 0,762 mm in Violett direkt am Symbol:
  - Widerstand: Package und Leistung/Technologie seitlich
  - MLCC: Wert/Referenz links, Spannung/Package rechts, nah an den Platten
  - LED: Package links oben, Referenz rechts oben, Farbe mittig darunter
  - Taktgeber, Quarz (`Y`): Package rechts unten; Symbolname mit Lastkapazität (`XTAL_16MHz_3225_12pF`),
    der 32,768-kHz-Uhrenquarz hat nur 2 Pins (kein GND)
  - Taktgeber, Oszillator (`X`): Referenz und Frequenz oben rechts neben dem VDD-Pin, Package unten rechts;
    Pins OE links, OUT rechts, VDD oben, GND unten
  - Taktgeber, Resonator (`Y`): Quarzsymbol mit den beiden eingebauten Kondensatoren nach GND,
    Pin 1 links, Pin 3 rechts, GND (Pin 2) unten; Referenz, Frequenz und Package oben
  - Batteriehalter: MPN klein unter dem Text
- MLCC und ELKO haben kompakte Platten (Breite 3,05 mm, Pins weiterhin bei ±3,81 mm).
- LED-Pfeile zeigen in Richtung Kathode; das LED-Symbol ist 5,08 mm lang, Pin 1 = Kathode.
  RGB-LEDs: drei Dioden übereinander mit R/G/B-Beschriftung, Anschlüsse `RK/GK/BK` bzw. `RA/GA/BA`,
  gemeinsamer Anschluss `A` bzw. `K`.
- MOSFET: Referenz `Q` links oben (0,889 mm), Typ und Package senkrecht rechts am Symbol,
  Drain/Source auf x = 0 bei ±3,81 mm, Gate links bei −5,08 mm, Pinlänge 1,27 mm,
  mehrfache Source-/Drain-Pins liegen verdeckt auf dem sichtbaren Pin.
- Taster: Wert `SPST-TOP` (von oben betätigt) bzw. `SPST-SIDE` (seitlich), dazu Feld `Actuation` (Top/Side).
- Buchsen (USB, HDMI, DisplayPort): Referenz, Name und Einbaulage (`Mounting`: Horizontal/Vertical)
  schwarz in 1,778 mm oben im Gehäuse, Signale rechts, Schirm (`SHIELD`) links.
- Pin Header: Wert `Pin Header 1xNN THT`.
- Power-Symbole: kurzer Balken, Text 40 mil, 0,2 mm über dem Balken.
- Ground-Symbole: ein Balken, Text 40 mil direkt darunter.
- PWR_FLAG zeigt „PWR-IN“.
- ATmega88PA und ATmega328P haben identisches Symbol und identische Pinbelegung.
- Programmierport AVR-ISP: Pin 1 VCC, 2 SCK, 3 MISO, 4 MOSI, 5 RESET, 6 GND.
  ARM-SWD: Cortex-Debug-Belegung 2×5, Raster 2,54 mm.

---

## Footprints und 3D-Modelle

- Standard-Footprints sind **unveränderte Originale aus den KiCad-Bibliotheken 10.0.8**
  (gitlab.com/kicad/libraries). Einzige Änderung: Der 3D-Pfad zeigt auf
  `${KICAD_LIBRARY}/3dmodels/<Bibliothek>.3dshapes/...`.
  Sie werden mit *Bibliothek laden* im Programm KiCad Engineering Desktop heruntergeladen.
- Eigene Footprints (nach Herstellerzeichnung bzw. Hersteller-Landpattern):
  - **Batterie**: drei CR2032-Halter
  - **Shunt**: R_Shunt 1206/2512 (mit KiCad-3D-Modellen)
  - **Diode**: D_SMB-FL (flache SMB-Bauform)
  - **LED**: OSRAM DURIS E 2835, RGB-LEDs Yongyu SZYY1616 und SZYY1209, TUOZHAN 3528 (PLCC-4),
    Nationstar FM-3510 Side-View (Licht tritt an der Vorderkante +Y aus, Anschlüsse hinten)
  - **Microcontroller**: Für einige KiCad-Footprints gibt es kein exakt passendes STEP-Modell; sie verwenden das Modell
    des nächstgelegenen KiCad-Gehäuses (QFN-64 EP4.1, UQFN-20 EP1.85, QFN-40 EP3.6, QFN-48 EP5.15). Für QFN-60 und QFN-80 (RP2350/RP2354)
    hat KiCad gar kein 3D-Modell, dafür gibt es eigene .wrl-Modelle. QFN-64 9 × 9 mm für ATmega128RFA1 nach Atmel-Gehäusezeichnung „PI“ (Exposed Pad 5,65 × 4,75 mm,
    Pads 0,25 × 0,8 mm), eigenes 3D-Modell (.wrl)
  - **Taktgeber**: Oszillator 3225 nach SCTF-Lötpad (Pads 1,2 × 0,95 mm), 3D-Modell vom KiCad-Quarz 3225;
    Oszillator 2016 nach YXC-Lötpad (Pads 0,9 × 0,8 mm, wie der KiCad-Quarz 2016), 3D-Modell vom KiCad-Quarz 2016;
    Resonator Murata CSTNE 3,2 × 1,3 mm (Pads 0,4 × 1,9 mm, Raster 1,2 mm nach Murata-Katalog P16E) mit eigenem 3D-Modell (.wrl);
    für den KiCad-Footprint CSTCR 4,5 × 2,0 mm gibt es kein KiCad-3D-Modell, daher eigenes .wrl
  - **Mechanik**: Fiducial 1 mm (Maske 2 mm), Testpunkt Ø 1 mm,
    Programmier-Kontaktfelder 1×6 und 2×5 (unbestückt, für Nadeladapter), runde Pads Ø 1,9 mm,
    als THT-Variante (Bohrung 1,0 mm) und als reine SMD-Variante (`_SMD`)
  - **Sicherung**: Polyfuse 1206/1812/2920 (mit KiCad-3D-Modellen), Sicherungshalter 5×20 mm und Mini-Flachsicherung
  - **Steckverbinder**: Pin Header 1×10/1×15/1×20 mit runden Pads (Nano-kompatibel), Faston-Flachstecker,
    USB-A/USB-C/HDMI/DisplayPort; Einbaulage: Buchsenöffnung zeigt nach +Y
    (Platinenkante, im Footprint als „PCB edge“ markiert)
  - **Taster**: TS-1187A, K2-1102SP, SKRP, SKPM, TS36CA
- 3D-Modelle: `.step` aus den KiCad-Paketen. Wo KiCad kein Modell hat, gibt es selbst erstellte,
  vereinfachte `.wrl`-Modelle (Batteriehalter, Buchsen, Taster, Sicherungshalter, Faston,
  OSRAM-2835- und RGB-LEDs). D_SMB-FL nutzt das KiCad-Modell D_SMB, flach skaliert.
- Fiducial, Testpunkt und Programmier-Kontaktfelder haben bewusst kein 3D-Modell.

---

## Datenblätter

- Ablage: `datasheets/<Bibliothek>/<Hersteller>_<Teil>_<LCSC>.pdf`
  (ältere Einträge teils ohne LCSC-Nummer bzw. als Serien-Datenblatt)
- Jedes Symbol verweist im Feld `Datasheet` auf die lokale Datei, im Feld `Datasheet URL`
  auf die Online-Quelle.
- Quelle ist meist LCSC (`datasheet.lcsc.com`), einzelne direkt vom Hersteller
  (z. B. FOJAN, MPD, Molex). Das Molex-Datenblatt blockiert Skript-Downloads und muss bei Bedarf
  im Browser gespeichert werden.

---

## Preis-, Lager- und Statusfelder

Diese Felder stehen in den Symbolen und werden vom Programm KiCad Engineering Desktop gepflegt
(*Preise prüfen*); die Preisberichte liegen beim Programm, nicht in der Bibliothek.

**Preise und Lagerbestände werden nicht hochgeladen.** Die Werte der Felder `Price …` und `Stock …`
bleiben nur in der lokalen Arbeitskopie; ein Git-Filter leert sie beim Hochladen (siehe [Git](#git)).
Die Felder selbst bleiben in den Symbolen stehen. Nach einem frischen Klonen oder wenn ein Pull eine
Symboldatei ersetzt, sind die Felder dieser Datei leer, bis *Preise prüfen* sie wieder füllt.
Das eigene Lager liegt ohnehin nicht in der Bibliothek, sondern beim Programm
(`%APPDATA%\KiCadEngineeringDesktop\stock.json`).

| Feld | Inhalt |
|---|---|
| `Price (EUR, 500 pcs)` | Stückpreis bei LCSC in EUR; die Preisstaffel steht im Feldnamen (bei anderer Menge z. B. `Price (EUR, 1000 pcs)`) · nur lokal |
| `Stock (LCSC)` | Lagerbestand bei LCSC als „Stück (Datum)“ · nur lokal |
| `Mouser`, `Price Mouser (EUR, 500 pcs)`, `Stock (Mouser)` | optional: Bestellnummer (wird hochgeladen), Preis und Lager bei Mouser (nur lokal) |
| `Lifecycle` | Bauteilstatus: **Mass Production**, **NRND** (nicht für Neuentwicklungen), **EOL** (abgekündigt), **Gesperrt** |
| `Lifecycle Source` | Herkunft des Status (Mouser/LCSC automatisch, `Benutzer` = von Hand gesetzt, bleibt erhalten) |

---

## Projektvorlage und Zeichnungsrahmen

**Vorlage „Standard“** (`templates/Standard`, in KiCad unter *Datei → Neues Projekt aus Vorlage*):

- Zeichnungsrahmen `${KICAD_LIBRARY}/drawing_sheets/Standard_Frame.kicad_wks` für Schaltplan und Platine
- Querverweise an globalen Labels eingeschaltet, Format `[Seite]`
  (Präfix `[`, Suffix `]`, keine Kurzform, eigene Seite nicht angezeigt)
- Standard-Textgröße für neue Labels und Texte: 40 mil
- Schriftfeld mit Platzhaltern für Titel, Datum, Firma, Revision, Gezeichnet/Geprüft/Freigegeben

Die Projekte selbst (`Dokumente\KiCad\Projekte`) gehören nicht zu diesem Repository.

---

## Arbeitsabläufe

### Neues Bauteil anlegen

1. Bauteil bei LCSC auswählen (C-Nummer).
2. Symbol mit allen Feldern in der passenden Bibliothek anlegen (siehe
   [Konventionen](#konventionen-für-symbole)), Preis- und Lagerfelder anlegen (gefüllt werden sie lokal
   mit *Preise prüfen*), Werte aus dem Datenblatt prüfen.
3. Footprint: KiCad-Original übernehmen oder nach Herstellerzeichnung erstellen,
   Pinbelegung mit dem Datenblatt abgleichen.
4. Datenblatt nach `datasheets/<Bibliothek>/` legen, eigenes 3D-Modell nach `3dmodels/<Bibliothek>.3dshapes/`.
   KiCad-Footprints, -Modelle und Datenblätter, die nachgeladen werden sollen, in die Ladeliste des Programms eintragen.
5. Neue Bibliothek? → Symboldatei, `.pretty`-, `.3dshapes`- und Datenblatt-Ordner gleich benennen und
   in KiCad global eintragen (Pfad über `${KICAD_LIBRARY}`).
6. Tabelle [Bibliotheken](#bibliotheken) ergänzen, committen.

### Symbol von Hand ändern

1. Symbol-Editor öffnen, Symbol bearbeiten, speichern (die Datei in `symbols/` wird direkt geändert).
2. Im Schaltplan: *Werkzeuge → Symbole aus Bibliothek aktualisieren …*.
   Vorsicht, wenn sich Pin-Positionen geändert haben: Leitungen können sich lösen.
3. Committen und pushen.

### Bauteil löschen

1. Symbol aus der Bibliothek löschen, Eintrag aus der Ladeliste des Programms entfernen.
2. Die PDF-Datei in `datasheets/` von Hand löschen (`git rm`).
3. Schaltpläne, die das Symbol noch verwenden, behalten ihre eigene Kopie. Der ERC meldet,
   dass das Symbol in der Bibliothek fehlt oder nicht mehr übereinstimmt.

---

## Git

Ablauf: `git pull` → bearbeiten → `git add` → `git commit` → `git push`
(mit Git GUI, Git Bash oder im Programm KiCad Engineering Desktop).

- **`.gitattributes`**: Textdateien liegen im Repository mit LF, in der Arbeitskopie unter Windows
  mit CRLF (so speichert auch KiCad). `.step`, `.stp`, `.wrl` werden nicht umgewandelt, `.pdf` ist binär.
  Optional kann Git LFS für 3D-Modelle aktiviert werden (Zeilen in `.gitattributes`).
- **Zeilenende-Warnungen** (`LF will be replaced by CRLF`), die Git GUI als „Index Error“ anzeigt,
  mit `git config core.safecrlf false` abschalten (einmalig in Git Bash im Ordner `LIBRARY`;
  *KiCad einrichten* im Programm setzt es automatisch).
- **Preis- und Lagerfelder** (`.gitattributes` → `filter=kicad-supplier-data`, Regel in
  `.gitfilters/strip-supplier-data.sed`): Beim Vormerken (`git add`, auch über *Hochladen* im Programm)
  werden die Werte aller Felder `Price …` und `Stock …` in `*.kicad_sym` geleert. Die Arbeitskopie
  wird nicht verändert, und reine Preis-/Lageränderungen erscheinen nicht mehr als Änderung.
  Der Filter muss **auf jedem Rechner einmal eingerichtet** werden: `.gitfilters\einrichten.cmd`
  ausführen oder in Git Bash im Ordner `LIBRARY`:
  ```
  git config filter.kicad-supplier-data.clean "LC_ALL=C sed -E -f .gitfilters/strip-supplier-data.sed"
  git add --renormalize symbols
  ```
  Ohne eingerichteten Filter würden die Preise wieder mit hochgeladen. Prüfen: `git config --get filter.kicad-supplier-data.clean`.
- **`.gitignore`**: KiCad-Sicherungen (`*.bak`, `*-backups/`, `_autosave-*`, `~*.lck`,
  `fp-info-cache`).
- **Große Dateien**: `datasheets/Kondensator/HRE_CSA0603X5R105K500JT.pdf` ist ca. 56 MB.
  GitHub warnt ab 50 MB und lehnt Dateien ab 100 MB ab.

---

## KiCad-Hinweise

- Symbole werden in jedem Schaltplan als Kopie gespeichert. Änderungen in der Bibliothek
  kommen erst über *Symbole aus Bibliothek aktualisieren* in den Schaltplan.
  Ob ein Symbol noch in der Bibliothek existiert oder abweicht, zeigt der ERC.
- Voreinstellen lassen sich nur Textgröße, Label-Abstand, Rahmenabstand globaler Labels,
  Überstrich-Abstand und Querverweis-Format (*Schaltplan einrichten → Formatierung*).
  Kursiv, fett, Ausrichtung und Form der Labels werden pro Label gespeichert und lassen sich
  nachträglich gesammelt ändern (*Bearbeiten → Text- und Grafikeigenschaften bearbeiten …*
  oder mehrere Labels markieren und im Eigenschaften-Panel ändern).
- Die Standard-Textgröße gilt für lokale Labels, globale Labels und Texte gemeinsam.
- Bibliotheken, die gerade im Symbol-Editor geöffnet sind, nach Änderungen von außen (z. B. durch
  das Programm oder einen Pull) ohne Speichern schließen und neu laden, sonst überschreibt KiCad die neue Fassung.

---

## Versionen

Versionsnummern: Bei jeder neuen Version wird die letzte Stelle hochgezählt (0.1.0 → 0.1.1 → 0.1.2 …).

| Version | Datum | Änderungen |
|---|---|---|
| 0.1.0 | 09.12.2026 | erste Version: Symbole, Footprints, 3D-Modelle, Datenblätter, Projektvorlage, Zeichnungsrahmen; Preise und Lagerbestände bleiben lokal (Git-Filter in `.gitfilters/`, Einrichtung mit `einrichten.cmd`) |
