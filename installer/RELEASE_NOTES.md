## Download

| Your computer | Easiest | Or, just the files |
|---|---|---|
| **Windows** 10/11 (64-bit) | `SphereVisualizer-VERSION-Windows-Setup.exe` | `SphereVisualizer-VERSION-Windows.zip` |
| **Mac** (Apple Silicon and Intel, macOS 10.13+) | `SphereVisualizer-VERSION-macOS.pkg` | `SphereVisualizer-VERSION-macOS.zip` |
| **Linux** (x86-64) | — | `SphereVisualizer-VERSION-Linux.tar.gz` |

### Which file does my DAW use?

| File | What it is | Used by |
|---|---|---|
| `Sphere Visualizer.vst3` | VST3 plugin (Windows, Mac, Linux) | Ableton Live 11+, FL Studio, Cubase, Reaper, Studio One, Bitwig |
| `Sphere Visualizer.component` | Audio Unit (Mac only) | Logic Pro, GarageBand, Ableton Live (any version) |
| `Sphere Visualizer.exe` / `.app` | Standalone app | No DAW needed: load a song (MP3, WAV, Opus, FLAC...) and render videos |

Pro Tools (AAX) isn't included yet.

### Windows
Run the **Setup.exe**. It puts the VST3 in `C:\Program Files\Common Files\VST3` (where every DAW looks) and the app in the Start menu. Windows SmartScreen may say "Windows protected your PC" because the installer isn't code-signed: click **More info → Run anyway**. Then rescan plugins in your DAW.

Zip instead: copy `Sphere Visualizer.vst3` to `C:\Program Files\Common Files\VST3`. The `.exe` runs from anywhere.

### Mac
Open the **.pkg**. It installs the Audio Unit, the VST3 and the app to the standard folders. macOS will say it "can't be opened" because it isn't notarized: open **System Settings → Privacy & Security**, scroll down and click **Open Anyway**, then run it again. In Ableton, turn on **Settings → Plug-Ins → Use Audio Units v2** and/or **VST3 System Folders**, then Rescan. Logic and GarageBand pick up the Audio Unit on their next launch.

Zip instead: copy `Sphere Visualizer.component` to `~/Library/Audio/Plug-Ins/Components`, `Sphere Visualizer.vst3` to `~/Library/Audio/Plug-Ins/VST3` and the app to Applications, then run `xattr -cr` on each copied item once in Terminal.

### Linux
Copy `Sphere Visualizer.vst3` to `~/.vst3`. The app runs from anywhere. Needs WebKitGTK 4.1 (`sudo apt install libwebkit2gtk-4.1-0` on Ubuntu/Debian).
