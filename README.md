# Neeraj Suhanda — Portfolio

Single-file portfolio. No install, no build step.

## Run locally (pick one)

### Option 1 — Easiest (double-click)

1. Go to folder: `C:\Users\neera\suhanda-portfolio`
2. Double-click **`run.bat`**
3. Portfolio opens in your default browser

### Option 2 — Local server (recommended)

1. Double-click **`serve.bat`**
2. Opens at **http://localhost:5500**

Or in PowerShell:

```powershell
cd C:\Users\neera\suhanda-portfolio
python -m http.server 5500
```

Then open: http://localhost:5500

### Option 3 — Open file directly

Double-click **`index.html`** in the folder.

---

## Deploy to GitHub Pages (free live URL)

### One-time setup

1. Create a repo on GitHub named **`suhanda-portfolio`** (or any name)
2. In PowerShell:

```powershell
cd C:\Users\neera\suhanda-portfolio
git remote add origin https://github.com/neeraj-2212/suhanda-portfolio.git
git push -u origin main
```

3. On GitHub: **Settings → Pages → Build and deployment**
   - Source: **Deploy from a branch**
   - Branch: **main** / **/** (root)
   - Save

4. Live site (after ~1 min):

   **https://neeraj-2212.github.io/suhanda-portfolio/**

### Update after changes

```powershell
cd C:\Users\neera\suhanda-portfolio
git add index.html
git commit -m "Update portfolio"
git push
```

---

## Project structure

```
suhanda-portfolio/
├── index.html    ← entire website (HTML + CSS + JS)
├── run.bat       ← open in browser
├── serve.bat     ← local server on port 5500
└── README.md     ← this file
```

## Requirements

- **Browser** — Chrome, Edge, or Firefox
- **Internet** — CDN libraries (Bootstrap, Font Awesome, etc.) load from the web
- **Optional** — Python (only if you use `serve.bat`)

No Node.js, npm, or build tools needed.
