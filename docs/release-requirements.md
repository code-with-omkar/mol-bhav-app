# MolBhav: what is required to go live

Written 30 November 2026, from the code and settings in this repository. Nothing here has been tried on a real server yet.
A rehearsal on the development PC passed on 1 December 2026 (see hosting-prerequisites.md).
Companion documents: [hosting-prerequisites.md](hosting-prerequisites.md) (server steps),
[JagTech_API_HOSTING.md](JagTech_API_HOSTING.md) (hosting design),
[release-signing.md](../app/docs/release-signing.md) (app signing).

Never commit or share the values of keys, tokens or passwords. This document holds names only.

## 1. Summary

| # | Requirement | Needed for | Status | Waiting time |
|---|---|---|---|---|
| 1 | Linux server (VPS) | API and database | Not arranged | None |
| 2 | DNS and certificate for `molbhav-api.jagtech.in` | App reaching the API | No DNS record yet | Short |
| 3 | Firebase | Push notifications; **API start** | Set up; test push received on a phone (30 Nov) | None |
| 4 | WhatsApp sender | WhatsApp alerts (optional) | **Hidden for the first release.** Meta blocks delivery: template re-classed Marketing, business not verified | Business details, Meta review |
| 5 | Razorpay live keys | Paid plans, **to be launched later** | Test setup only; paid plans switched off | Razorpay account checks |
| 6 | MSG91 | OTP login, forgot password | Working in development | DLT approval for own SMS text |
| 7 | Google sign-in for release | Google login | Debug build works | Google review may apply |
| 8 | App signing key | Play Store upload | Not created | None |
| 9 | Google Play developer account | Publishing | To be confirmed | Account checks and testing rules |
| 10 | AdMob | Real ads | Google test ads only | AdMob review |
| 11 | Privacy policy, account deletion, support email | Play Store, Google | Built; **policy wording needs your review** | None |

**API start** means the API refuses to start in production without it.

## 2. Server and domain

| Item | Requirement |
|---|---|
| Server | Ubuntu LTS. At least 2 GB memory; 4 GB suggested because the database is about 1.8 GB and grows daily |
| Disk | Room for the database, its backups and Docker images; 40 GB or more suggested |
| Access | Non-root user with sudo, SSH keys only |
| Firewall | Only ports 22, 80 and 443 open |
| Software | Docker, Docker Compose, Nginx |
| DNS | Cloudflare `A` record `molbhav-api` pointing at the server, proxied |
| Certificate | Cloudflare **Full (strict)** with an origin certificate saved on the server |
| Backups | Nightly database dump copied off the server, with one tested restore |
| Monitoring | Uptime check on `/health/ready` |

Ready in the repository: `api/src/MolBhav.Api/Dockerfile`, `api/deploy/docker-compose.prod.yml`,
`api/deploy/nginx/molbhav-api.conf`, `api/deploy/.env.production.example`, `.github/workflows/api-ci.yml`.

## 3. Firebase (push notifications)

Use the existing Google Cloud project **MolBhav**, so sign-in and push stay together.

| Step | Who |
|---|---|
| Add Firebase to the MolBhav project and accept the terms. Google Analytics is not needed | Owner |
| Add an Android app with package `com.molbhav.mol_bhav` and download `google-services.json` | Owner |
| Project settings → Service accounts → Generate new private key (a secret file) | Owner |
| Put the key's content in `Push__Fcm__ServiceAccountJson` (server) or `Push:Fcm:ServiceAccountJson` (development) | Owner |
| Place `google-services.json` in `app/android/app/` and add the Google services Gradle plugin | Developer |

`google-services.json` and the service account key are ignored by git. Keep the key outside the project; copy
`google-services.json` into `app/android/app/` on any machine that builds the app.

Development command (change the file path; the key file must stay outside the project):

```powershell
@{ "Push:Fcm:ServiceAccountJson" = [IO.File]::ReadAllText("C:\path\to\service-account.json") } | ConvertTo-Json | dotnet user-secrets set --project api\src\MolBhav.Api
```

Push work still to be developed:

- Done: a message while the app is open, and Alerts opens on tap. Still open: a different screen per notification type.
- Done: the "Price update" switch is hidden in the app, because nothing sends that notification. The server setting stays.
- A notification list in the app (the API exists; no screen was found).
- Notification text in Hindi and Marathi.

## 4. Server settings

Set in `.env` on the server. `__` in a name means `:` in the development settings.

### Required for the API to start

| Setting | Value |
|---|---|
| `POSTGRES_PASSWORD` | New, long, random |
| `Jwt__SigningKey` | New random text, 32 bytes or more |
| `Jwt__Issuer`, `Jwt__Audience` | `https://molbhav-api.jagtech.in`, `molbhav-mobile` |
| `Push__Fcm__ServiceAccountJson` | Firebase key as one line |
| `Support__Email` | Shown in the app and on the public pages. Phone and WhatsApp number are optional |

### Optional: WhatsApp alerts

Leave these empty for the first release. Nothing is queued on WhatsApp and the switches are hidden in the app.
To switch it on later: fill them, then build the app with `--dart-define=WHATSAPP_ALERTS=true`.

