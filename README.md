**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

## Notes

Thanks to [elyosh](https://github.com/elyosh) for OpenXW, the open-source
reimplementation of Star Wars: X-Wing that this port is built on, and
for the aeron framework it uses.

This port runs the 1993 DOS / 1998 Windows edition of X-Wing (including
the Collector's Series tours: Imperial Pursuit and B-Wing), natively on
aarch64 with Vulkan. Game data is NOT included — you must provide your
own legally owned copy (see the install instructions in port.json).

Features added for handheld play:
- Brightness slider (Video settings, 50–300%) that brightens every scene
- Fn (guide) button takes screenshots (frontscreen / moviescreen /
  flightscreen BMPs in conf/TotallyOpen/OpenXW/)
- Abort Mission from the in-flight settings menu (Game page, top)
- Start pauses, Select opens the settings menu
- D-pad pages through the pilot list in the register

## Controls

| Button | Action |
|--|--|
| Left / Right analog | Mouse cursor |
| A | Left click / fire |
| B | Right click |
| X | Space |
| Y | Enter |
| Start | Enter / pause |
| Select | Escape / settings menu |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Arrow keys / pilot list paging |
| Fn (guide) | Screenshot |

## Compile

git clone https://github.com/elyosh/OpenXW.git
cd OpenXW
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DXW_VERSION=0.50
cmake --build build --target OpenXW -j4
