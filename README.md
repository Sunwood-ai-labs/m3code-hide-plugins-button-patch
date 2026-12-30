<div align="center">

<p>
  <img src="assets/readme/header.svg" alt="m3code-hide-plugins-button-patch header banner" width="100%" />
</p>

<h1>m3code-hide-plugins-button-patch</h1>

<p>
  Remove the floating bottom-right <strong>Plugins</strong> button in M3 Code so it no longer overlaps the composer Send button on mobile and narrow viewports.
</p>

<p>
  <a href="https://github.com/Sunwood-ai-labs/m3code-hide-plugins-button-patch/actions/workflows/ci.yml"><img src="https://github.com/Sunwood-ai-labs/m3code-hide-plugins-button-patch/actions/workflows/ci.yml/badge.svg?branch=main" alt="CI status" /></a>
  <a href="https://github.com/MiaAI-Lab/m3code"><img src="https://img.shields.io/badge/Target-MiaAI--Lab%2Fm3code-F472B6?style=flat-square" alt="Target MiaAI-Lab/m3code" /></a>
  <a href="https://github.com/Sunwood-ai-labs/m3code-hide-plugins-button-patch/blob/main/LICENSE"><img src="https://img.shields.io/badge/License-MIT-60A5FA?style=flat-square" alt="MIT License" /></a>
</p>

<p>
  <a href="README.md"><img src="https://img.shields.io/badge/Language-English-7C3AED?style=for-the-badge" alt="English README" /></a>
  <a href="README.ja.md"><img src="https://img.shields.io/badge/%E8%A8%80%E8%AA%9E-%E6%97%A5%E6%9C%AC%E8%AA%9E-2D2640?style=for-the-badge" alt="Japanese README" /></a>
</p>

</div>

## 📱 One click, two outcomes

At 390 px wide, we clicked the center of the pink Send button. Look at the lower half of the button.

**Before**　Plugins opened. No message was sent.

<a href="assets/readme/en-before-detail.png"><img src="assets/readme/en-before-detail.png" alt="Plugins covers the lower half of Send" width="560" /></a>

**After**　The local test environment received one message with the text shown.

<a href="assets/readme/en-after-detail.png"><img src="assets/readme/en-after-detail.png" alt="The entire Send arrow is visible" width="560" /></a>

### Full chat view

Before is on the left and after is on the right. Select an image to open it at full size.

<p><a href="assets/readme/en-before.png"><img src="assets/readme/en-before.png" alt="Chat before the patch" width="48%" /></a> <a href="assets/readme/en-after.png"><img src="assets/readme/en-after.png" alt="Chat after the patch" width="48%" /></a></p>

### Desktop view

At 1280 px, Plugins was already clear of Send. Clicking (931, 799) sent one message in each run.

<a href="assets/readme/en-pc-before.png"><img src="assets/readme/en-pc-before.png" alt="Desktop before the patch" width="100%" /></a>

<a href="assets/readme/en-pc-after.png"><img src="assets/readme/en-pc-after.png" alt="Desktop after the patch" width="100%" /></a>

**Capture setup**　M3 Code `b04a1049` rendered its chat components with a fictional coding conversation and a local test connection. Both runs used Iris dark, 100% zoom and DPR 2 at 390 × 844 and 1280 × 844. At the narrow width we expanded the composer, entered identical text and clicked (351, 801). No server or model received a message.

In Settings → Labs, **Boring sidebar (group by project)** was on and **Two-line folder rows** was off for all projects across all environments.

## ✨ Overview

In [MiaAI-Lab/m3code](https://github.com/MiaAI-Lab/m3code), `M3PluginSlotHost` renders a fixed floating `Plugins` pill at `bottom: 14px; right: 16px; z-index: 50`. On mobile browsers and narrow windows, that button sits directly over the chat composer's Send button and causes accidental taps.

This repository provides a minimal, cleanly reversible Git patch plus one-command helper scripts to remove the floating button, rebuild `apps/web`, and sync the built static client into `apps/server/dist/client`.

## 🎯 Target

| Item | Value |
| --- | --- |
| Upstream repository | [`MiaAI-Lab/m3code`](https://github.com/MiaAI-Lab/m3code) |
| Verified commit | `b04a1049af3a1d33ac37f7da6d01d90894575278` |
| Patched file | `apps/web/src/components/M3PluginSlotHost.tsx` |

## 🧩 What the Patch Changes

- [`patches/hide-plugins-button.patch`](patches/hide-plugins-button.patch) removes only the fixed bottom-right `<button aria-label={gt("M3 Plugins")}>...</button>` launcher at the end of `M3PluginSlotHost`.
- Existing plugin iframe slots, the postMessage bridge, and server-side `/api/m3-plugins` endpoints remain untouched.

## 🚀 Usage

### Windows (PowerShell)

Apply the patch, rebuild `apps/web`, and sync `apps/web/dist` into `apps/server/dist/client` (when present):

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code"
```

Apply the patch only (skip building `apps/web`):

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code" -SkipBuild
```

Revert the patch:

```powershell
.\apply-patch.ps1 -RepoPath "C:\path\to\m3code" -Revert
```

### macOS / Linux

```bash
./apply-patch.sh /path/to/m3code
```

Skip the web build or revert:

```bash
./apply-patch.sh /path/to/m3code --skip-build
./apply-patch.sh /path/to/m3code --revert
```

### Direct `git apply`

```bash
git -C /path/to/m3code apply /path/to/m3code-hide-plugins-button-patch/patches/hide-plugins-button.patch
```

> [!TIP]
> Because M3 Code serves static client files directly from `apps/server/dist/client`, reloading the browser tab or app window is enough after syncing the build—no server restart is required.

## 🗂️ Repository Layout

```text
m3code-hide-plugins-button-patch/
├── .github/workflows/ci.yml           # Patch, script syntax, and README lint CI
├── .readme-polish.json                # README layout and asset lint manifest
├── assets/readme/
│   ├── *.png                          # English and Japanese comparison screenshots
│   ├── icon.svg                       # Flat geometric project icon
│   ├── header.svg                     # English README header banner
│   └── header-ja.svg                  # Japanese README header banner
├── patches/
│   └── hide-plugins-button.patch      # Minimal git diff for M3PluginSlotHost.tsx
├── scripts/
│   └── lint_readme_polish.py          # Local README and asset validator
├── apply-patch.ps1                    # Windows apply/build/sync/revert script
├── apply-patch.sh                     # macOS/Linux apply/build/sync/revert script
├── README.md                          # English documentation
├── README.ja.md                       # Japanese documentation
└── LICENSE                            # MIT License
```

## 🧪 Verification

Run the local README and patch checks without external dependencies:

```bash
python scripts/lint_readme_polish.py --repo .
git apply --stat patches/hide-plugins-button.patch
```

## 📄 License

Released under the [MIT License](LICENSE).

Interface source [M3 Code](https://github.com/MiaAI-Lab/m3code/tree/b04a1049af3a1d33ac37f7da6d01d90894575278) · [MIT](https://github.com/MiaAI-Lab/m3code/blob/b04a1049af3a1d33ac37f7da6d01d90894575278/LICENSE) · © 2026 T3 Tools Inc. and MiaAI-Lab.
