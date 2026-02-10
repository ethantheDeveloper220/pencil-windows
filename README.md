# Pencil Windows Launcher

> **⚠️ UNOFFICIAL COMMUNITY PROJECT**  
> This launcher is **NOT officially supported** by Pencil. It's a community effort to run the macOS version on Windows.

Run Pencil (macOS DMG) on Windows using Electron extraction.

![Pencil running on Windows](Screenshot%202026-02-09%20213427.png)

## 🚨 Important - Read Before Using

**If you encounter issues:**
- ❌ **DO NOT** contact Pencil support - they don't officially support Windows
- ✅ **DO** open a [GitHub issue](https://github.com/ethantheDeveloper220/pencil-windows/issues) in this repository
- ℹ️ Most issues are runtime/execution errors from macOS → Windows conversion

**This is experimental software.** It may not work perfectly, and some features might be broken.

## Prerequisites

- Bun installed (https://bun.sh)
- 7-Zip (must be in PATH or installed in default location)

**📖 New to this?** Check out the [Quick Start Guide](QUICKSTART.md) for detailed setup instructions.

## Setup

1. Place `newPencil.dmg` in this directory
2. Run `run.cmd` or `Pencil-Launcher.ps1`

**📖 New to this?** Check out the [Quick Start Guide](QUICKSTART.md) for detailed setup instructions.

## Installation

```bash
git clone https://github.com/ethantheDeveloper220/pencil-windows.git
cd pencil-windows
# Place newPencil.dmg here
run.cmd
```

## Usage

### Quick Start
```cmd
run.cmd
```

### PowerShell
```powershell
.\Pencil-Launcher.ps1
```

## Directory Structure

```
Pencil-Windows/
├── run.cmd                 # Windows batch launcher
├── Pencil-Launcher.ps1     # Main PowerShell script
├── work/                   # Working directory (auto-generated)
│   ├── app/               # Extracted Pencil app
│   ├── extracted/         # DMG extraction temp
│   ├── userdata/          # User data directory
│   └── cache/             # Cache directory
└── newPencil.dmg          # Place your DMG here
```

## How It Works

1. Extracts the DMG file using 7-Zip
2. Unpacks the app.asar archive using Bun
3. Installs Electron locally if needed
4. Launches Pencil using Electron

## Troubleshooting

### DMG Not Found
- Place `newPencil.dmg` in the Pencil-Windows directory

### 7-Zip Not Found
- Install 7-Zip from https://www.7-zip.org/
- Make sure it's in your PATH or installed in default location

### Bun Not Found
- Install Bun from https://bun.sh

## Support

**⚠️ IMPORTANT: If you encounter issues, please DO NOT contact Pencil support directly.**

Most issues with this launcher are **runtime and execution errors** related to running a macOS app on Windows, not Pencil bugs.

### How to Get Help

1. **Check existing issues** - [View Issues](https://github.com/ethantheDeveloper220/pencil-windows/issues)
2. **Create a GitHub issue** - [Open New Issue](https://github.com/ethantheDeveloper220/pencil-windows/issues/new/choose) with:
   - Your Windows version
   - Error message (full text)
   - Steps to reproduce
   - Screenshots if applicable

3. **Join the Discord** - For quick help and community support

**📖 More Info:**
- [Quick Start Guide](QUICKSTART.md) - Detailed setup instructions
- [Contributing Guide](CONTRIBUTING.md) - How to contribute
- [Discord Announcement](DISCORD-MESSAGE.md) - Share with your community

### Common Issues

- **Module loading errors** - These are compatibility issues between macOS and Windows Electron apps
- **Missing dependencies** - The launcher handles most of these automatically
- **Electron version mismatches** - Try deleting `work/electron` and running again

## License

See LICENSE file for details.

---

**⭐ Star this repo if it helps you!**

**GitHub:** https://github.com/ethantheDeveloper220/pencil-windows
