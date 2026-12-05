# HyperOS 4.0 Small Fixes (ported ROM, Xiaomi 11 Ultra)

A set of root modules that fix things that break or stay locked when you run a HyperOS 4.0 China ROM ported from the Xiaomi 18 Pro Max and 15 Pro onto another phone. Everything was built and tested on a Xiaomi 11 Ultra (codename `star`) running `OS4.0.31.0.XEOCNXM`, Android 17.

Everything is in one download: **[HyperOS4_Small_Fixes_v1.zip](HyperOS4_Small_Fixes_v1.zip)**. Step by step setup is in **[INSTRUCTIONS.md](INSTRUCTIONS.md)**.

## What gets fixed

| Problem | Fix | File |
|---|---|---|
| Circle to Search missing | Turns on the Android Circle to Search service and makes **press and hold on the gesture bar** open it. Also adds a Quick Settings tile and an app icon | `CTS_Enabler.zip` + `HyperOS_Fixes_Vector_v9.apk` |
| Lock screen only shows notifications from Chinese apps | Removes the China allow list, so X, Gmail and every other app stack on the lock screen. Your own per app switches still work | `HyperOS_Fixes_Vector_v9.apk` |
| Only a stray "\|" at the top left of the lock screen | The two SIM carrier names had zero width because of the camera hole. The fix gives them room, so "MTN \| glo" shows again | `HyperOS_Fixes_Vector_v9.apk` |
| Themes app says "server cannot be reached" and won't apply your own icons | Icons Keeper applies icons from any .mtz theme without the Themes app, and puts them back if HyperOS resets them | `Icons_Keeper_Template.zip` + `tools/mtz_to_icons.py` |
| Mi Music widgets missing from the widget list | Opens the "add widget" popup for Mi Music widgets and lets you resize any of them | `HyperOS_Fixes_Vector_v9.apk` |
| Themes store stuck in Chinese | Makes the ROM report a Global build (region Nigeria) | `Global_Region_v2.zip` (optional) |
| Google app treats the phone as a Chinese device | Shows the Google app and Gemini a Pixel 9 Pro with a Global region. Nothing else on the phone sees this | `HyperOS_Fixes_Vector_v9.apk` |

Settings changes made over ADB during the same work (Google autofill, lock screen notification switches, turning off the ROM verifier popup) are listed in INSTRUCTIONS.md so you can repeat them.

## What you need

* A rooted phone with **ReSukiSU** (or KernelSU / Magisk) for the `.zip` modules
* **Vector** (or LSPosed) for the `.apk` module
* **ADB Platform Tools** version 1.0.41 or newer on your PC, from https://developer.android.com/tools/releases/platform-tools
* **Google app** installed and set as the default assistant (for Circle to Search)
* Python 3, only if you want to make an icons file with `mtz_to_icons.py`

## Not included, and why

* **Icon packs.** The two packs used during testing came from themes made by other people, so they are not shared here. Use the template with a theme you own.
* **Font module.** Not built yet.
* **English translation overlay for Settings.** It changed text that the ROM never shows, so it was dropped.
* **Gemini as default assistant.** Still not working. The disguise reaches the Google app and Gemini, but Google decides this on its own servers. Google Play services is left alone on purpose, because changing it can break Google Wallet and banking apps.

## Safety

All hooks catch their own errors and stop quietly if something on your ROM is different. If the phone ever acts up after a reboot, hold **Volume Down** while it starts. That boots ReSukiSU safe mode with every module off, and you can remove the one causing trouble.

## Source

The Vector module is written directly in smali and assembled with Apktool. The source is in `src/`. Feel free to read it before you install.