| Setting | Value |
|---|---|
| Meta | `Push__WhatsApp__AccessToken`, `Push__WhatsApp__PhoneNumberId`, `Push__WhatsApp__TemplateName`, `__TemplateLanguage`, `__BodyParameterCount` (`molbhav_alert`, `en`, `2`) |
| MSG91 instead | `Push__WhatsApp__Provider=Msg91`, `Push__WhatsApp__Msg91__IntegratedNumber`, auth key |

### Required for features to work

| Setting | Value |
|---|---|
| `ReverseProxy__KnownProxies__0` | Address Nginx connects from (the Docker gateway with the supplied compose file) |
| `Billing__Razorpay__KeyId`, `__KeySecret`, `__WebhookSecret` | Leave empty until paid plans are launched |
| `Agmarknet__ApiKey` | Fresh data.gov.in key |
| `Authentication__LoginMethods__Otp` | `true` |
| `OtpDelivery__Provider` | `Msg91Widget` |
| `OtpDelivery__Msg91__AuthKey`, `__WidgetId`, `__WidgetTokenAuth` | From MSG91 (MolBhav widget) |
| `Authentication__Google__Enabled`, `Authentication__Google__ServerClientId` | `true`, web client id |

`PasswordReset__Enabled` stays `false`: forgot password works through the MSG91 SMS widget.
Cross-origin (`Cors__AllowedOrigins`) is needed only if a web admin calls the API.

### Public pages and paid plans

- Privacy policy: `https://molbhav-api.jagtech.in/privacy` (draft wording; review before publishing).
- Account deletion: `https://molbhav-api.jagtech.in/account-deletion`. In the app: More → Delete account.
  Requests by email must be handled by hand after confirming the number.
- Paid plans are off. To launch them: add the Razorpay keys, then turn on **Paid plans** in the admin app.
  Check Google Play's billing rules for digital subscriptions first.

## 5. Outside services

### MSG91
- Add the server's fixed IP to the auth key (IP security is on).
- Top up the wallet and review the widget's request limit; captcha is off.
- DLT registration: sender ID and approved OTP message, to replace the demo text.
- WhatsApp through MSG91 (optional): spare number, display name **MolBhav**, approved template `molbhav_alert`.

### WhatsApp through Meta
- The test number reaches only listed recipients; real users need a business number.
- Webhook `https://molbhav-api.jagtech.in/api/v1/webhooks/whatsapp` with `Push__WhatsApp__WebhookVerifyToken`
  and `Push__WhatsApp__AppSecret`. Delivery failures are visible only through it.

### Razorpay (when paid plans are launched)
- Account activated for live payments, live keys.
- Webhook `https://molbhav-api.jagtech.in/api/v1/billing/webhook` with its secret.

### Google sign-in
- Add Android clients for the release signing key and the Play app signing key.
- Complete the Branding page and publish the app; while it is in Testing only listed test users can sign in.

### AdMob
- App id (`-Padmob_app_id=...`).
- Ad unit ids: `ADMOB_BANNER_ANDROID`, `ADMOB_NATIVE_ANDROID`. Video ads are switched off, so rewarded and
  full-screen ids are not needed yet.

## 6. App release

1. Create the signing key and `app/android/key.properties` ([release-signing.md](../app/docs/release-signing.md)).
   Back up the key: losing it can stop future updates.
2. Raise the version in `app/pubspec.yaml` (now `0.1.0+1`).
3. Build:

```powershell
flutter build appbundle --release --dart-define=API_BASE_URL=https://molbhav-api.jagtech.in/api/v1 --dart-define=ADMOB_BANNER_ANDROID=<banner id> --dart-define=ADMOB_NATIVE_ANDROID=<native id> -Padmob_app_id=<app id>
```

4. App links (optional): `--dart-define=DEEP_LINK_BASE=https://app.jagtech.in -Pdeep_link_host=app.jagtech.in`,
   with `assetlinks.json` hosted there.
5. Play Console: store listing, screenshots, privacy policy and account deletion addresses, data safety form, content rating.
   Check there whether a closed test is required before public release.

## 7. Database

| Choice | Result |
|---|---|
| Copy the current database to the server (**recommended**) | Keeps markets, product names and one year of prices |
| Start empty | **Not possible yet:** the migrations fail on an empty database |

If copying: dump, restore on a spare database first, remove development users and test data, then apply any newer
migrations. Large data migrations can exceed the command time limit and need a separate run.

## 8. Order of work

1. **Start now, because others decide the timing:** DLT registration, Play and AdMob accounts. WhatsApp waits for business details.
2. The remaining push work.
3. Done (1 December): production rehearsed on the development PC. Repair the migrations for an empty database later.
4. Server, DNS and certificate.
5. Fill the settings, restore the database, start the API, create the admin account.
6. Register webhooks, add the server IP to MSG91.
7. Signing key, Google release clients, release build.
8. Test on a phone against the live address, then publish.

## 9. Decisions open

- [ ] Server provider and size.
- [ ] Flutter admin only, or keep the Angular admin.
- [x] Copy the database (starting empty fails for now).
- [x] WhatsApp: hidden for the first release; Meta or MSG91 to be chosen when business details exist.
- [x] "Price update" notifications: hidden for now.
