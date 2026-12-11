# L . A . T
*Local Agent Toolset*

These PowerShell scripts help inspect source files without running the target files. They read file contents as text and print a summary, a selected line range, or keyword matches.
<p align="center">
  <img width="500" height="500" alt="Screenshot 2026-05-30 003249" src="https://github.com/NickFran/L.A.T/blob/main/Irelevant_Images/2.png" />
</p>

## 1. `summarizeFile.ps1`

Prints the target file's full path, byte size, line count, and first 50 lines with line numbers. It reads the whole file to calculate the line count, but only displays the first 50 lines.

```powershell
& ".\summarizeFile.ps1" -Path "D:\Repository\Project\src\main.js"
```

## 2. `viewChunkOfFile.ps1`

Prints a requested range of lines. `Start` and `End` are **1-based and inclusive**: `-Start 20 -End 80` includes both line 20 and line 80. The script prints a rough output-time estimate; actual time depends on file reading and terminal behavior.

```powershell
& ".\viewChunkOfFile.ps1" -Path "D:\Repository\Project\src\main.js" -Start 20 -End 80
```

## 3. `findKeywordsInFile.ps1`

Searches a file for one or more keywords and prints each matching line number and full line. Matching is case-insensitive and searches for the keyword as a substring, not as a whole word.

```powershell
# One keyword
& ".\findKeywordsInFile.ps1" -Path "D:\Repository\Project\src\main.js" -Keywords 'initialize'

# Multiple keywords
& ".\findKeywordsInFile.ps1" -Path "D:\Repository\Project\src\main.js" -Keywords @('initialize', 'config', 'export')
```

PowerShell arrays use `@(...)`; square brackets alone, such as `["initialize"]`, do not create an array.

## Using the scripts from another directory

Use their full paths if the current PowerShell directory is not this folder:

```powershell
& "C:\Users\YourName\OneDrive\Desktop\cookStuff\summarizeFile.ps1" -Path "D:\Repository\Project\src\main.js"
```

The `Path` argument can be absolute or relative to the current PowerShell directory. Quote paths that contain spaces.
