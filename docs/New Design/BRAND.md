# MolBhav — Brand, Logo & Motion (v1)

**Decision:** C5 gradient mark (rupee with a sprout). Mark only inside the app; the name appears only on store pages, web, email, PDF headers and the Play/OG graphics.
**Meaning:** ₹ = the price. Sprout = the crop. Amber leaf = the right price. Covers every category because it names no crop.
**Status:** assets generated and checked; Flutter code written but **not compiled here** (no Flutter SDK in the sandbox). Run the checks in §8.

---

## 1. The mark

| Variant | Use | Colours |
|---|---|---|
| `color` | light backgrounds | ₹ + stem gradient `#14583A → #3DB070`; left leaf `#F2A62B → #FFD06B`; right leaf `#1F6F4A → #9BD13F` |
| `reverse` | green or dark backgrounds, launcher, splash, dark theme | ₹ + stem `#BFE88F → #FFFFFF`; left leaf amber gradient; right leaf `#C8EA7A` |
| `mono` | buttons, tabs, notifications, stamps, one-colour print | one flat colour (`#1F6F4A`, `#14261F` or white) |

Tokens: Forest `#1F6F4A` · Ink `#14261F` · Cream `#FBF8F1` · Amber `#F2A62B` · Lime `#BFE88F`.
Geometry lives in a 96 × 96 unit box; ink bounds x 17–79, y 6–95.7. Gradients are `userSpaceOnUse` so every renderer agrees. The Dart painter uses the same numbers as the SVGs.

**Rules**
- Min size 16 px (favicon). Below 24 px use `mono`.
- Clear space = the leaf width (≈ 25 % of the mark height) on all sides.
- Do not: add the name beside the mark in the app; recolour leaves except by category (future); stretch; put `color` on green (use `reverse`); add shadows or outlines.
- Category colours may replace the **left leaf** colour inside a category screen only. Launcher, splash and store always use amber.

---

## 2. Asset inventory (`brand/` master → destination)

| File | Use | Destination in repo |
|---|---|---|
| `assets/svg/molbhav-mark-{color,reverse,mono-green,mono-ink,mono-white}.svg` | master marks | `source/brand/svg/` |
| `assets/svg/molbhav-lockup-{color,reverse}.svg` + PNG | name + mark (outlined Manrope 800, no font needed) | `source/brand/` (web, email, PDF only) |
| `assets/png/icon-launcher-1024.png`, `icon-ios-1024.png` (no alpha), `icon-ios-dark-1024.png` | iOS / launcher source | `app/assets/branding/` |
| `assets/png/adaptive-foreground-432.png`, `adaptive-monochrome-432.png` | Android adaptive + themed icon (background `#1F6F4A` in config) | `app/assets/branding/` |
| `assets/png/splash-mark-192*.png`, `splash-mark-960.png` | native splash (pre-12 / iOS, Android 12) | `app/assets/branding/` |
| `assets/png/android-notification/drawable-*/ic_stat_molbhav.png` | FCM / local notification small icon (white silhouette) | `app/android/app/src/main/res/` |
| `assets/png/web/*` | favicon, apple-touch, Icon-192/512, maskable | `app/web/` and `app/web/icons/` |
| `assets/png/store/play-store-icon-512.png`, `play-feature-graphic.png` (1024×500), `og-image.png` (1200×630) | Play Console, link previews | store listing / web host |
| `assets/png/store/oauth-consent-logo-120.png` | Google OAuth consent screen | Google Cloud console |
| `assets/png/store/razorpay-checkout-256.png` | Razorpay checkout `image` (public HTTPS URL) | host + `RazorpayService` |
| `assets/png/store/whatsapp-profile-640.png` | WhatsApp Business profile photo | Meta Business |
| `api/molbhav-mark-256.png`, `api/favicon.ico` | Swagger UI, QuestPDF report header | `api/src/MolBhav.Api/wwwroot/`, Infrastructure embedded resource |

Flutter code: `flutter/lib/core/branding/` (`mb_logo_mark.dart`, `mb_animated_splash.dart`, `mb_loader.dart`, `mb_brand_palette.dart`, `branding.dart`), tests in `flutter/test/core/branding/`, configs `flutter_launcher_icons.yaml`, `flutter_native_splash.yaml`, snippets for manifest, web head, pubspec, Swagger, QuestPDF, Razorpay.

