# Physical-phone capture guide

Capture the screenshots and 30-second clip on **one physical phone**. This folder structure contains placeholders until the real files are captured. Run the commands from the project root.

## Install and reset

1. Enable USB debugging on an Android phone and connect it over USB. Accept the debugging prompt on the phone. Use USB so that you keep access when Wi-Fi and mobile data are off.
2. Build and install the debug APK so the bug icon and one-shot failure controls are available. If more than one device is listed, add `-s <serial>` after `adb`.

   ```sh
   flutter pub get
   flutter build apk --debug
   adb devices
   adb install -r build/app/outputs/flutter-apk/app-debug.apk
   adb shell am start -n com.eastodev.notice101/.MainActivity
   ```

3. Use portrait orientation. Close notifications or other overlays before capturing. In the app, choose **Light**, English, and **Debug Controls → Reset mock data & storage**. Let the board finish loading. Before each empty or failed-save demonstration, reset as needed so an unread card is available.
4. Use the phone's screenshot shortcut or ADB. Substitute the filename from the matrix each time.

   ```sh
   adb shell screencap -p /sdcard/notice101-capture.png
   adb pull /sdcard/notice101-capture.png screenshots/01-notices-en-light.png
   ```

## Screenshot checklist

| Status | File under `screenshots/` | How to reach the state |
| --- | --- | --- |
| [ ] | `01-notices-en-light.png` | English and Light. Let the list load with unread notices visible. |
| [ ] | `02-expanded-en-light.png` | Open an unread notice. Capture the body and changed unread count on the same screen. |
| [ ] | `03-save-failed-en-light.png` | Reset if needed. Turn on **Fail next save once**, open an unread card, and capture the rollback snackbar before it dismisses. |
| [ ] | `04-loading-en-light.png` | Force-stop, then relaunch online. Capture the skeleton within the first five seconds. |
| [ ] | `05-empty-en-light.png` | Turn on **Simulate empty response**, dismiss the debug sheet, and wait for the empty screen. Turn the option off afterward. |
| [ ] | `06-offline-en-light.png` | Turn off Wi-Fi and mobile data, force-stop the app, and relaunch. Wait for the load error and capture Retry. Restore connectivity and tap **Retry** to verify recovery. |
| [ ] | `07-unread-caught-up-en-light.png` | Tap **Mark all read**, let the save complete, and select **Unread**. |
| [ ] | `08-notices-en-dark.png` | Reset the data and switch to **Dark**. Capture the populated board. |
| [ ] | `09-notices-bn-light.png` | Switch to Bengali and **Light**. Capture localized notices and controls. |
| [ ] | `10-expanded-bn-dark.png` | Choose **Dark** in Bengali and expand a card. Capture the localized body. |
| [ ] | `11-large-text-bn.png` | Set the phone's font size to 200% if supported. Scroll to and expand a Bengali notice, then capture it without clipping. Record the actual scale if the phone offers a different maximum. |

Force-stop and relaunch commands for the loading, offline, and persistence checks:

```sh
adb shell am force-stop com.eastodev.notice101
adb shell am start -n com.eastodev.notice101/.MainActivity
```

For persistence, read one card, wait for the save, then force-stop and relaunch without resetting or clearing app storage. Check that its New badge stays gone and the count stays reduced. Record the phone model, Android version, and observed results in the submission notes.

## Record the 30-second demo

Start on the English Light board with unread notices visible. Prepare the debug controls before recording so **Fail next save once** is easy to reach. Hide notifications and keep the phone unlocked.

```sh
adb shell screenrecord --time-limit 30 /sdcard/notice101-demo.mp4
adb pull /sdcard/notice101-demo.mp4 demo/notice101-demo.mp4
```

| Time | Action |
| --- | --- |
| 0–5 s | Show the board and switch between All and Unread. |
| 5–10 s | Open an unread notice and show its expanded content and lower count. |
| 10–19 s | Arm **Fail next save once**, open another unread card, and show the rollback snackbar and Retry. |
| 19–25 s | Tap Retry, then mark the remaining notices read and show the Unread caught-up state. |
| 25–30 s | Switch to Bengali and Dark and show the localized board. |

After capture, play the clip and confirm that it lasts 30 seconds and that the rollback and Retry are readable. Open each image and check it against the matrix. Add the actual media files to the repository and link them from the README once they exist.
