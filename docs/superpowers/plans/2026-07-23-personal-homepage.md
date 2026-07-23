# RexLi5 Personal Homepage Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build and publish a minimal personal introduction webpage in the public GitHub repository `RexLi5/my-first-project`.

**Architecture:** Use one dependency-free `index.html` containing both semantic HTML and responsive CSS. Add a small PowerShell validation script that checks the required content and link before each commit, plus a concise `README.md` for beginners.

**Tech Stack:** HTML5, CSS3, PowerShell, Git, GitHub

## Global Constraints

- The page title is `Hello, I'm RexLi5`.
- The page states in Chinese that RexLi5 is learning Git and GitHub.
- The GitHub button points to `https://github.com/RexLi5`.
- The page uses no JavaScript and no third-party libraries.
- The layout must not overflow at common desktop and mobile widths.
- The Git default branch is `main`.
- The GitHub repository is named `my-first-project` and is public.

---

### Task 1: Personal Homepage and Validation

**Files:**
- Create: `tests/validate.ps1`
- Create: `index.html`

**Interfaces:**
- Consumes: The content and URL requirements in Global Constraints.
- Produces: A standalone `index.html` and a validation command that exits with code `0` only when every required element exists.

- [ ] **Step 1: Write the failing validation script**

```powershell
$ErrorActionPreference = 'Stop'
$htmlPath = Join-Path $PSScriptRoot '..\index.html'

if (-not (Test-Path -LiteralPath $htmlPath)) {
    throw 'index.html does not exist'
}

$html = Get-Content -LiteralPath $htmlPath -Raw -Encoding UTF8
$requiredText = @(
    "Hello, I'm RexLi5",
    '我正在学习 Git 和 GitHub',
    'https://github.com/RexLi5',
    'viewport'
)

foreach ($text in $requiredText) {
    if (-not $html.Contains($text)) {
        throw "index.html is missing: $text"
    }
}

if ($html -match '<script') {
    throw 'index.html must not use JavaScript'
}

Write-Output 'Homepage validation passed.'
```

