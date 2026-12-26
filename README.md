# BlackShark V3 Xbox Bridge

Independent research and interoperability project for the Razer BlackShark V3 (PC edition) and Xbox Series X|S. The objective is wireless game audio **and headset microphone** without replacing the headset.

**Status:** experimental; no successful Xbox conversion or hardware bridge has been demonstrated yet.

## Target hardware
- PC headset SKU: `RZ04-05410100-R3U1`; Xbox counterpart: `RZ04-05410200-R3U1`.
- Regulatory model: `RZ04-0541`; dongle family: `RC30-0540`.
- Expected PC wired USB ID: `1532:0579`; wireless dongle: `1532:057A` (community-reported; verify on actual hardware).

## First bench test (Windows PowerShell 5.1+)
Plug in the original wireless dongle. Turn the headset on and set it to 2.4 GHz mode.

```powershell
.\tools\Get-BlackSharkDevices.ps1
```

The planned utility will query present Windows PnP devices and prints JSON. It does not open USB endpoints, send HID messages, edit drivers, flash firmware, or require elevation under normal Windows settings. Device-instance suffixes are omitted by default to avoid publishing serial identifiers. Output is a PnP inventory, **not** a firmware or USB descriptor dump.

## Roadmap

### Phase 1 — Research and identification
- [x] Identify target PC and Xbox SKUs and regulatory records.
- [x] Locate related open-source projects and published protocol references.
- [ ] Implement read-only device inventory utility.
- [ ] Run the inventory on the target hardware and confirm VID/PID and interfaces.
- [ ] Obtain full USB descriptors and identify chipset/firmware using safe, documented read operations.

### Phase 2 — Feasibility
- [ ] Compare official PC and Xbox firmware package manifests and hashes offline; do not install either.
- [ ] Compare dongle PCB photographs and component population.
- [ ] Determine genuine cross-edition pairing compatibility; do not force cross-flash.
- [ ] Record blockers and choose architecture.

### Phase 3 — Controller audio bridge (fallback)
- [ ] Prototype bidirectional analog audio to USB host routing with level conditioning and DC isolation for the controller microphone input.
- [ ] Test stereo game audio, Razer mic, in-game chat, noise, round-trip latency and reconnect behavior.
- [ ] Evaluate low-cost embedded implementation.

## Research notes
See [docs/research.md](docs/research.md). Related products' results are not proof of compatibility with this model.

## Safety and scope
Current work is inspection only. Do not bypass Xbox accessory authentication, overwrite firmware, or modify pairing state. A controller headset-jack bridge uses standard supported analog audio rather than console USB authentication. No Razer or Microsoft firmware is bundled. This project is not affiliated with either company.
