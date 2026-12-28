# TeleUnlimt

Add as many Telegram accounts as you want, on a jailbroken iPhone.

When Telegram shows its limit screen, the tweak closes it and adds the account anyway. [Raigram Lite](https://github.com/x6x3/RaigramLite) does this too.

## Build

Needs Xcode, `ldid` and `dpkg`. Run `make`, then install the `.deb` from `out/`: `arm` is rootful, `arm64` is rootless. Restart Telegram after.

Works on iOS 9 or later on armv7, iOS 12 on arm64 and iOS 14 on arm64e.

Not made by or connected to Telegram.
