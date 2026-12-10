Option Explicit

Dim sh, fso, i, n, flag, f  
Set sh  = CreateObject("WScript.Shell")  
Set fso = CreateObject("Scripting.FileSystemObject")

n    = 90000000000  
flag = sh.ExpandEnvironmentStrings("%TEMP%") & "\popup_go.txt"

' ---- child mode: boot, then wait at the gate ----  
If WScript.Arguments.Count > 0 Then  
    Do While Not fso.FileExists(flag)  
        WScript.Sleep 10  
    Loop  
    MsgBox WScript.Arguments(0), 64, "Project Alert"  
    WScript.Quit  
End If

' ---- parent mode ----  
If fso.FileExists(flag) Then fso.DeleteFile flag   ' clear last run's gate

For i = 1 To n  
    sh.Run "wscript.exe //nologo """ & WScript.ScriptFullName & """ ""Popup #" & i & " of " & n & """", 1, False  
Next

' drop the gate -> every waiting child fires at once  
Set f = fso.CreateTextFile(flag, True)  
f.WriteLine "go"  
f.Close  