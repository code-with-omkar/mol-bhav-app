# MolBhav — final production checklist

Work top to bottom. Tick a line only after you have tested it on the tablet
against the production API. "Config" notes say what the code needs switched on.

## 0. Findings that decide the scope (read first)

The local API start script (`deploy-local/start-api.ps1`) sets only the database,
JWT, proxy, support email and Play product IDs. The base `appsettings.json` has:

| Feature | Default | What it means for launch |
|---|---|---|
| OTP login | `Authentication:LoginMethods:Otp = false` | Only phone + password works. OTP needs MSG91 or WhatsApp keys and DLT. |
| Google sign-in | `Authentication:Google:Enabled = false`, no client ID | Button is hidden or fails until a Google OAuth client is added. |
| Password reset | `PasswordReset:Enabled = false` (channel WhatsApp) | "Forgot password" cannot send a code. |
| Push notifications | no Firebase / FCM key in the script | App needs `google-services.json`; API needs a Firebase service account. |
| Play billing | package + product IDs only, no service-account key | Purchases can't be verified until the Play service account is linked. |

Decide for each: **ship it enabled** (needs keys + test) or **ship it hidden/off**
(test that the app behaves cleanly without it). Do not ship a half-working button.

## 0b. Test round 1 results (2026-12-20)

**Working:** onboarding, Home, price trends, suggestion box, reports, cost estimator, report-download push.

**Decided: must ship ON** — OTP login, Google sign-in, password reset, push, Play billing.
Open bugs: OTP says the code is wrong; password-reset code is not confirmed.

| Item | Status |
|---|---|
| Similar-product switch on Trends showed an empty chart | Fixed in code (moves to a market that trades the product). Needs tablet check |
| Watchlist limit "missing" | Already exists: Free 10 slots, +5 per ad up to 25 (alerts 5, +2 up to 11). Omkar was Pro during the test. Re-test with a Free account |
| Reports / estimator "work without subscription" | By design for Free: price-history reports unlock by watching ads; estimator is free |
| Report-download notification logo | Large coloured logo + brand colour added. Needs tablet check |
| Weather | Off in release builds (no `WEATHER` define). Nothing to do |
| Alerts by push + WhatsApp | Code exists with per-user switches. Needs MSG91 key, approved WhatsApp template, and the WhatsApp alerts flag on |
| Subscriptions screens | `Subscriptions` app feature is **off by default** — switch it on in Admin → App features |
| Support email | jagtecch@gmail.com confirmed |

## 1. Sign-up and login
- [ ] Register with phone + password (new number), land on business profile, then Home
- [ ] Log in, log out, log in again; session survives app restart
- [ ] Wrong password shows a clear message; rate limit message after repeated tries
- [ ] Refresh token works after the 15-minute access token expires (leave app 20 min)
- [ ] OTP login — **on** (provider keys set, real SMS/WhatsApp arrives) or **hidden**
- [ ] Google sign-in — **on** (OAuth client set, works on a Play-signed build) or **hidden**
- [ ] Forgot password — **on** (code arrives, new password works) or **hidden**
- [ ] Change password (More → Password); old password stops working
- [ ] Delete account (More → Delete account) removes the user; matches the hosted deletion page
- [ ] Admin user can log in; a normal user cannot open admin screens

## 2. Onboarding
- [ ] Business profile saves (name, business type, state/district)
- [ ] Permissions screen: notification permission prompt appears once; denying is handled
- [ ] No category screen for new sign-ups (single category auto-selected)
- [ ] Language switch English / Hindi / Marathi applies everywhere, no leftover English

## 3. Home
- [ ] Summary bar shows watchlist moves and prices-updated count (0 when empty)
- [ ] Top opportunities card shows deals; "No new opportunities" state is clean
- [ ] Quick shortcuts all open the right screen
- [ ] Home banners: one row per shape, tap opens the link, swipe works
- [ ] Notice banner (app notice) appears when set by admin and can be dismissed
- [ ] Pro users see no ads; Free users see banner/native ads in the right places only

## 4. Markets, prices and trends
- [ ] Mandi prices: state/district/market filters, search, sort, "fresh only"
- [ ] Compare markets: pick product + markets, best market highlighted, share works
- [ ] Price trends: 7D / 30D / 90D / 1Y; 90D and 1Y gated for Free (upsell), open for Pro
- [ ] Trend insights, related markets and "good time to buy" render with real data
- [ ] Price status screen shows last update date and source
- [ ] Prices in app match the government feed for 3 spot-checked mandis
- [ ] Products with no photo (Cherry, Peach, Apricot) show a clean placeholder

