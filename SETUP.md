# Reels Blocker — Setup Guide

## Requirements
- Mac with Xcode installed (free from Mac App Store)
- Apple ID (free) to install on your own iPhone
- iPhone running iOS 15+

---

## Step 1 — Create the Xcode Project

1. Open Xcode → **File → New → Project**
2. Choose **iOS → App** → Next
3. Fill in:
   - Product Name: `ReelsBlocker`
   - Bundle Identifier: `com.yourname.reelsblocker`
   - Interface: **Storyboard**
   - Language: **Swift**
4. Save it somewhere (e.g. Desktop)

---

## Step 2 — Replace the Main App Files

1. In Xcode's file tree, delete `ViewController.swift` and `AppDelegate.swift` (move to trash)
2. Drag in `MainApp/ViewController.swift` and `MainApp/AppDelegate.swift` from this folder
3. When prompted, check **"Copy items if needed"** and add to the `ReelsBlocker` target

---

## Step 3 — Add the Content Blocker Extension

1. In Xcode → **File → New → Target**
2. Choose **iOS → Content Blocker Extension** → Next
3. Fill in:
   - Product Name: `ReelsBlockerExtension`
4. Click **Finish** → When asked "Activate scheme?", click **Cancel**

---

## Step 4 — Replace the Extension Files

1. In the new `ReelsBlockerExtension` folder in Xcode, delete `ContentBlockerRequestHandler.swift` and `blockerList.json`
2. Drag in `ReelsBlockerExtension/ContentBlockerRequestHandler.swift` and `ReelsBlockerExtension/blockerList.json` from this folder
3. When prompted, check **"Copy items if needed"** and add to the `ReelsBlockerExtension` target only

---

## Step 5 — Connect Your iPhone & Build

1. Plug your iPhone into your Mac with a USB cable
2. In Xcode, select your iPhone from the device dropdown at the top
3. Press **Cmd + R** to build and run
4. On your iPhone, you may see a prompt — tap **Trust** for your Mac

---

## Step 6 — Enable the Extension on iPhone

1. Open **Settings** on your iPhone
2. Tap **Safari → Extensions**
3. Tap **ReelsBlockerExtension**
4. Toggle it **ON** and set it to **Allow on instagram.com**

---

## Step 7 — Use Instagram in Safari

- Go to **instagram.com** in Safari (not the native app)
- The Reels tab in the bottom nav will be hidden
- Consider adding instagram.com to your Home Screen:
  Safari → Share button → **Add to Home Screen** (looks just like an app icon)

---

## Troubleshooting

- **"Untrusted Developer" error**: Go to Settings → General → VPN & Device Management → tap your Apple ID → Trust
- **Reels still showing**: Instagram may have updated their HTML — open an issue and share what you see in Safari's inspector