---

## 3. Motion

### App-load splash (`MbAnimatedSplash`, 1.4 s, mark only, background Forest)
| Time | What |
|---|---|
| 0.00–0.42 s | ₹ is written: top bar, second bar, then body and leg (staggered trim-path, easeInOut) |
| 0.36–0.53 s | stem grows |
| 0.42–0.78 s | left leaf unfolds (easeOutBack, tilts in from −20°); right leaf 0.50–0.87 s |
| 0.87–1.40 s | one 4 % scale settle |
- Finishes when **animation done AND bootstrap done** (`ready` future). Min 1.4 s, never longer than bootstrap if that is slower.
- Reduce-motion (system setting): final frame immediately, no animation.
- The native splash (static mark, same size, same colour) hands off to it with no jump: native 112 px ink ↔ `markSize` 120.

### Loader (`MbLoader`)
- ₹ still; leaves breathe (scale 0.78–1.0, ±4° sway) in alternation, 1.3 s loop. `RepaintBoundary`; stops with reduce-motion.
- Sizes: page 48 (`MbPageLoader`), inline 24–40, button 20 (`MbLoader.button(color:)`, mono).
- Keep skeletons for lists and standard pull-to-refresh; use the loader for first page loads, full-screen waits and button busy states.

---

## 4. Integration map

**App**
- Splash: replace the existing splash logo widget with `MbAnimatedSplash(ready: bootstrapFuture, onFinished: …)`; navigate in `onFinished`.
- Logo in login, onboarding, Home header (`mb_hero_header.dart`), About: `MbLogoMark(size: …)`, `variant: reverse` on green/dark, `color` on light. No name beside it.
- Loaders: page-level `CircularProgressIndicator` → `MbPageLoader`; primary-button busy state → `MbLoader.button`.
- Launcher icon + native splash via the two yaml files; `flutter_native_splash` and `flutter_launcher_icons` as dev dependencies.
- Push: set the notification icon and colour (manifest snippet); iOS uses the app icon.
- Web: copy `web/*`, edit `index.html` head and `manifest.json`.
- Strings: add ARB key `commonLoading` (en "Loading…", hi "लोड हो रहा है…", mr "लोड होत आहे…") and pass it as `semanticLabel` to page loaders. Native review of hi/mr still pending.

**API**
- Swagger: favicon + mark in the top bar (snippet).
- Reports (QuestPDF): mark in the PDF header (snippet).
- No logo in JSON responses; no new endpoints.

**Third parties:** Google OAuth consent logo, Razorpay checkout image + theme colour, WhatsApp Business profile photo, Play Store icon/feature graphic, OG image for share links.

---

## 5. Claude Code prompt (copy this)

