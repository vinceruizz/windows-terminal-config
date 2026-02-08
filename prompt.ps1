# PowerShell prompt matching kitty bash prompt
# Green user@host, blue path, yellow git branch, red $ on error, white text input

function Get-GitBranch {
    $branch = git symbolic-ref --short HEAD 2>$null
    if ($branch) {
        if ($branch.Length -gt 30) {
            $branch = $branch.Substring(0, 30) + "..."
        }
        return " ($branch)"
    }
    return ""
}

function prompt {
    $exitCode = $LASTEXITCODE
    $esc = [char]27

    $green = "$esc[1;32m"
    $blue = "$esc[1;34m"
    $yellow = "$esc[1;33m"
    $red = "$esc[1;31m"
    $reset = "$esc[0m"

    $user = $env:USERNAME
    $host_ = $env:COMPUTERNAME
    $path = (Get-Location).Path.Replace($env:USERPROFILE, "~")

    $gitBranch = Get-GitBranch

    $promptChar = "$"
    $promptColor = $reset
    if ($exitCode -and $exitCode -ne 0) {
        $promptColor = $red
    }

    # Set window title
    $Host.UI.RawUI.WindowTitle = "${user}@${host_}: $path"

    "${green}${user}@${host_} ${blue}${path}${yellow}${gitBranch}${reset} ${promptColor}${promptChar}${reset} "
}

# Force color output for common commands
$env:FORCE_COLOR = "1"
if (Get-Command Set-PSReadLineOption -ErrorAction SilentlyContinue) {
    Set-PSReadLineOption -Colors @{
        Command   = "`e[38;2;136;192;208m"  # cyan - commands
        Parameter = "`e[38;2;216;222;233m"  # white - parameters
        Operator  = "`e[38;2;235;203;139m"  # yellow - operators
        Variable  = "`e[38;2;180;142;173m"  # purple - variables
        String    = "`e[38;2;163;190;140m"  # green - strings
        Number    = "`e[38;2;191;97;106m"   # red - numbers
        Member    = "`e[38;2;129;161;193m"  # blue - members
        Type      = "`e[38;2;235;203;139m"  # yellow - types
        Comment   = "`e[38;2;76;86;106m"    # gray - comments
        Keyword   = "`e[38;2;129;161;193m"  # blue - keywords
        Error     = "`e[38;2;191;97;106m"   # red - errors
    }
}
