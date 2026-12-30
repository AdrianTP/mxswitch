@echo off
powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -WindowStyle Hidden -Command ^
  "Add-Type -AssemblyName System.Windows.Forms;" ^
  "$n = New-Object System.Windows.Forms.NotifyIcon;" ^
  "$n.Icon = [System.Drawing.SystemIcons]::Information;" ^
  "$n.Visible = $true;" ^
  "$n.ShowBalloonTip(1500, 'Easy-Switch', 'Switching devices to Channel 2...', 'Info');" ^
  "& '%~dp0mxswitch.ps1' -All 2;" ^
  "Start-Sleep -Milliseconds 500;" ^
  "$n.Dispose()"
