# MolBhav – Play Console upload checklist (19 Dec 2026)

Package: `com.molbhav.mol_bhav` · Version: `1.0.0+1` · Bundle: `app/build/app/outputs/bundle/release/app-release.aab` (77 MB, signed with the MolBhav upload key)

## 0. Before you start
- [ ] Back up `C:\Users\usern\molbhav-upload.jks` and its passwords somewhere safe (only copy is on this PC).
- [ ] API reachable: `https://molbhav-api.jagtech.in/api/v1` (PC on hotspot, API + tunnel running) — reviewers and testers need it live.
- [ ] Decide the Play listing language: English default, add Hindi and Marathi.

## 1. Create the app (Play Console → Create app)
- [ ] App name: MolBhav (max 30 characters).
- [ ] Default language: English (India). App (not game). Free. Accept the declarations.

## 2. Store listing
- [ ] Short description (max 80) and full description (max 4000) — English, Hindi, Marathi.
- [ ] App icon 512×512 PNG.
- [x] Feature graphic 1024×500 PNG: `docs/PlayStore/feature-graphic/feature-graphic-1024x500.png` (source: feature.html).
- [ ] Phone screenshots: `docs/PlayStore/screenshots/en|hi|mr/01–06.png` (1080×1920). Upload each language to its own listing.
- [ ] Category: Business or Tools. Contact email: jagtecch@gmail.com (temporary; check the spelling, the domain is jagtech.in).

## 3. App content (Policy → App content)
- [x] **Privacy policy URL**: already hosted; paste the URL (send it to me to put in the data-safety notes).
- [x] **Account deletion URL**: already hosted; paste the URL. In-app path: More → Delete account.
- [ ] **Data safety**: fill from `docs/PlayStore/data-safety-answers.md`.
- [ ] **Ads**: declare "Yes, contains ads" (AdMob).
- [ ] App access: login needed — give reviewers a test phone number and how the OTP works (or a test account).
- [ ] Content rating questionnaire, target audience (18+), news app: No, government app: No, financial features: none.

## 3a. Government information rejection and app links (version 1.0.2+3)
- [ ] Set `DeepLinks__AndroidSha256Fingerprints` on the API (Play Console → App signing → *App signing key certificate*), restart it, and check `https://molbhav-api.jagtech.in/.well-known/assetlinks.json` returns 200.
- [ ] Paste the updated full description from `listing-en|hi|mr.md` (it now links the official sources).
- [ ] App access: tell the reviewer that "Data sources & disclaimer" is on the sign-in screen and under More.
- [ ] Build with the usual release settings (API address, AdMob IDs), upload, then Publishing overview → Send for review.

## 4. Subscriptions (optional for v1 — can be added during the 14-day closed test)
- [ ] Create product ID `molbhav_pro` with a base plan and price.
- [ ] Link a Play service account to the API for receipt checks (see the payment setup notes).
- [ ] Add licence testers (your Gmail) for test purchases.

## 5. Upload and test (Testing → Closed testing)
- [ ] Create a closed track, upload `app-release.aab`, accept Play App Signing.
- [ ] Add testers (email list) — **12 testers must opt in and stay 14 days** before you can apply for production (new personal accounts).
- [ ] Release notes (en, hi, mr): first release, features list.
- [ ] Install from the Play test link; check: sign-in, Home, Compare, Trends, Estimator, Reports, Suggestion Box, ads show, subscription purchase flow.

## 6. AdMob (apps.admob.com)
- [ ] **Real ads need this order:** upload the `.aab` to Internal testing → publish the app on Play → in AdMob open the app and click **Add store** to link the Play listing → wait for AdMob's review. Until then ads serve in a limited way (or not at all).
- [ ] App "Mol Bhav" is "Requires review" with limited serving — once the listing is linked and reviewed, the status clears.
- [ ] Tablet/test APKs built without the real AdMob IDs show Google test ads ("Test Ad"). Only the release `.aab` carries the real IDs.
- [ ] Never tap your own real ads or load them repeatedly while testing — it can get the AdMob account limited. Use test ads for layout checks.
- [ ] New ad units can take up to an hour to start serving; a new app may see low ad fill for the first few days.
- [ ] Ad units: banner `…/1184997184`, native `…/6795530406` (new, can take up to 1 hour), interstitial `…/8963414853`, rewarded `…/5235922835` (video ads off by default).
- [ ] Add `app-ads.txt` on your developer website if Play asks.

## 7. Production
- [ ] After 14 days with 12 testers: Dashboard → Apply for production, answer the questions.
- [ ] Create a production release with a higher version code each time (`1.0.1+2`, …).
- [ ] Staged rollout (e.g. 20%) and watch crashes/ANRs in Android vitals.

## Known open items
- [ ] Move the API off the PC (OVH VPS Singapore ₹420/month, or Oracle once capacity opens).
- [ ] 47 products still without pictures; 3 new fruit products (Cherry, Peach, Apricot) have none.
- [ ] Hindi/Marathi wording reviewed by a native reader.
- [ ] MSG91 DLT registration for real SMS OTP.