```
Model: Sonnet (mechanical wiring; no architecture decisions)
Skills: molbhav-session
Read first: ARCHITECTURE.md §2, DEVELOPMENT_PLAYBOOK.md §5, BRAND.md (this file)

TASK: Apply the new MolBhav brand (mark, launcher icons, native + animated
splash, loader) across the Flutter app and the API. Do not restyle the theme.

CURRENT STATE (find, do not guess)
- The existing splash page and logo widget are from Phase 0/1. Locate them:
    grep -ril "splash" app/lib app/assets
    grep -ril "logo" app/lib app/assets app/pubspec.yaml
- They use the old "M" logo image. Known files to touch: app/lib/main.dart,
  app/lib/app.dart, features/home/presentation/mb_hero_header.dart,
  login_page.dart, RazorpayService, NotificationService.
- State management is cubits + injectable. This work adds NO cubit and NO DI
  entries. Do NOT touch injection.config.dart.

CHANGES
1. Copy kit files:
   brand/            -> source/brand/            (masters, do not edit)
   flutter/lib/core/branding/*   -> app/lib/core/branding/
   flutter/test/core/branding/*  -> app/test/core/branding/
   flutter/assets/branding/*     -> app/assets/branding/
   flutter/android/app/src/main/res/drawable-* -> app/android/app/src/main/res/
   flutter/web/*                 -> app/web/ (icons/ subfolder for Icon-*.png, apple-touch-icon.png)
   Fix the package name in the test import to the real pubspec name.
2. pubspec.yaml: add dev deps flutter_launcher_icons, flutter_native_splash and
   `assets: - assets/branding/` (see flutter/pubspec_snippet.yaml). Keep
   package_info_plus ^10.2.1.
3. Copy flutter_launcher_icons.yaml and flutter_native_splash.yaml to app/;
   run both generators. Check the option names against the installed versions.
4. Android: add the two <meta-data> entries and the mb_notification_color
   resource (flutter/android/*_snippet.xml); keep the existing notification
   channel code, only change the small icon to @drawable/ic_stat_molbhav.
5. Splash: replace the existing splash logo with
   MbAnimatedSplash(ready: <existing bootstrap future>, onFinished: <existing navigation>).
   Do not add a second delay. Keep current redirect logic exactly as is.
6. Logo usage: swap the old logo widget in login/onboarding/Home header for
   MbLogoMark (variant reverse on the green hero, color on light surfaces).
   No name text beside the mark.
7. Loaders: replace page-level CircularProgressIndicator with MbPageLoader
   (semanticLabel from the new ARB key); primary-button busy state with
   MbLoader.button(color: <button foreground>). Leave list skeletons and
   RefreshIndicator unchanged. Report each replaced call site.
8. ARB: add commonLoading in en/hi/mr; run flutter gen-l10n.
9. Web: apply flutter/web/index_head_snippet.html and update manifest.json.
10. API: copy api/favicon.ico and api/molbhav-mark-256.png to
    api/src/MolBhav.Api/wwwroot/, add swagger-brand.css, wire Swagger per
    api/swagger_snippet.cs (UseStaticFiles first). Embed molbhav-mark-256.png in
    Infrastructure and add it to the QuestPDF report header per
    api/questpdf_snippet.cs. Add one xUnit test that the report header renders
    with the mark and does not throw.
11. Razorpay: set 'name', 'image' (URL from config key Branding:CheckoutLogoUrl,
    empty = omit) and theme color #1F6F4A in the existing options map.
12. Delete the old logo asset(s) only after nothing references them
    (grep first); list what was deleted.

DO NOT
- Edit the mark geometry or colours (BRAND.md §1 is the source of truth).
- Add the app name next to the mark inside the app.
- Add a Lottie/Rive dependency; the animation is pure Flutter.
- Change theme colours; only reference MbBrandPalette where the theme has no equivalent.

DONE WHEN
- flutter pub get; flutter gen-l10n; dart format lib test; flutter analyze -> clean
- flutter test -> the new mb_branding_test.dart passes (12 tests) and nothing else regressed
- dotnet build 0/0; dotnet test green (incl. the new report test)
- Device pass (list results): cold start shows native splash -> animated splash with no
  size jump -> home; with system "remove animations" ON the splash shows the final mark
  at once; dark theme; Android 13 themed icon; push shows the white sprout icon;
  Chrome tab shows the favicon; /swagger shows the mark; a PDF report has the mark.
- List changed files + manual steps (OAuth consent logo upload, Play Console graphics,
  WhatsApp profile photo, hosting the Razorpay logo URL).
```

---

## 6. Open items
1. **Name and mark clearance** — trademark search in classes 9, 35, 42; domain and social handles. Leaf + ₹ is a known idea, so ownability rests on the drawing and colour logic.
2. **Hand-refine geometry** — leaf curves and the ₹ leg join are good but not yet optically tuned by a designer.
3. **Devanagari wordmark** — lockups use Manrope outlines; a custom मोलभाव wordmark is still to do.
4. **Gradient in one colour** — print, stamps and fax use `mono`; confirm the vendor accepts it.
5. **iOS 18 tinted icon** — dark and light provided; tinted variant not generated.
6. **Compile check** — Dart files were written without a compiler; expect to fix at most small analyzer nits on first run.

## 7. Changelog
- v1 (11 Dec 2026): C5 gradient chosen; kit, motion and handoff written.

## 8. Verify (owner runs)
```powershell
cd app; flutter pub get; flutter gen-l10n; dart format lib test; flutter analyze; flutter test test/core/branding
cd ..\api; dotnet build; dotnet test
```
