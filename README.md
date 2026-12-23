# Wedgebox on your Mac

Works on every Mac with macOS 13 (Ventura) or newer, with an Apple chip (M1 and later) or an Intel chip.
Two tools, Auto and Selective background removal, need an Apple chip and macOS 14 (Sonoma) or newer.

**Download page:** https://github.com/Beeejooorn/3d-editor-releases/releases/latest

## Install it the first time

**1. Download.** Open the download page. Under **Assets**, click the file that ends in **.dmg**.

```
 Assets
 ┌───────────────────────────────┐
 │ Wedgebox-0.14.0.dmg      ◀── click this one
 │ Source code (zip)             │   (not these)
 │ Source code (tar.gz)          │
 └───────────────────────────────┘
```

**2. Open the downloaded file** and drag the app onto the Applications folder.

```
 ┌───────────────────────────────┐
 │    [Wedgebox]   ───▶  [Applications]
 └───────────────────────────────┘
```

**3. Open the app** from Applications. Your Mac stops it the first time. Click **Done** (not Move to Trash).

```
 ┌───────────────────────────────┐
 │   "Wedgebox" Not Opened       │
 │  [ Done ]   [ Move to Trash ] │
 └───────────────────────────────┘
```

This happens because the app is a test version that is not registered with Apple.

**4. Allow it.** Open **System Settings**, then **Privacy & Security**, and scroll down to **Security**.
Click **Open Anyway** next to the line about Wedgebox. Enter your Mac password, then click **Open Anyway** again.

```
 System Settings › Privacy & Security
 ┌──────────────────────────────────────────┐
 │ "Wedgebox" was blocked to protect        │
 │ your Mac.                [ Open Anyway ] │
 └──────────────────────────────────────────┘
```

The app opens. From now on it opens normally.

## When there is a new version

When you start the app and there is a new version, it tells you:

```
 ┌──────────────────────────────────┐
 │ Version 0.9.0 is ready           │
 │            [ Later ] [ Download ]│
 └──────────────────────────────────┘
```

1. Click **Download**. Your browser downloads the new file.
2. Save your work and quit the app (**Cmd + Q**).
3. Open the new file, drag the app onto Applications and choose **Replace**.
4. Do step 4 from above once more (**Open Anyway**). Every new version needs this once.

Your projects and settings stay. You don't need to delete the old version first.

## Coming from "3D Editor"

Wedgebox is the new name of 3D Editor. The first time, your Mac keeps both apps, because the name is different.
Open Wedgebox and check that your settings and presets are there (they are shared). Then move the old **3D Editor** from Applications to the Trash.

## If something goes wrong

| What you see | What to do |
|---|---|
| No **Open Anyway** button | Try to open the app once more, then look again. The button goes away after about an hour. |
| "Wedgebox is damaged" | Delete the app, download it again. If it comes back, send a screenshot. |
| No message about a new version | It only looks when the app starts, and needs internet. You can always open the download page yourself. |
| Anything else | Send a screenshot and the version number (menu **Wedgebox › About Wedgebox**). |
