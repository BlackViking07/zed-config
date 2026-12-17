# zed-config

My [Zed](https://zed.dev) editor setup for Windows. It makes Zed feel like VS Code: the same shortcuts, a Gruvbox theme, bracket colors and indent guides, and a one-key way to run code, like the Code Runner extension.

## What's included

| File | What it does | Where it goes |
|---|---|---|
| `settings.json` | Theme, fonts, auto-save, bracket colors, indent guides, file panel, terminal | `%APPDATA%\Zed\` |
| `keymap.json` | Keyboard shortcuts | `%APPDATA%\Zed\` |
| `tasks.json` | The "Run file" task | `%APPDATA%\Zed\` |
| `zed-run.bat` | Script that compiles and runs the current file | Your home folder (`C:\Users\<you>\`) |

## Features

- VS Code keymap (`"base_keymap": "VSCode"`)
- Gruvbox Dark Hard theme, Consolas font
- Auto-save after 1 second and format on save
- Colored bracket pairs, indent guides, and highlighting of repeated selections
- File panel on the left, inline Git blame, and inline diagnostics
- PowerShell as the default terminal
- Run the current file with one shortcut: Java, Python, C, C++, and JavaScript

## Shortcuts

| Shortcut | Action |
|---|---|
| `Ctrl+Alt+N` | Run the current file |
| `Ctrl+F5` | Rerun the last task |
| `Ctrl+Shift+E` | Focus the file panel |
| `Ctrl+Shift+G` | Focus the Git panel |
| `Shift+Enter` (in the terminal) | Insert a newline in a prompt (sends Escape + Enter) |

Everything else follows the VS Code keymap, such as `Ctrl+P` and `Ctrl+Shift+P`.

## Requirements

- [Zed](https://zed.dev) for Windows
- Zed extensions: **Gruvbox** and **Java** (`Ctrl+Shift+X` to search and install)
- For running code, whichever of these you use, available on your `PATH`:
  - **Java:** a JDK (`javac -version` should work)
  - **Python:** `python`
  - **C and C++:** `gcc` and `g++` (for example from MinGW or MSYS2)
  - **JavaScript:** `node`

## Installation

1. Clone this repo:

   ```powershell
   git clone https://github.com/BlackViking07/zed-config.git
   cd zed-config
   ```

2. Back up your current Zed settings (optional, but the next step overwrites them):

   ```powershell
   copy "$env:APPDATA\Zed\settings.json" "$env:APPDATA\Zed\settings.backup.json"
   ```

3. Copy the config files into place:

   ```powershell
   mkdir "$env:APPDATA\Zed" -Force
   copy settings.json "$env:APPDATA\Zed\"
   copy keymap.json "$env:APPDATA\Zed\"
   copy tasks.json "$env:APPDATA\Zed\"
   copy zed-run.bat "$HOME\"
   ```

4. Install the **Gruvbox** and **Java** extensions in Zed.
5. Restart Zed.

## Usage

1. Open your project with **File > Open Folder** so the file panel shows your files.
2. Open a code file and press `Ctrl+Alt+N`.
3. The output appears in the terminal panel at the bottom.

## How the code runner works

`tasks.json` defines a task called "Run file" that calls `zed-run.bat` with the current file. The script picks a command by file extension:

- `.java`: compiles with `javac` and runs the class. It also compiles other `.java` files in the same folder, and writes the `.class` files to a temp folder.
- `.py`: `python`
- `.c` and `.cpp`: `gcc` or `g++`, then runs the program
- `.js`: `node`

To add another language, add a new `:label` block to `zed-run.bat` and an `if` line at the top.

## Notes

- **Run the file that has `main`.** In a multi-file Java project, run the class with the `main` method, not the helper classes.
- **Java packages:** files with a `package` line aren't supported by this script. Run those from the source root or use Maven or Gradle.
- **Task result:** a task shows "finished successfully" even when compilation fails, because the script doesn't pass the error code back. Read the terminal output.
- **Invalid settings:** Zed changes option names between releases. If a line in `settings.json` is flagged as invalid, delete it.
- **`~\zed-run.bat` not found:** replace it in `tasks.json` with the full path, for example `C:\\Users\\<you>\\zed-run.bat`.

## License

See [LICENSE](LICENSE).
