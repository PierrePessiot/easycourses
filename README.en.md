# 🛒 EasyCourses

[![Live demo](https://img.shields.io/badge/demo-live-1B7F5C)](https://pierrepessiot.github.io/easycourses/)
[![MIT License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Personal data check](https://github.com/PierrePessiot/easycourses/actions/workflows/privacy.yml/badge.svg)](https://github.com/PierrePessiot/easycourses/actions/workflows/privacy.yml)

[🇫🇷 Français](README.md) · 🇬🇧 English

A simple, fast and good-looking shopping list, built for your phone: aisles, quantities, in-store mode, monthly budget, price tracking and spending stats.

**👉 [Try the demo](https://pierrepessiot.github.io/easycourses/)** (local version, sample data)

> The app interface is in French.

<p align="center"><img src="docs/captures/demo.gif" width="300" alt="Adding an item, checking items, then budget and stats"></p>

<p align="center">
  <img src="docs/captures/iphone-list.png" width="240" alt="Shopping list by aisle">
  <img src="docs/captures/iphone-budget.png" width="240" alt="Monthly budget">
  <img src="docs/captures/iphone-stats.png" width="240" alt="Spending stats">
</p>
<p align="center">
  <img src="docs/captures/iphone-tickets.png" width="240" alt="Imported receipts">
  <img src="docs/captures/iphone-prices.png" width="240" alt="Price comparison between stores">
  <img src="docs/captures/iphone-dark-list.png" width="240" alt="Dark mode">
</p>

## Features

- **List by aisle**: quick add ("Lait x6", "2 kg riz"), paste a whole list, custom aisles, sort A → Z, by price or manually.
- **In-store mode** 🛒: big buttons, checked items move to the bottom, running basket total.
- **Template lists** and suggestions for items you buy regularly.
- **Budget**: monthly envelope, amount left to spend, end-of-month projection, estimated cost of the list.
- **Prices**: price history for each item and comparison between stores.
- **Stats**: spending by week, month or year, average basket, most bought items.
- Light / dark themes, moods, text sizes, backup and restore.

### Guided tour

On first launch, a 6-screen tour introduces the app: adding and checking items, the ⋯ menu, receipts, budget and stats, settings. The **"Ne plus afficher au lancement"** (don't show at launch) box, checked by default, keeps it from coming back. In the Claude version, this choice is saved to your account, so it also applies on your other devices. You can replay the tour anytime from **⚙️ Settings**.

## Two versions, one file

Everything lives in `index.html` (plus `pdfjs/` to read PDF receipts). The app detects where it runs on its own.

| | Local version | Claude version |
|---|---|---|
| Where | Any browser, GitHub Pages, or the file opened directly | Published as an *artifact* on [claude.ai](https://claude.ai) |
| Account | None | Claude account |
| Storage | In the browser (`localStorage`) | The artifact's shared storage |
| List shared and synced between several people | ❌ | ✅ live |
| Receipt import (photo, PDF, text) read by AI | ❌ | ✅ |
| Assistant ✨ ("where is milk cheapest?") | ❌ | ✅ |
| Dictation 🎤 | ❌ | ✅ |
| Sample data on first launch | ✅ | ❌ (the list starts empty) |

### Local version

- **Online**: open the [demo](https://pierrepessiot.github.io/easycourses/).
- **On your computer**: download the repository (*Code → Download ZIP*) and open `index.html`.
- **Your own online copy**: fork the repository, then *Settings → Pages → Deploy from a branch → main / (root)*.

On first launch, sample data is loaded to show the app. To start from scratch: **⚙️ Settings → Tout réinitialiser** (reset everything). The list stays in your browser: remember to **export a backup** now and then (Settings → Sauvegarde).

### Claude version (shared list)

1. Download `index.html`, `pdfjs/pdf.js` and `pdfjs/pdf.worker.js`.
2. In a conversation on claude.ai, attach these three files and ask:
   > Publish these files as an artifact, keeping the `pdfjs/` folder. Declare the capabilities: shared storage (`db`), Claude calls with images (`sample`), dictation (`dictation`), downloads (`downloads`) and user profile (`user`).
3. Open the artifact: the list is empty and ready.
4. To shop together, use **Share** on the artifact and invite each person as an **Editor**. Everyone opens the artifact signed in to their Claude account, and the list syncs live.

Someone who just opens the link without being invited as an editor sees the list read-only.

## Privacy

- The local version sends no data anywhere: everything stays in the browser. Only the font is loaded from Google Fonts.
- The Claude version stores the list in the artifact's storage, visible only to the people you share it with.
- This repository contains no real data. The `scripts/check-privacy.sh` script (run on every commit and every pull request) blocks emails, share links, identifiers, phone numbers, API keys and data files.

## Contributing

```bash
git clone https://github.com/PierrePessiot/easycourses.git
cd easycourses
git config core.hooksPath .githooks   # turns on the check before each commit
```

To also block your own words (first names, city…), list them in a `.privacy-words` file, one per line (a `!word` line allows an exception). This file is ignored by git and never published.

To test, just serve the folder: `python3 -m http.server` then open http://localhost:8000.

## License

[MIT](LICENSE) © PierrePessiot. The `pdfjs/` folder contains Mozilla's [pdf.js](https://github.com/mozilla/pdf.js), under the Apache 2.0 license.
