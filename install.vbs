Option Explicit
Dim sh, fso, root, appDir, dataDir, icon, browser, url, target, args
Dim okDesk, okMenu

Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

If WScript.Arguments.Count < 1 Then WScript.Quit 1
root = WScript.Arguments(0)
appDir = root & "\App"
dataDir = root & "\Data"
icon = appDir & "\galou.ico"

browser = FindBrowser()
url = "file:///" & Replace(Replace(appDir & "\index.html", "\", "/"), " ", "%20")
If browser <> "" Then
    target = browser
    args = "--app=""" & url & """ --user-data-dir=""" & dataDir & """ --no-first-run --no-default-browser-check"
Else
    target = appDir & "\index.html"
    args = ""
End If

okDesk = MakeLink(sh.SpecialFolders("Desktop") & "\Galou Full Catering.lnk")
okMenu = MakeLink(sh.SpecialFolders("Programs") & "\Galou Full Catering.lnk")

If (Not okDesk) And (Not okMenu) Then
    WScript.Quit 1
End If

RegisterUninstall

MsgBox "Installation terminée." & vbCrLf & vbCrLf & "Un raccourci « Galou Full Catering » a été créé sur le Bureau et dans le menu Démarrer." & vbCrLf & vbCrLf & "Vos données restent sur cet ordinateur.", 64, "Galou Full Catering"

If browser <> "" Then
    sh.Run """" & browser & """ " & args, 1, False
Else
    sh.Run """" & target & """", 1, False
End If

Function FindBrowser()
    Dim c, i, p
    c = Array( _
        "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe", _
        "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe", _
        "%ProgramFiles%\Google\Chrome\Application\chrome.exe", _
        "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe", _
        "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe")
    FindBrowser = ""
    For i = 0 To UBound(c)
        p = sh.ExpandEnvironmentStrings(c(i))
        If InStr(p, "%") = 0 Then
            If fso.FileExists(p) Then
                FindBrowser = p
                Exit Function
            End If
        End If
    Next
End Function

Function MakeLink(path)
    On Error Resume Next
    Dim l
    Set l = sh.CreateShortcut(path)
    l.TargetPath = target
    l.Arguments = args
    l.IconLocation = icon & ",0"
    l.WorkingDirectory = appDir
    l.Description = "Galou Full Catering"
    l.Save
    MakeLink = (Err.Number = 0)
    Err.Clear
End Function

Sub RegisterUninstall()
    On Error Resume Next
    Dim k
    k = "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\GalouFullCatering\"
    sh.RegWrite k & "DisplayName", "Galou Full Catering", "REG_SZ"
    sh.RegWrite k & "Publisher", "Galou Full Catering", "REG_SZ"
    sh.RegWrite k & "DisplayVersion", "1.0", "REG_SZ"
    sh.RegWrite k & "DisplayIcon", icon, "REG_SZ"
    sh.RegWrite k & "InstallLocation", appDir, "REG_SZ"
    sh.RegWrite k & "UninstallString", "wscript.exe """ & root & "\uninstall.vbs""", "REG_SZ"
    sh.RegWrite k & "NoModify", 1, "REG_DWORD"
    sh.RegWrite k & "NoRepair", 1, "REG_DWORD"
End Sub
