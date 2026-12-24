# TeleUnlimt

A tweak for jailbroken iPhones that lets you add unlimited accounts in Telegram.

When Telegram shows its limit screen as you add an account, the tweak closes that screen and starts adding the account.

## Install

Add `https://x6x3.github.io/repo/` to Sileo or Zebra, then install **Unlimited accs for Telegram**.

| Package | Jailbreak |
|---|---|
| `iphoneos-arm` | Rootful |
| `iphoneos-arm64` | Rootless |

It is built for iOS 9 or later on armv7, iOS 12 on arm64 and iOS 14 on arm64e.

## Build

You need Xcode, `ldid` and `dpkg`.

```sh
make
```

The packages are written to `out/`.

Not made by or connected to Telegram.
