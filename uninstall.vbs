Option Explicit
Dim sh, fso, root, appDir, dataDir, ans, delData

Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
root = fso.GetParentFolderName(WScript.ScriptFullName)
appDir = root & "\App"
dataDir = root & "\Data"

ans = MsgBox("Désinstaller Galou Full Catering de cet ordinateur ?", 36, "Galou Full Catering")
If ans <> 6 Then WScript.Quit

delData = MsgBox("Supprimer aussi toutes vos données (livraisons, tarifs, articles...) ?" & vbCrLf & vbCrLf & "Choisissez Non pour les conserver : vous les retrouverez si vous réinstallez l'application.", 308, "Galou Full Catering")

On Error Resume Next
fso.DeleteFile sh.SpecialFolders("Desktop") & "\Galou Full Catering.lnk", True
fso.DeleteFile sh.SpecialFolders("Programs") & "\Galou Full Catering.lnk", True
sh.RegDelete "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\GalouFullCatering\"
If fso.FolderExists(appDir) Then fso.DeleteFolder appDir, True
If delData = 6 Then
    If fso.FolderExists(dataDir) Then fso.DeleteFolder dataDir, True
End If
fso.DeleteFile WScript.ScriptFullName, True
If fso.FolderExists(root) Then
    If fso.GetFolder(root).Files.Count = 0 And fso.GetFolder(root).SubFolders.Count = 0 Then fso.DeleteFolder root, True
End If
On Error GoTo 0

MsgBox "Galou Full Catering a été désinstallé.", 64, "Galou Full Catering"
