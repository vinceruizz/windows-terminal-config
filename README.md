# Windows Terminal Config

A port of the [Kitty Terminal Hacker Nord theme](https://github.com/vinceruizz/Kitty-Terminal-Config) to Windows Terminal, with matching PowerShell and CMD prompt configuration.

## Features

- Hacker Nord color scheme (full Nord palette on a dark #1D2128 background)
- Hack font at 14pt for that classic monospace look
- Frost cyan cursor (#88C0D0)
- Nord dark tab bar (#242933)
- PowerShell prompt: bold green `user@host`, bold blue `path`, bold yellow `git branch`, red `$` on error
- CMD prompt: green `user@host`, blue `path`
- PSReadLine syntax highlighting using Nord colors
- Tab switching keybindings matching Kitty (`Ctrl+Shift+1-9`)

## Preview

- **Background**: Dark Nord (#1D2128), solid (no transparency)
- **Foreground**: Snow white (#D8DEE9) for text input
- **Cursor**: Frost cyan (#88C0D0), bar shape
- **Selection**: Polar Night (#4C566A)
- **Tab bar**: Dark Nord (#242933), matching Kitty's tab bar

## Color Scheme

| Color | Normal | Bright |
|-------|--------|--------|
| Black | `#2E3440` | `#4C566A` |
| Red | `#BF616A` | `#BF616A` |
| Green | `#A3BE8C` | `#A3BE8C` |
| Yellow | `#EBCB8B` | `#EBCB8B` |
| Blue | `#81A1C1` | `#81A1C1` |
| Purple | `#B48EAD` | `#B48EAD` |
| Cyan | `#88C0D0` | `#8FBCBB` |
| White | `#D8DEE9` | `#ECEFF4` |

## Prompt

The PowerShell prompt replicates the Kitty bash prompt:

```
user@hostname ~/projects/myapp (main) $
^^^^^^^^^^^^  ^^^^^^^^^^^^^^^^^^^^^^^^^^^
   green              blue        yellow
```

- **Green** (`bold`): `user@hostname`
- **Blue** (`bold`): working directory (with `~` for home)
- **Yellow** (`bold`): git branch (truncated at 30 chars)
- **Red**: `$` prompt char when the last command failed
- **White**: `$` prompt char on success

### PSReadLine Syntax Highlighting

| Token | Color | Hex |
|-------|-------|-----|
| Commands | Frost Cyan | `#88C0D0` |
| Parameters | Snow White | `#D8DEE9` |
| Strings | Aurora Green | `#A3BE8C` |
| Variables | Aurora Purple | `#B48EAD` |
| Numbers | Aurora Red | `#BF616A` |
| Operators | Aurora Yellow | `#EBCB8B` |
| Keywords | Frost Blue | `#81A1C1` |
| Members | Frost Blue | `#81A1C1` |
| Types | Aurora Yellow | `#EBCB8B` |
| Comments | Polar Night | `#4C566A` |
| Errors | Aurora Red | `#BF616A` |

## Installation

### Quick Install

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

> **Warning**: This will overwrite your existing Windows Terminal settings! A backup is created automatically as `settings.backup.json`.

### Prerequisites

Install Windows Terminal first:

**Microsoft Store**
```
Search for "Windows Terminal" in the Microsoft Store
```

**winget**
```powershell
winget install Microsoft.WindowsTerminal
```

**Scoop**
```powershell
scoop install windows-terminal
```

### Manual Installation

1. Copy `settings.json` to your Windows Terminal settings directory:

```powershell
# Microsoft Store install
copy settings.json "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"

# Scoop / GitHub release install
copy settings.json "$env:LOCALAPPDATA\Microsoft\Windows Terminal\settings.json"
```

2. Copy `prompt.ps1` and source it from your PowerShell profile:

```powershell
mkdir "$env:USERPROFILE\.config\kitty-wt" -Force
copy prompt.ps1 "$env:USERPROFILE\.config\kitty-wt\prompt.ps1"
Add-Content $PROFILE '. "$env:USERPROFILE\.config\kitty-wt\prompt.ps1"'
```

## What the Install Script Does

| Step | Action |
|------|--------|
| 1 | Installs the **Hack** font via winget (if not already installed) |
| 2 | Copies `settings.json` to the Windows Terminal settings directory (backs up existing) |
| 3 | Copies `prompt.ps1` to `~/.config/kitty-wt/` and sources it from `$PROFILE` |
| 4 | Creates a CMD init script and sets the `AutoRun` registry key for colored CMD prompt |

## Keybindings

| Key | Action |
|-----|--------|
| `Ctrl+Shift+T` | New tab |
| `Ctrl+Shift+1` - `Ctrl+Shift+9` | Jump to tab 1-9 |
| `Ctrl+Shift+[` | Previous tab |
| `Ctrl+Shift+]` | Next tab |
| `Ctrl+Shift+C` | Copy |
| `Ctrl+Shift+V` | Paste |

## Customization

Edit `settings.json` to adjust:

- `profiles.defaults.font.face` - Font family
- `profiles.defaults.font.size` - Font size in points
- `profiles.defaults.opacity` - Transparency (0 - 100)
- `profiles.defaults.useAcrylic` - Enable acrylic blur effect
- `schemes[0].background` - Background color
- `schemes[0].foreground` - Default text color

## Font

This config uses [**Hack**](https://sourcefoundry.org/hack/). The install script installs it automatically via winget, or you can download it manually from [GitHub Releases](https://github.com/source-foundry/Hack/releases).