## 5. Watchlist
- [ ] Add and remove products from the picker (no category chip)
- [ ] Watchlist shows today's price and change vs yesterday
- [ ] Empty watchlist shows "Add to watchlist" button, not "Retry"
- [ ] Free-tier watchlist limit enforced with an upgrade prompt

## 6. Alerts and opportunities
- [ ] Create a price alert rule (above/below), edit it, delete it
- [ ] Alert fires after the scan; appears in Alerts and as a notification
- [ ] Opportunity details load; "see prices at best market" opens the market
- [ ] Alerts list counts match what is shown (earlier "(0)" vs Home mismatch is fixed)
- [ ] Notification preferences: each toggle saves and is respected

## 7. Push notifications
- [ ] `google-services.json` in the app and a Firebase service account on the API
- [ ] Device token registers after login and refreshes after reinstall
- [ ] Test push from admin arrives with app closed, in background and in foreground
- [ ] Tapping the notification opens the right screen
- [ ] Turning a category off in preferences stops those pushes
- [ ] Logout stops pushes to that device

## 8. Tools and reports
- [ ] Cost estimator: quantity, freight, handling → correct total and savings
- [ ] Estimate saved and shareable
- [ ] Reports: generate weekly summary; PDF has the new logo, correct numbers and share works
- [ ] Reports respect Free vs Pro limits

## 9. Subscription and payments
- [ ] `molbhav_pro` product created in Play Console (or the upsell is hidden)
- [ ] Plans screen shows correct price and benefits
- [ ] Purchase with a Play licence tester succeeds; tier becomes Pro; ads disappear
- [ ] Restore purchase works on a second device
- [ ] Expiry and cancellation return the account to Free (background job runs)
- [ ] Coupons: valid coupon applies, invalid shows an error

## 10. Ads (AdMob)
- [ ] Release build uses real IDs; no "Test Ad" label anywhere
- [ ] Banner, native and (if enabled) interstitial/rewarded show for Free, never for Pro
- [ ] Ads never cover buttons or appear on login, checkout or reports screens
- [ ] AdMob app linked to the Play listing (needed to lift limited serving). Order: upload `.aab` to Internal testing → publish on Play → AdMob **Add store** → wait for review. See `upload-checklist.md` §6.
- [ ] Do not tap your own real ads while testing (risk of an AdMob account limit); check layout with test ads

## 11. Support and legal
- [ ] Help & Support opens; raise a ticket, ticket thread replies appear
- [ ] Suggestion box submits and shows under My suggestions; admin sees it
- [ ] Privacy policy, terms and deletion pages open from the app and the Play listing
- [ ] Support email address is monitored (`jagtecch@gmail.com` — check spelling)

## 12. Other screens
- [ ] Weather, suppliers (directory, call/WhatsApp buttons), app version/force-update prompt
- [ ] Feature flags (app features) turn screens on/off without a rebuild

## 13. Admin app (you only)
- [ ] Dashboard counts correct; Users list and role/tier changes
- [ ] Mandis, products, categories, units, states: add/edit/deactivate
- [ ] Prices ingestion schedule runs on time; manual pull works; backfill works
- [ ] Banners: add with image, per-banner shape, activate, delete
- [ ] Campaigns, coupons, notices, notifications broadcast, tickets, reports, audit log

## 14. Backend and infrastructure (the biggest launch risk)
- [ ] API runs somewhere that is always on (today: your PC on one hotspot)
- [ ] Hosting decision made: OVH VPS-1, Oracle (after Pay As You Go) or Cloudflare Containers
- [ ] Postgres backed up on a schedule and a restore tested
- [ ] Cloudflare tunnel / DNS for `molbhav-api.jagtech.in` stable, HTTPS only
- [ ] Daily price ingestion runs unattended for 3 days in a row, no gaps
- [ ] Opportunity scan, subscription expiry and outbox jobs run (check logs)
- [ ] Production secrets only in environment, none in git; tokens rotated
- [ ] Rate limiting and error handling return friendly messages, no stack traces

## 15. Final build
- [ ] Version number higher than the last upload (`pubspec.yaml`)
- [ ] Release `.aab` built with real AdMob IDs, correct API URL, upload key
- [ ] Installed the **release** build on a real phone and re-ran sections 1–9 quickly
- [ ] `flutter analyze` clean and API tests pass
- [ ] Uploaded to the internal test track, then closed test (12 testers, 14 days)
- [ ] Keystore `molbhav-upload.jks` backed up in two places

## 16. Play Console
See [upload-checklist.md](upload-checklist.md): listing text, screenshots (done),
feature graphic (done), data-safety answers, content rating, app access instructions
for reviewers, target audience, ads declaration.
