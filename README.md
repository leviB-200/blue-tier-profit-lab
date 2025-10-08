# Blue Tier Profit Lab

A no-build, single-file web app for fast pricing and profit math — tailor‑made for contractors, roofers, and public adjusters.

**Why this exists:** You (Levi) constantly need to quote jobs, check margins, compare markup vs margin, and sanity‑check waste factors.
This tiny tool runs anywhere (desktop, phone) and can be hosted on GitHub Pages in minutes.

## Features
- **Target Price**: Enter cost and target profit margin → get the sell price (and markup).
- **Profit %**: Enter price and cost → see actual margin and markup.
- **Roofing Waste Helper**: Squares, pitches, waste, ridge/hip/valley helpers.
- **Commission & Overrides**: Quick math for PA/GC commissions.
- **Loan / Payment Calc**: Monthly payment, total interest (useful for vehicle/equipment).
- **Breakeven**: Needed price at desired margin or required volume at current price.
- **All local**: No backend, no tracking.

## Quick Start
1. Create a new repo on GitHub (e.g., `blue-tier-profit-lab`).
2. Upload **all files** from this folder.
3. In **Settings → Pages**, set:
   - **Source:** Deploy from a branch
   - **Branch:** `main` (or `master`) → `/root`
4. Visit the published URL (GitHub will show it in the Pages section).

## Deploy to Tiiny Host (shareable link in ~60 seconds)

Tiiny Host lets you publish static sites by uploading a single `.zip`. Use the
helper script included here:

```bash
./scripts/package-tiinyhost.sh
```

The script creates `dist/blue-tier-profit-lab-tiinyhost.zip` with the latest
`index.html` and this README. Upload that file at [tiiny.host](https://tiiny.host/)
and the platform will return a public link you can share with adjusters or subs.

**Manual alternative:** Zip up `index.html` yourself and drag/drop it into
Tiiny Host’s uploader.

## Developer Notes
- Single-file app (`index.html`) with inline CSS/JS (no build tools needed).
- Clean, responsive UI.
- MIT licensed. Adapt as you like.
