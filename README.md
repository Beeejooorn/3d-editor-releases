# Opris on your Mac

Works on every Mac with macOS 13 (Ventura) or newer, with an Apple chip (M1 and later) or an Intel chip.
Two tools, Auto and Selective background removal, need an Apple chip and macOS 14 (Sonoma) or newer.

**Download page:** https://github.com/Beeejooorn/3d-editor-releases/releases/latest

## Install it the first time

**1. Download.** Open the download page. Under **Assets**, click the file that ends in **.dmg**.

```
 Assets
 ┌───────────────────────────────┐
 │ Opris-0.14.0.dmg      ◀── click this one
 │ Source code (zip)             │   (not these)
 │ Source code (tar.gz)          │
 └───────────────────────────────┘
```

**2. Open the downloaded file** and drag the app onto the Applications folder.

```
 ┌───────────────────────────────┐
 │    [Opris]   ───▶  [Applications]
 └───────────────────────────────┘
```

**3. Open the app** from Applications. Your Mac stops it the first time. Click **Done** (not Move to Trash).

```
 ┌───────────────────────────────┐
 │   "Opris" Not Opened          │
 │  [ Done ]   [ Move to Trash ] │
 └───────────────────────────────┘
```

This happens because the app is a test version that is not registered with Apple.

**4. Allow it.** Open **System Settings**, then **Privacy & Security**, and scroll down to **Security**.
Click **Open Anyway** next to the line about Opris. Enter your Mac password, then click **Open Anyway** again.

```
 System Settings › Privacy & Security
 ┌──────────────────────────────────────────┐
 │ "Opris" was blocked to protect           │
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
3. Open the new file, drag the app onto Applications and choose **Replace**. (Coming from Wedgebox? Then see the next part.)
4. Do step 4 from above once more (**Open Anyway**). Every new version needs this once.

Your projects and settings stay. You don't need to delete the old version first.

## Coming from "Wedgebox" or "3D Editor"

Opris is the new name of Wedgebox, which was 3D Editor before. Because the name changed, your Mac does not ask to replace the old app this one time. Do this once:

1. Quit **Wedgebox** first (**Cmd + Q**).
2. Drag **Opris** onto Applications and open it (step 3 and 4 from the top, **Open Anyway**).
3. Check that your projects, presets and settings are there. Both apps share them.
4. Move the old **Wedgebox** (and **3D Editor**, if it is still there) from Applications to the Trash.

Don't use Wedgebox and Opris at the same time, because they share one folder with your settings.

## If something goes wrong

| What you see | What to do |
|---|---|
| No **Open Anyway** button | Try to open the app once more, then look again. The button goes away after about an hour. |
| "Opris is damaged" | Delete the app, download it again. If it comes back, send a screenshot. |
| No message about a new version | It only looks when the app starts, and needs internet. You can always open the download page yourself. |
| Anything else | Send a screenshot and the version number (menu **Opris › About Opris**). |
