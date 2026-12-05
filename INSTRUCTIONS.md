# Setup instructions

Do the steps in order. First unzip `HyperOS4_Small_Fixes_v1.zip` and copy everything in its `modules` folder into your `platform-tools` folder. Every command below runs on your PC from inside that folder.

* **Windows PowerShell:** type `./adb`
* **Mac or Linux:** type `adb` (or `./adb` if you run it from the folder)

## 1. Connect to the phone over WiFi

1. On the phone: **Settings → About phone**, tap the OS version 7 times to unlock Developer options.
2. **Developer options:** turn on **USB debugging**, **USB debugging (Security settings)**, **Install via USB** and **Wireless debugging**.
3. In Wireless debugging, tap **Pair device with pairing code**. Keep that popup open and run, with the IP, port and code it shows:
   ```
   ./adb pair 192.168.1.52:PAIRPORT CODE
   ```
4. Connect using the port on the main Wireless debugging screen:
   ```
   ./adb connect 192.168.1.52:PORT
   ```

The port changes after every reboot. Check the Wireless debugging screen and connect again.

If pairing keeps failing with "protocol fault", the PC cannot reach the phone. Put both on the same WiFi, allow Terminal under Local Network on a Mac, or use a USB cable.

## 2. Give ADB full root

In **ReSukiSU → Superuser → Shell**, set the profile to full root with all capabilities. Test it:
```
./adb shell su -c "chown root:root /data/local/tmp; echo FULLROOT_OK"
```

## 3. Install the Vector module

```
./adb install -r HyperOS_Fixes_Vector_v9.apk
```
In **Vector**, turn on the module (it shows as **Mi Music Widget Pinner**) and tick these in its scope. Turn on "show system apps" to find them.

| Tick | Package | What for |
|---|---|---|
| Mi Music | `com.miui.player` | widget popup |
| System launcher | `com.miui.home` | resizable Mi Music widgets |
| System UI | `com.android.systemui` | lock screen notifications, carrier names, Circle to Search |
| Google | `com.google.android.googlequicksearchbox` | Pixel disguise |
| Gemini | `com.google.android.apps.bard` | Pixel disguise |
| Xiao Ai | `com.miui.voiceassist` | gesture bar long press opens Circle to Search |

Leave **System Framework** unticked. It is not needed.

## 4. Install the ReSukiSU modules

Copy each zip to the phone, then install it from **ReSukiSU → Modules → Install**:
```
./adb push CTS_Enabler.zip /sdcard/Download/
```
* `CTS_Enabler.zip`: needed for Circle to Search.
* `Global_Region_v2.zip`: optional. Only for the international Themes store. It can stop the Mi Music widget popup from working, so turn it off if that matters to you.

Reboot after installing.

## 5. Circle to Search on the gesture bar

**Settings → Home screen → System navigation → Press and hold the gesture line** → choose **XiaoAi screen recognition**. The module turns that into Circle to Search.

Check that the service is running:
```
./adb shell "service list | grep contextual_search"
```
To add the tile: pull down Quick Settings → **Edit** → drag in **Circle to Search**.

## 6. Your own icons (optional)

1. Make an icons file from a theme you own:
   ```
   python tools/mtz_to_icons.py mytheme.mtz
   ```
2. Unzip `Icons_Keeper_Template.zip`, put the new `icons` file next to `service.sh`, and zip the folder contents again.
3. Install the zip in ReSukiSU and reboot. Icons apply about 20 seconds after startup.

Installing a second Icons Keeper zip replaces the first, so you can switch packs any time. Do not apply themes from the Themes app while it is on, or it will switch the icons back within a minute.

## 7. Mi Music widgets (optional)

Pick a widget, open Mi Music, tap **Add** in the popup, then clear the setting so the popup stops showing:
```
./adb shell 'su -c "settings put global cl_pinwidget MusicPlayAndRecommendWidgetProvider"'
./adb shell 'su -c "settings delete global cl_pinwidget"'
```
Widget names: `MusicSmallWidgetProvider`, `MusicMiddleWidgetProvider`, `MusicBigWidgetProvider`, `MusicPlayIconWidgetProvider`, `MusicRecommend2x2WidgetProvider`, `MusicPlayAndRecommendWidgetProvider`, `MusicPlaybackSearchWidgetProvider`.

## 8. One time settings fixes

Run any you need. They don't need a module.

```
# Google autofill instead of Xiaomi passwords
./adb shell 'su -c "settings put secure autofill_service com.google.android.gms/com.google.android.gms.autofill.service.AutofillService"'

# Show silent notifications on the lock screen
./adb shell 'su -c "settings put secure lock_screen_show_silent_notifications 1"'

# Stop the ROM verifier popup (undo with: pm enable com.romverifier.notify)
./adb shell 'su -c "pm disable-user --user 0 com.romverifier.notify"'

# Show your Mi Music widgets in the system (if missing after install)
./adb shell 'su -c "pm enable com.miui.player/.widget.MusicBigWidgetProvider"'
```

## Undo everything

* Turn off the modules in ReSukiSU and Vector, then reboot.
* If the phone won't boot properly, hold **Volume Down** while it starts (safe mode, all modules off).

## Testing lock screen notifications

Lock the phone, then send five test notifications at once:
```
./adb shell "cmd notification post -S bigtext -t 'Stack 1' s1 'First'; cmd notification post -S bigtext -t 'Stack 2' s2 'Second'; cmd notification post -S bigtext -t 'Stack 3' s3 'Third'; cmd notification post -S bigtext -t 'Stack 4' s4 'Fourth'; cmd notification post -S bigtext -t 'Stack 5' s5 'Fifth'"
```
They should stack on the lock screen. Once you unlock, they leave the lock screen but stay in the notification shade. That is normal HyperOS behaviour.
