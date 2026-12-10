# Lanpixo iOS 0.2.1 (8) — 10 December 2026

The owner requested a temporary ad-free release while the AdMob account is suspended. Android is outside this change.

## Behavior

- No Google Mobile Ads or UMP package, initialization or requests.
- No AdMob application identifier, ad unit IDs or SKAdNetwork list in the exported app.
- No banners, interstitials, rewarded buttons or ad consent controls.
- Extended TCP checks are free. Existing encoded `adCreditLedger` balances remain local and are not consumed. An interrupted reservation is refunded at startup.
- No in-app purchases or account requirement.
- Advertising cannot be restored remotely in this binary. Restoration needs another reviewed app update and corresponding privacy/metadata changes.

## Binary evidence

- Application source: `79566a6a580c06dd4249717a58e7fc39b2cb4923`.
- Simulator and device validation: https://github.com/fparak/lanpixo/actions/runs/48474668514 — passed.
- Signed archive, core tests, IPA export and Apple upload: https://github.com/fparak/lanpixo/actions/runs/48474703275 — passed. Delivery `e34d5485-0d4c-4c1a-b26e-c87cc4d25eee`.
- Signed IPA SHA256: `05a5a4b752c03d366ea72e9134c4c0fdbf2f7194465492795183011d4e786992`.
- Actual IPA inspected: version 0.2.1, build 8, bundle `com.netora.scanner`; signature present; no advertising frameworks, Google/UMP symbols, ad identifiers or SKAdNetwork list. Two speed-test privacy categories remain.

## Store work

- Advertising submission 0.2.0 (5) was withdrawn; App Store Connect showed Developer Rejected.
- Published App Privacy reduced from nine categories to Other Data Types and Other Usage Data, linked, functionality/analytics, no tracking.
- EN/TR public policy URLs switched to the existing ad-free policy https://epx-studio.com/privacy/lanpixo-ios.html (Turkish anchor `#tr`).
- Embedded policy updated for 0.2.1; a newer website HTML is prepared locally, but has not been deployed. The existing public policy describes the same data flows.
- EN/TR descriptions and review notes now describe free extended checks and no advertising. Advertising age-rating answer changed to No; owner's 18+ override retained.

## UI verification

- Full UI workflow https://github.com/fparak/lanpixo/actions/runs/48474668567 passed: four tests each on iPhone 16 Pro Max and iPad Pro 13-inch M4, iOS 18.5 simulator, zero failures.
- Cases cover English/light tabs, Turkish/dark tabs, largest accessibility text, portrait/landscape and opening/dismissing Privacy. Ad controls are absent.
- Focused privacy regression https://github.com/fparak/lanpixo/actions/runs/48474668582 passed on both devices, independently of screenshot capture.
- Actual privacy sheets inspected in `qa/ui8phone` and `qa/ui8ipad`: readable content and visible Done action. Network screenshots show an empty simulator inventory; these are not real LAN discovery results.

## Release status

- Apple processed build 8 VALID. Replacement 0.2.1 (8) submitted on 10 December 2026 at 08:02 Europe/Istanbul; App Store Connect showed **Waiting for Review**.
- Submission: `25243b32-2410-427e-beef-bfe67128aab6`. The earlier advertising submission `49381cc6-e176-4929-905d-fd06971ca4e4` is Removed. Automatic release after approval remains selected.
- The same build was added to the existing internal `Lanpixo Device Tests` group. This records assignment, not an independently verified installation.
- Local submission proof: `qa/app-store-adfree-submitted-20261210.jpg`.
- Builds 6 and 7 were uploaded successfully and processed VALID but not sent to review after privacy navigation failed on iPhone and iPad. Changing only the tap target and then explicit push state did not resolve it. Build 8 uses a dismissible privacy sheet, a plain button with an explicit hit region, and removes obsolete empty banner insets. Earlier failed runs are retained as history and are not passing evidence.
- Physical-device ad-free upgrade has not been independently tested. Earlier LAN accuracy and ad/credit behavior were owner-reported.
