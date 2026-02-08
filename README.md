# Hacker Nord - Windows Terminal Config

Port of the kitty terminal "Hacker Nord" theme to Windows Terminal + PowerShell/CMD.

## What's included

| Setting | Value |
|---------|-------|
| Background | `#1D2128` (dark Nord) |
| Foreground | `#D8DEE9` (snow white) |
| Font | Hack 14pt |
| Cursor | `#88C0D0` (frost cyan) |
| Tab bar | `#242933` (Nord dark) |
| Color scheme | Full Nord palette |
| Prompt | Green `user@host`, blue `path`, yellow `git branch`, red `$` on error |

## Install

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

The script will:
1. Install the Hack font (via winget)
2. Copy `settings.json` to Windows Terminal (backs up existing settings)
3. Install PowerShell prompt with Nord-colored syntax highlighting
4. Configure CMD prompt colors via AutoRun registry key

## Manual install

1. Copy `settings.json` to `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\`
2. Copy `prompt.ps1` to `%USERPROFILE%\.config\kitty-wt\`
3. Add `. "$env:USERPROFILE\.config\kitty-wt\prompt.ps1"` to your `$PROFILE`
