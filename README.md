# Reels Headset Remote

Flutter Android app: headset volume-up swipes to the next Reel; volume-down swipes to the previous Reel.

## Build
Push to GitHub, then run **Build Reels Headset Remote APK** from Actions (or push a commit). Download the `reels-headset-remote-apk` artifact.

## First run
Install the APK, open the app, tap **تفعيل خدمة التحكم**, then enable **Reels Headset Remote** under Android Accessibility settings. Open Instagram Reels.

## Important
Android and headset manufacturers vary in how wired/Bluetooth remotes send key events. Some headsets send media-track commands rather than volume key events, and some Android builds reserve volume keys. In those cases this implementation may not receive the headset buttons. While the accessibility service is enabled, volume-up/down key events are consumed for navigation rather than changing volume. Disable the service in Accessibility settings to restore normal volume-button behavior.
