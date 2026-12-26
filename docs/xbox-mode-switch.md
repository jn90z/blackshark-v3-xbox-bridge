# Xbox mode switch investigation

## Evidence confirmed by public sources

- [Razer product FAQ](https://www.razer.com/console-headsets/razer-blackshark-v3-for-xbox): the dongle switch selects USB for PC/PlayStation or Xbox for Xbox consoles. The headset uses HyperSpeed 2.4 GHz in either case.
- [FCC internal photo exhibit 8497845](https://fccid.io/RWORC300540/Internal-Photos/Internal-Photos-8497845): listed as 10 pages; actual pages were not retrieved (official FCC host returned HTTP 403; mirror verification prevented automated access). Separate PC/PS and Xbox block diagrams and operational descriptions are listed, but their contents are confidential.
- [OpenRazer issue 2733](https://github.com/openrazer/openrazer/issues/2733): public descriptor capture for RC30-0540, PC dongle PID 057A. Full speed USB 2.0, six interfaces, two audio playback streams, one mono mic stream and HID. This is a third-party capture, not a measurement of the owner's unit.
- [OpenSynapse supported devices](https://github.com/A1mAssist/OpenSynapse/blob/main/docs/SUPPORTED_DEVICES.md) and [Valkyrie service](https://github.com/A1mAssist/OpenSynapse/blob/main/src/OpenSynapse.Windows/Devices/RazerValkyrieHeadsetService.cs): lists PC and Xbox editions and maps both to a common Windows-side 64-byte vendor control family. This does not establish RF pairing compatibility, identical PCB hardware, or the Xbox-position USB descriptor.
- Firmware catalog reports same version/rounded package size for PC and Xbox [PC 1.4.0](https://www.touslesdrivers.com/index.php?v_code=86888&v_langue=en&v_page=23), [Xbox 1.4.0](https://www.touslesdrivers.com/index.php?v_code=86890&v_langue=en&v_page=23). Both packages are listed as 32.2 MB. Their filenames differ; actual binaries were not downloaded or compared.

| Interface | PC | Xbox edition (reported PC-side IDs; actual Xbox-position enumeration unknown) |
|---|---|---|
| Wired headset | 1532:0579 | 1532:0A51 |
| Dongle | 1532:057A | 1532:0A58 |
| Updater basename | RazerBlackSharkV3_0579057A | RazerBlackSharkV3Xbox_0A510A58 |

## Hypotheses and tests

1. Switch could select firmware personality through a GPIO. This is not established.
2. Switch could control a separate controller/multiplexer or accessory hardware. This is not established.
3. Separate firmware/configuration and Xbox accessory authentication may be necessary even if RF hardware and PCB are shared.

Needed next: actual FCC photo pages; both official same-version updater binaries for offline static comparison only (do not run or flash); actual Xbox dongle USB descriptors in both switch positions; optional non-destructive powered-off continuity mapping after hardware is identified.

Do not short unknown pads, impersonate a licensed device, force cross-flash or change pairing state. The exact switch nets and presence of Xbox-capable hardware remain unknown.

## Expanded prior art and vendor statement

- [Razer Support, September 17, 2026](https://insider.razer.com/razer-support-45/difference-between-the-blackshark-v3-pro-pc-version-and-xbox-version-91444): the **V3 Pro** PC dongle reportedly lacks Xbox console security chips, while the Xbox dongle has a compatibility switch. This is unusually direct evidence against a switch-only conversion on the Pro; it is not confirmation of the standard V3 BOM.
- [SteelSeries dongle modes](https://support.steelseries.com/hc/en-us/articles/36627961197965-Why-is-my-headset-detected-as-XBOX-controller-on-PC-X-series-headsets-dongle-modes): Xbox-position dongles may enumerate as an Xbox controller on Windows. Its [transmitter compatibility statement](https://support.steelseries.com/hc/en-us/articles/360058073791-Which-wireless-transmitter-will-work-with-my-headset) rules out cross-edition dongle swaps for its models.
- [Audeze-hosted Penrose coverage](https://www.audeze.com/blogs/publication-reviews/the-verge-announces-new-audeze-penrose-gaming-headset) describes equivalent headsets with different PC and Xbox dongles; later [Maxwell FAQs](https://support.audeze.com/hc/en-us/articles/11454018172173-Maxwell-FAQs) report differences in hardware, firmware and licensing, and [warn against cross-edition dongle pairing](https://www.audeze.com/products/replacement-maxwell-usb-dongle). Each platform family must be evaluated independently.
- [RACE Toolkit](https://github.com/auracast-research/race-toolkit) is independent Airoha protocol research including device metadata queries over USB HID, BLE and RFCOMM. Only ordinary device identification is a candidate for this project; no vulnerability exploitation or firmware writes.
- [Razer RACE protocol](https://github.com/intech/razer-race-protocol) documents related Kraken V4/AB1568 headset control (not Xbox compatibility).
- [Audeze Maxwell Battery Tray](https://github.com/DByte308/audeze-maxwell-battery) uses RACE metadata on both Xbox and non-Xbox receiver editions, an example that shared control protocols do not prove console compatibility.

User-provided FCC screenshots show a main PCB marked GW136_Dongle_V1.1 (2024-11-22), an Airoha AB1571D-family chip, and a small separate switch board with two apparent spring contacts. The switch board's electrical nets, chipset suffix, board variant of the close-up, and any extra security IC on the main PCB have not been verified. No screenshot is reproduced here.

Priority: compare both faces of the PC and Xbox main PCBs and identify any additionally populated IC. Keep switch continuity and mode-selection observations separate from Xbox accessory authentication. No confirmed successful BlackShark V3 PC-to-Xbox conversion was found.
