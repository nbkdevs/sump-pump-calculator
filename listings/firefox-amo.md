# Firefox Add-ons (AMO) Listing — Sump Pump Capacity Calculator

- **Name:** Sump Pump Capacity Calculator
- **Gecko ID:** `sump-pump-calculator@waterdamagetowson.com`
- **Category:** Other / Productivity
- **Homepage URL (store field only):** https://waterdamagetowson.com/
- **Support URL:** https://github.com/nbkdevs/sump-pump-calculator
- **Privacy Policy:** `listings/PRIVACY_POLICY.md`

## Summary (no site mention)
Size residential sump pumps and 12V battery backups from inflow GPM, vertical lift, horizontal discharge run, pipe elbows, and battery Ah.

## Description (no site mention)
Quickly calculate residential sump pump sizing and backup battery runtime right from your Firefox toolbar.

Features:
- Quick presets for Light Seepage, Heavy Storm, and High Water Table basements
- Calculates Total Dynamic Head (vertical lift + horizontal 1.5" PVC friction + 90° elbow losses)
- Computes required GPH with a 25% storm safety margin and recommends a cast-iron horsepower tier (1/3 HP to 1 HP / dual-pump)
- Estimates 12V deep-cycle battery backup runtime at 50% usable depth of discharge
- One-click plain-text sizing summary copy; runs 100% offline with zero permissions

Disclaimer: Informational sizing estimate only. Verify manufacturer pump curves and local plumbing code before installation.

## Permission Justifications
- `permissions: []` — Zero permissions requested. All calculations execute locally inside `popup.html` and `popup.js` with no tab, host, or storage access.

## AMO Reviewer Notes
Click the toolbar icon, test the three presets or edit GPM, vertical lift, horizontal run, elbows, and battery Ah, and confirm instant offline updates with zero network calls.
