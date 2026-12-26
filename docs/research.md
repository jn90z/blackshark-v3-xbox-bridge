# Research baseline

## Verified public references

- [Razer EU declaration](https://dl.razerzone.com/en/compliance/RZ04-0541%20RAZER_EU%20DoC%202025.pdf): both PC and Xbox SKU families use headset model RZ04-0541 and dongle model RC30-0540. Regulatory model equivalence is **not** proof of identical firmware, populated components or pairing compatibility.
- [FCC internal photos](https://fccid.io/RWORC300540/Internal-Photos/Internal-Photos-8497845), [external photos](https://fccid.io/RWO-RC300540/External-Photos/External-Photo-8497846), and [model declaration](https://fccid.io/RWORC300540/Letter/Model-Declaration-Letter-8497873). PCB comparison remains pending.
- [Official PC support](https://mysupport.razer.com/app/answers/detail/a_id/15471) and [Xbox downloads](https://mysupport.razer.com/app/answers/detail/a_id/20962). Both list the pairing utility; firmware packages differ. Cross-flashing is not supported.
- [Microsoft MS-GIPUSB](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-gipusb/e7c90904-5e21-426e-b9ad-d82adeee0dbc): protocol includes audio and voice transport; authentication remains a barrier to native console USB interoperability.
- [Razer community report](https://insider.razer.com/razer-support-45/cant-connect-blackshark-v3-with-to-xbox-series-x-86421): one V3 owner reported failure with a separately acquired Xbox dongle. This is anecdotal, not definitive.

## Open-source prior art
| Project | Scope |
| --- | --- |
| [blackshark-control](https://github.com/mehmetbayoglu/blackshark-control) | Standard V3 and Pro settings, including PC dongle IDs 1532:057A and 1532:0577 |
| [OpenRazer](https://github.com/openrazer/openrazer) | Community Razer Linux driver; V3-related PR 2794 |
| [RiskRunner0/blackshark-linux](https://github.com/RiskRunner0/blackshark-linux) | Rust user-space driver for related Pro PC/Xbox models |
| [AlpSha/blackshark-v3-pro-xbox-linux](https://github.com/AlpSha/blackshark-v3-pro-xbox-linux) | Pro Xbox dongle in USB mode, Airoha AB1571D/RACE read commands; do not assume the standard V3 uses the same chipset |
| [xone](https://github.com/medusalix/xone) | Linux host driver for Xbox GIP accessory communication; not a console-side generic headset bridge |

No confirmed successful PC-to-Xbox conversion of the target model was located. No directly applicable publicly indexed GitLab project was found.

## Proposed bench record
Record detected VID/PID, USB interface identifiers, dongle label/model and firmware version when known. Keep serial numbers, full unique instance identifiers and firmware images out of public commits. First verify the existing setup still works on PC. Capture only read-only diagnostics; no raw protocol writes or updater execution in this phase.
