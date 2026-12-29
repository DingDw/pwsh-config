Function OpenVSCmd {cmd.exe /k "C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\VsDevCmd.bat" -startdir=none -arch=x64 -host_arch=x64}
Set-Alias -Name VSCMD -Value OpenVSCmd

Function OpenVSPw {Import-Module "C:\Program Files\Microsoft Visual Studio\2022\Community\Common7\Tools\Microsoft.VisualStudio.DevShell.dll"; Enter-VsDevShell 201b0eee -SkipAutomaticLocation -DevCmdArguments "-arch=x64 -host_arch=x64"}
Set-Alias -Name VSPW -Value OpenVSPw

function Activate-PyrightEnv {
    param([string]$Param1 = $null)
    $venv = "global"
    if ($null -eq $Param1 ) {
        $pyrightConfigPath = Join-Path $PWD 'pyrightconfig.json'
        if (Test-Path $pyrightConfigPath) {
            $pyrightConfig = Get-Content $pyrightConfigPath | ConvertFrom-Json
            $venvPath = $pyrightConfig.venvPath
            $venv = $pyrightConfig.venv
            $scriptPath = Join-Path $venvPath "$venv\Scripts\Activate.ps1"
            Invoke-Expression $scriptPath
        }
    } else {
        $venv = $Param1
    }
    $scriptPath = Join-Path "c:\Users\ghoul\virtualenvs\" $venv "\Scripts\" 'Activate.ps1'
    Invoke-Expression $scriptPath
}
Set-Alias -Name ACTVENV -Value Activate-PyrightEnv

# 本地 Zellij 窗格使用固定标题；xxx/SSH 会在运行时设置自己的标题。
if ($env:ZELLIJ_SESSION_NAME -and $null -ne $env:ZELLIJ_PANE_ID) {
    & 'C:\Users\ghoul\AppData\Local\Zellij\zellij.exe' --session $env:ZELLIJ_SESSION_NAME action rename-pane --pane-id $env:ZELLIJ_PANE_ID local 2>$null | Out-Null
}
