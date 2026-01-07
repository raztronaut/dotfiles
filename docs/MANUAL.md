# Dotfiles Manual 📘

Welcome to the extended manual. This document explains **how** to use the tools included in this configuration and **why** they were chosen.

## 1. The Core Philosophy
This setup is designed for **Speed** and **Hygiene**.
- **Speed**: Everything must feel instant (Rust-based tools).
- **Hygiene**: No global clutter (using `mise` instead of global installs).

---

## 2. Navigation (The "Speed Suite")

### `zoxide` (The smarter `cd`)
Instead of typing `cd ~/Developer/project/src`, you just type `z src`.
- **How it works**: It learns your most visited directories.
- **Commands**:
    - `z foo`: Jump to the best match for "foo".
    - `zi`: Interactive selection (uses fzf).

### `yazi` (The Terminal Finder)
A blazing fast file manager that lives in your terminal.
- **Trigger**: `y`
- **Features**:
    - **Navigation**: Vim-keys (`h` `j` `k` `l`) or Arrow keys.
    - **Preview**: See images, PDFs, and syntax-highlighted code instantly.
    - **Selection**: Press `Space` to select files, `d` to trash.

---

## 3. Searching

### `ripgrep` (`rg`)
The fastest text searcher in existence.
- **Trigger**: `rg "text to find"`
- **Why**: It automatically ignores `node_modules`, `.git`, and files in `.gitignore`.
- **Power Move**: `rg "function App" -t js` (Search only JS files).

### `fd` (The smarter `find`)
Find files by name.
- **Trigger**: `fd code`
- **Why**: defaults to smart case-sensitivity and ignores hidden junk.

---

## 4. Environment Management

### `mise`
We do not use `nvm`, `pyenv`, or global `npm install`. We use **mise**.
- **Concept**: A single tool to manage all runtimes.
- **Usage**:
    - `mise use node@20` (Installs Node 20 for the *current folder*).
    - `mise use python@3.12`
    - `mise x -- npm install` (Run a command in a temporary environment).
- **Dotfiles**: It reads `.mise.toml` or `.tool-versions` automatically.

---

## 5. Git Workflow

### `lazygit` (Visual Git)
(Recommended installation: `brew install lazygit`)
- **Trigger**: `lg` (if aliased) or `lazygit`.
- **Why**: Stage individual lines, interactive rebase, and resolve conflicts visually without leaving the terminal.

### `glog` (The Graph)
A custom alias included in these dotfiles.
- **Trigger**: `glog`
- **Result**: A beautiful, color-coded ascii graph of your git history.

---

## 6. AI Workflows

### `copy-context`
A custom function designed for LLM prompting.
- **Problem**: "I need to give the AI my file structure but `ls -R` is too messy."
- **Solution**: Run `copy-context`.
- **Result**: Copies a clean `tree` output (ignoring node_modules/git) to your clipboard, ready to paste into ChatGPT/Claude/Gemini.
