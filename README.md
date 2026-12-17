# RE-Namer

<img src="re-namer-256.png" width="96" alt="RE-Namer icon">

RE-Namer renames loan documents to a consistent house naming convention. It reads each file name (and, with OCR on, the document text), proposes a clean name such as `1040 2023-2025 - Smith.pdf`, and renames automatically when it's confident.

## Download

Windows 10/11, x64:

- **[RE-Namer-1.1.1-x64-setup.exe](https://github.com/Jcodomo/re-namer/releases/latest/download/RE-Namer-1.1.1-x64-setup.exe)** (installer, recommended): installs for your user only (no admin), adds a Start menu entry, includes the OCR models, and adds RE-Namer to the File Explorer right-click menu.
- [RE-Namer.exe](https://github.com/Jcodomo/re-namer/releases/latest/download/RE-Namer.exe) (portable): run it without installing.

### Right-click menu

On Windows 11 these are under **Show more options** (or Shift+F10):

| Right-click on | Entry | What it does |
|---|---|---|
| A file | **Quick rename (RE-Namer)** | Renames at once when RE-Namer is confident; otherwise opens a small window so you can check the name |
| A file | **Rename with RE-Namer** | Opens the small rename window for that file |
| A folder | **Rename folder / Quick tidy folder name** | Same, for loan folder names |
| A folder or inside one | **Open (this) folder in RE-Namer** | Opens the full app on that folder |

Every rename is kept in History, so it can be undone. Uninstalling removes the menu entries.

Windows may show a SmartScreen warning because the program isn't code-signed. Click **More info → Run anyway**.

## When a name isn't caught

- **Scan again** reads the document harder: the first 3 pages at 300 DPI with both OCR engines (RapidOCR and Tesseract), enlarging small photos first.
- **Ask Claude** asks [Claude Code](https://claude.com/claude-code) on your PC, using your own Claude sign-in (no API key). Claude sees the loan folder name, the file name, the text read from the document and your `rules.md`. Its suggestion is run back through the same rules, so house naming and "leave alone" patterns still apply, and it always waits for your approval.
