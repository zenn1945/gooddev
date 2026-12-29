<div align="center">

<!-- Hacker Terminal Header -->
<img src="https://capsule-render.vercel.app/api?type=rect&color=0:020604,100:052e16&height=6&section=header&animation=twinkling" alt="Top Terminal Bar" width="100%" />

<br/>

<!-- Big Hacker Typewriter Title -->
<a href="https://github.com/zenn1945/gooddev">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=800&size=54&duration=2200&pause=2500&color=4ADE80&center=true&vCenter=true&width=720&height=78&lines=%3E_GoodDev;%3E_GoodDev_" alt="GoodDev Typewriter Title" />
</a>

<!-- Hacker Typewriter Subtitle -->
<a href="https://github.com/zenn1945/gooddev">
  <img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=19&duration=2400&pause=900&color=22C55E&center=true&vCenter=true&width=760&height=42&lines=%2Fgooddev+%3Cyour+idea%3E;Research+First.+Answer+Second.;Explain+Like+Richard+Feynman.;Brutally+Honest.+Zero+Yes-Man+Fluff.;Optimal+6-Element+Coding+Prompts." alt="GoodDev Typewriter Subtitle" />
</a>

<br/>

<!-- Cohesive Hacker Green Badges -->
<p>
  <a href="https://github.com/zenn1945/gooddev/stargazers">
    <img src="https://img.shields.io/github/stars/zenn1945/gooddev?style=for-the-badge&logo=github&color=16a34a&labelColor=050a06" alt="Stars" />
  </a>
  <a href="https://github.com/zenn1945/gooddev/blob/main/LICENSE">
    <img src="https://img.shields.io/badge/License-MIT-22c55e?style=for-the-badge&labelColor=050a06" alt="License MIT" />
  </a>
  <img src="https://img.shields.io/badge/Zero_Dependencies-100%25-16a34a?style=for-the-badge&labelColor=050a06" alt="Zero Dependencies" />
  <img src="https://img.shields.io/badge/OS-Windows%20%7C%20macOS%20%7C%20Linux-22c55e?style=for-the-badge&labelColor=050a06" alt="Supported OS" />
</p>

<p>
  <img src="https://img.shields.io/badge/Antigravity-Ready-15803d?style=flat-square&labelColor=050a06" alt="Antigravity" />
  <img src="https://img.shields.io/badge/Claude%20Code-Ready-15803d?style=flat-square&labelColor=050a06" alt="Claude Code" />
  <img src="https://img.shields.io/badge/OpenCode-Ready-15803d?style=flat-square&labelColor=050a06" alt="OpenCode" />
  <img src="https://img.shields.io/badge/Cursor-Ready-15803d?style=flat-square&labelColor=050a06" alt="Cursor" />
  <img src="https://img.shields.io/badge/Windsurf-Ready-15803d?style=flat-square&labelColor=050a06" alt="Windsurf" />
  <img src="https://img.shields.io/badge/Codex%20CLI-Ready-15803d?style=flat-square&labelColor=050a06" alt="Codex CLI" />
</p>

</div>

---

## ⚡ One-Line Install (No Clone Needed)

No `git clone`, no `node_modules`. The installer **only shows coding agents detected on your machine**.

### 🐧 Linux (All Distros) & 🍎 macOS
```bash
curl -fsSL https://raw.githubusercontent.com/zenn1945/gooddev/main/install.sh | bash
```

### 🪟 Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/zenn1945/gooddev/main/install.ps1 | iex
```

> **Interactive Controls:**
> `↑ / ↓` move cursor · `Space` toggle select · `Enter` confirm install · `Q` cancel

---

## 🧠 What Is GoodDev?

**GoodDev** is an open-source **AI skill & `/gooddev` slash command** that turns raw ideas into sharp, efficient **6-element coding prompts**.  
It is **not a yes-man**. It acts like a **strict, sharp, research-driven expert** who explains everything as simply as **Richard Feynman** (elementary-school clarity, zero missing details).

### ✨ How `/gooddev <your idea>` Works

| Step | What the AI Does |
| :---: | :--- |
| **1. Scope** | Asks whether to stay active for **1 prompt**, **1 session**, or **1 project** |
| **2. Research First** | Researches your topic & target platform (Web, Android, iOS, macOS, Windows, Linux, etc.) before judging |
| **3. Interview** | Asks simple, non-technical questions about your goal, platform, users, expected outcome, and suggests **5–10 relevant UI design styles** (Glassmorphism, Liquid Glass, Neumorphism, Bento Grid, Neo-Brutalism, etc.) |
| **4. Examples (Optional)** | Given a **URL** or **screenshot**, deeply analyzes UI/UX, layout, colors, features, and flows |
| **5. Brutal Critique** | Lists **as many flaws as possible** (worst first), gives **at least 1 counter-argument**, separates `[Fact]` vs `[Opinion]`, and proposes better options with risks |
| **6. Approval** | Presents a complete summary of everything learned — **waits for your approval** before generating the prompt |
| **7. 6-Element Prompt** | Outputs a crisp **Role, Context, Task, Format, Examples, Constraints** prompt + a simple Feynman summary |

---

## 🛠️ Manual Installation

| Coding Agent | Target Path | Source File |
| :--- | :--- | :--- |
| **Antigravity** | `~/.gemini/config/skills/gooddev/SKILL.md` | [`SKILL.md`](SKILL.md) |
| **Claude Code** | `~/.claude/commands/gooddev.md` | [`commands/claude-code/gooddev.md`](commands/claude-code/gooddev.md) |
| **OpenCode** | `~/.config/opencode/commands/gooddev.md` | [`commands/opencode/gooddev.md`](commands/opencode/gooddev.md) |
| **Cursor** | `~/.cursor/rules/gooddev.md` | [`SKILL.md`](SKILL.md) |
| **Windsurf** | `~/.codeium/windsurf/memories/gooddev.md` | [`SKILL.md`](SKILL.md) |
| **Codex CLI** | `~/.codex/prompts/gooddev.md` | [`commands/claude-code/gooddev.md`](commands/claude-code/gooddev.md) |

---

## 🚀 Usage

In your installed coding agent, simply run:

```text
/gooddev I want to build a simple personal expense tracker app
```

---

## 📁 Repository Structure

```text
gooddev/
├── SKILL.md
├── install.sh
├── install.ps1
├── commands/
│   ├── claude-code/gooddev.md
│   └── opencode/gooddev.md
├── LICENSE
├── .gitignore
└── README.md
```

---

<div align="center">

<img src="https://img.shields.io/badge/Made_with_Honesty-by_zenn1945-16a34a?style=for-the-badge&labelColor=050a06" alt="Made by zenn1945" />

<br/><br/>

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:050a06,50:064e3b,100:059669&height=110&section=footer" alt="Footer" width="100%" />

</div>
