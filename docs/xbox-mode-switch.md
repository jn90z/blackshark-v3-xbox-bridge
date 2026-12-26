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
