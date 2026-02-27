Set objShell = CreateObject("WScript.Shell")
objShell.Run "cmd /c """ & CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName) & "\run_bot.bat""", 0, True
