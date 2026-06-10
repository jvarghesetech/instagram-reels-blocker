# Reels Blocker — iOS Safari Extension

A Safari Content Blocker for iPhone that hides the Reels button and all Reels content on Instagram's website.

## Why?

The native Instagram app can't be modified on iPhone. But if you use Instagram at `instagram.com` in Safari, this extension strips out the Reels tab completely — so it's never in your face.

## What it blocks

- The Reels tab in Instagram's bottom navigation bar
- All links to individual Reels (`/reel/...`)
- Reels feed sections throughout the page

## How to set up

See [SETUP.md](./SETUP.md) for the full step-by-step Xcode guide.

**Short version:**
1. Open in Xcode, add a Content Blocker Extension target
2. Copy in the source files
3. Build & run on your iPhone
4. Enable in **Settings → Safari → Extensions**
5. Use Instagram at `instagram.com` in Safari — Reels tab is gone

## Project structure

```
MainApp/
  AppDelegate.swift               — app entry point
  ViewController.swift            — UI with enable instructions

ReelsBlockerExtension/
  ContentBlockerRequestHandler.swift  — feeds rules to Safari
  blockerList.json                    — CSS hiding rules

SETUP.md                         — full Xcode setup walkthrough
```

## Requirements

- iPhone running iOS 15+
- Mac with Xcode to build and install
- Free Apple ID is enough (no paid developer account needed)

## Tip

After setting it up, go to `instagram.com` in Safari → tap the Share button → **Add to Home Screen**. It'll sit on your home screen just like the real app.
