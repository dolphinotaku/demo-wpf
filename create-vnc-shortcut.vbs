' Creates a Desktop shortcut to UltraVNC Viewer with hardcoded target and arguments.
Option Explicit

Dim shell, desktop, linkPath, shortcut
Dim targetPath, workingDir

targetPath = "C:\VNC remote\UltraVNC_1822\x64\vncviewer.exe"
workingDir = "C:\VNC remote\UltraVNC_1822\x64"

Set shell = CreateObject("WScript.Shell")
desktop = shell.SpecialFolders("Desktop")
linkPath = desktop & "\VNC 10.13.76.8.lnk"

Set shortcut = shell.CreateShortcut(linkPath)
shortcut.TargetPath = targetPath
shortcut.Arguments = "-connect 10.13.76.8:5900 -password Smile!234"
shortcut.WorkingDirectory = workingDir
shortcut.WindowStyle = 1
shortcut.Description = "UltraVNC Viewer - 10.13.76.8:5900"
shortcut.IconLocation = targetPath & ",0"
shortcut.Save

WScript.Echo "Shortcut created:" & vbCrLf & linkPath
