# 🚀 Quick Start Guide

Get Pencil running on Windows in 3 steps!

## Prerequisites

Install these first:

1. **Bun** - https://bun.sh
   ```powershell
   powershell -c "irm bun.sh/install.ps1|iex"
   ```

2. **7-Zip** - https://www.7-zip.org/
   - Download and install
   - Or use: `winget install 7zip.7zip`

## Installation

1. **Download this repository**
   ```bash
   git clone https://github.com/ethantheDeveloper220/pencil-windows.git
   cd pencil-windows
   ```

2. **Add your Pencil DMG**
   - Place `newPencil.dmg` in the `pencil-windows` folder

3. **Run it!**
   ```cmd
   run.cmd
   ```

That's it! 🎉

## First Run

The first time you run it:
- Electron will be downloaded (~100MB)
- DMG will be extracted
- This takes 2-3 minutes

**Subsequent runs are much faster!**

## Troubleshooting

### "Bun not found"
- Install Bun from https://bun.sh
- Restart your terminal after installing

### "7z not found"
- Install 7-Zip from https://www.7-zip.org/
- Make sure it's in your PATH

### "DMG not found"
- Make sure `newPencil.dmg` is in the `Pencil-Windows` folder
- Check the filename is exactly `newPencil.dmg`

### App won't start
- Delete the `work` folder
- Run `run.cmd` again

### Still having issues?
- Check [existing issues](https://github.com/ethantheDeveloper220/pencil-windows/issues)
- Open a [new issue](https://github.com/ethantheDeveloper220/pencil-windows/issues/new/choose)
- **Don't contact Pencil support** - this is unofficial!

## What Gets Created

```
pencil-windows/
├── work/
│   ├── electron/      # Electron installation (cached)
│   ├── extracted/     # Extracted DMG contents
│   ├── userdata/      # Your Pencil data
│   └── cache/         # App cache
```

## Updating

To update Pencil:
1. Get the new `newPencil.dmg`
2. Replace the old one
3. Delete the `work/extracted` folder
4. Run `run.cmd`

## Uninstalling

Just delete the `pencil-windows` folder!

Your Pencil data is in `work/userdata` - back it up if you want to keep it.

---

**Enjoy Pencil on Windows!** 🎨✨

**GitHub:** https://github.com/ethantheDeveloper220/pencil-windows
