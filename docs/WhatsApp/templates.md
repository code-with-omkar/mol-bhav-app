# MolBhav — messaging plan and templates

## Decision (20 Dec 2026): push for alerts, SMS for OTP, no WhatsApp at launch

| Message | Channel | Cost |
|---|---|---|
| Price alerts and buying opportunities | **Push only** (Firebase Cloud Messaging), **one combined push per user per day** | Free |
| OTP login and password-reset code | **SMS** through MSG91 | Per SMS; needs DLT registration |
| WhatsApp | Not used. Alerts ignore the WhatsApp switches. | MSG91 WhatsApp is ₹500/month per number plus Meta's per-message rates |

**Daily digest:** alerts and deals are saved to the in-app inbox as they happen, and one push per user (for example "MolBhav: 2 price alerts · 3 deals") goes out at 10:00 IST, after the 09:00 opportunity scan. A user with one item gets that item as it is. Change the time with `NotificationDigest__DailyRunTimeIst` (HH:mm) or switch it off with `NotificationDigest__Enabled=false` (items then stay unsent). Welcome and support-reply pushes are not part of it and go out at once.

Server settings for this plan (names only; values stay out of git):
`Authentication__LoginMethods__Otp=true`, `OtpDelivery__Provider=Msg91`, `OtpDelivery__Msg91__AuthKey`,
`OtpDelivery__Msg91__TemplateId`, `PasswordReset__Enabled=true`, `PasswordReset__Channel=Sms` (the default).
Password reset with the SMS channel reuses the OTP sender, template and sender ID.

### SMS template to register on DLT (MSG91 → SMS → Templates)

| Field | Value |
|---|---|
| Header (sender ID) | `MOLBHV` |
| Template type | Service-explicit or OTP (as MSG91's DLT form offers it) |
| Text | `{#var#} is your MolBhav verification code. It is valid for 10 minutes. Do not share it with anyone. - JagTech` |
| Variable | 1: the code |

Register the entity and sender ID first (needs business PAN/GST documents). The code is sent through MSG91's OTP flow
with the DLT template ID in `OtpDelivery__Msg91__TemplateId`.

---

The sections below are kept for a later release that adds WhatsApp.

# WhatsApp templates (not used at launch)

Submit in the MSG91 dashboard (WhatsApp → Templates) or Meta Business Manager. Names, language and
variable counts must match the API settings exactly, or Meta rejects the message.

Prerequisite: Meta business verification for JagTech, and the WhatsApp sender number linked to MSG91.

## 1. `molbhav_otp` — category **Authentication**

Used for: OTP login and password-reset codes (`PasswordReset:TemplateName`, `OtpDelivery`).

| Field | Value |
|---|---|
| Name | `molbhav_otp` |
| Category | Authentication |
| Language | English (`en`) |
| Body | Meta fixes the text: "*{{1}} is your verification code.*" |
| Add security recommendation | Yes ("For your security, do not share this code.") |
| Code expiry | 10 minutes (matches `OtpWindowSeconds: 600`) |
| Button | **Copy code** (one-tap autofill is optional; needs the app's package name and signing hash) |
| Variables | 1 (the code) |

Meta does not allow custom wording on Authentication templates. Do not put marketing text in it.

## 2. `molbhav_alert` — category **Utility**

Used for: price alerts the user set up themselves. API settings: `TemplateName=molbhav_alert`,
`TemplateLanguage=en`, `BodyParameterCount=2` (title, then body).

| Field | Value |
|---|---|
| Name | `molbhav_alert` |
| Category | **Utility** (choose it explicitly; do not leave it on "auto") |
| Language | English (`en`) |
| Header | none |

Body (text between the variables is required; Meta rejects variables at the very start or end):

```
MolBhav price alert for you.

{{1}}

{{2}}

You get this because you set a price alert in the MolBhav app. Open the app to see all prices or to change your alerts.
```

Footer: `MolBhav by JagTech`

Button (optional): URL, "Open MolBhav", `https://molbhav-api.jagtech.in/open/alerts`
(only if that deep link is live; otherwise leave the button out).

Sample values Meta asks for:
- `{{1}}` = `Tomato is now cheaper`
- `{{2}}` = `Solapur Mandi: Rs 8 per kg today, 11% lower than yesterday.`

### Why the earlier template was re-classed as Marketing

Meta moves a template to Marketing when the text sells or promotes (offers, "save", "cheapest", urgency).
Keep this one purely informational and tied to the user's own alert.

## 3. Open decisions

| Item | Decision needed |
|---|---|
| Market-opportunity messages ("55% cheaper than ...") | **Done in code.** Opportunities use their own template and never the alert template. They are sent on WhatsApp only when `OpportunityTemplateName` is set; push is unaffected. Submit that template as **Marketing**. |
| Hindi and Marathi | The API sends one `TemplateLanguage`. Submit `hi` and `mr` variants only after the code picks the variant by the user's language. |
| Opt-in | The app has per-user switches (WhatsApp, alerts on WhatsApp), off by default. Keep the consent wording on that screen. |

## 3b. Settings for the opportunity template

MSG91 route: `Push__WhatsApp__Msg91__OpportunityTemplateName`, `...__OpportunityTemplateLanguage` (default `en`),
`...__OpportunityBodyParameterCount` (default 2: title, then body).
Meta route: the same names without `Msg91__`. Leave the name empty to keep opportunities off WhatsApp.

## 4. After approval

1. Set `Push__WhatsApp__Provider=Msg91`, the auth key and the integrated number in the server environment (names only here; values stay out of git).
2. Set `PasswordReset__Enabled=true` and `Authentication__LoginMethods__Otp=true` once `molbhav_otp` is approved.
3. Turn on the WhatsApp alerts flag in the app and send a real alert to one test number.