- [ ] **Step 2: Run validation to verify it fails**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\validate.ps1
```

Expected: FAIL with `index.html does not exist`.

- [ ] **Step 3: Implement the complete standalone page**

Create `index.html`:

```html
<!doctype html>
<html lang="zh-CN">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>RexLi5 · Personal Homepage</title>
  <style>
    :root {
      color-scheme: light;
      font-family: Inter, "Segoe UI", "Microsoft YaHei", sans-serif;
      background: #eef2ff;
      color: #172033;
    }

    * {
      box-sizing: border-box;
    }

    body {
      min-height: 100vh;
      margin: 0;
      display: grid;
      place-items: center;
      padding: 24px;
      background:
        radial-gradient(circle at top left, #c7d2fe, transparent 42%),
        linear-gradient(135deg, #f8fafc, #e0e7ff);
    }

    main {
      width: min(100%, 620px);
      padding: clamp(32px, 7vw, 64px);
      border: 1px solid rgba(255, 255, 255, 0.75);
      border-radius: 28px;
      background: rgba(255, 255, 255, 0.82);
      box-shadow: 0 24px 70px rgba(79, 70, 229, 0.18);
      text-align: center;
      backdrop-filter: blur(14px);
    }

    .eyebrow {
      margin: 0 0 12px;
      color: #4f46e5;
      font-size: 0.82rem;
      font-weight: 700;
      letter-spacing: 0.16em;
      text-transform: uppercase;
    }

    h1 {
      margin: 0;
      font-size: clamp(2.25rem, 8vw, 4rem);
      line-height: 1.05;
      letter-spacing: -0.05em;
    }

    .intro {
      max-width: 34rem;
      margin: 24px auto 32px;
      color: #526078;
      font-size: clamp(1rem, 3vw, 1.15rem);
      line-height: 1.8;
    }

    .github-link {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      min-height: 48px;
      padding: 0 24px;
      border-radius: 999px;
      background: #172033;
      color: #ffffff;
      font-weight: 700;
      text-decoration: none;
      transition: transform 160ms ease, background 160ms ease;
    }

    .github-link:hover,
    .github-link:focus-visible {
      background: #4f46e5;
      transform: translateY(-2px);
    }

    .github-link:focus-visible {
      outline: 3px solid #a5b4fc;
      outline-offset: 4px;
    }
  </style>
</head>
<body>
  <main>
    <p class="eyebrow">My first GitHub project</p>
    <h1>Hello, I'm RexLi5</h1>
    <p class="intro">你好！我正在学习 Git 和 GitHub，并用这个简单网页记录自己的第一次代码提交。</p>
    <a class="github-link" href="https://github.com/RexLi5" target="_blank" rel="noreferrer">
      Visit my GitHub
    </a>
  </main>
</body>
</html>
```

- [ ] **Step 4: Run validation to verify it passes**

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\validate.ps1
```

Expected: PASS with `Homepage validation passed.`

- [ ] **Step 5: Commit the tested page**

```powershell
git add index.html tests/validate.ps1
git commit -m "feat: add personal homepage"
```

Expected: a commit on `main` containing both files.

### Task 2: Beginner Documentation

**Files:**
- Create: `README.md`

**Interfaces:**
- Consumes: `index.html` and `tests/validate.ps1` from Task 1.
- Produces: Beginner-facing instructions for opening and validating the page.

- [ ] **Step 1: Create the README**

```markdown
# My First Project

这是我的第一个 GitHub 项目：一个简单的个人介绍网页。

## 本地查看

双击 `index.html`，即可在浏览器中打开。

## 检查网页

在 PowerShell 中运行：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\validate.ps1
```

## 作者

[RexLi5](https://github.com/RexLi5)
```

- [ ] **Step 2: Verify documentation commands and links**

Run:

```powershell
rg -n "index.html|tests\\\\validate.ps1|https://github.com/RexLi5" README.md
powershell -NoProfile -ExecutionPolicy Bypass -File .\tests\validate.ps1
```

Expected: `rg` prints all three references and validation prints `Homepage validation passed.`

- [ ] **Step 3: Commit the README**

```powershell
git add README.md
git commit -m "docs: add beginner instructions"
```

Expected: a second implementation commit on `main`.

### Task 3: Public GitHub Repository and First Push

**Files:**
- Modify: `.git/config` through Git commands only.

**Interfaces:**
- Consumes: The tested local `main` branch from Tasks 1 and 2.
- Produces: Public repository `https://github.com/RexLi5/my-first-project` with `origin/main` tracking configured.

- [ ] **Step 1: Confirm local repository state**

Run:

```powershell
git status --short --branch
git log --oneline --decorate -4
```

Expected: branch `main`, no uncommitted files, and commits for the design, homepage, and README.

- [ ] **Step 2: Create the public repository**

In the signed-in GitHub browser session, open `https://github.com/new`, set:

```text
Owner: RexLi5
Repository name: my-first-project
Visibility: Public
Initialize this repository with: nothing selected
```

Confirm the final form and select `Create repository`.

Expected: GitHub opens `https://github.com/RexLi5/my-first-project`.

- [ ] **Step 3: Configure the remote**

```powershell
git remote add origin https://github.com/RexLi5/my-first-project.git
git remote -v
```

Expected: `origin` shows the same URL for fetch and push.

- [ ] **Step 4: Push and complete browser authentication**

```powershell
git push -u origin main
```

Expected: Git Credential Manager may open a browser authentication prompt; after approval, output shows `main -> main` and the local branch tracks `origin/main`.

- [ ] **Step 5: Verify the published repository**

Run:

```powershell
git status --short --branch
git ls-remote --heads origin main
```

Expected: status shows `main...origin/main`, and `ls-remote` returns one `refs/heads/main` entry.

Open `https://github.com/RexLi5/my-first-project` and confirm `index.html`, `README.md`, `tests/validate.ps1`, and `docs/` are visible.
