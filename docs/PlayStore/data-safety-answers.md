# MolBhav – Google Play Data safety answers (draft, 13 Dec 2026)

Fill these into Play Console → App content → Data safety. Based on the code in `app/` (pubspec, AndroidManifest) and the API domain model. Re-check before every release that adds an SDK or permission.

## Section 1 – Data collection and security
| Question | Answer |
|---|---|
| Does your app collect or share any of the required user data types? | **Yes** |
| Is all of the user data collected by your app encrypted in transit? | **Yes** (HTTPS only) |
| Do you provide a way for users to request that their data is deleted? | **Yes** |
| Account-deletion URL (required) | The privacy policy URL with `#en` anchor, section 5 – or a dedicated page. **Needed:** a public web page for deletion requests (policy section 5 gives the e-mail route). |
| In-app deletion | More → Delete account |

## Section 2 – Data types
"Collected" = sent off the device to us or a processor. "Shared" = sent to a third party for its own use (processors acting for us do not count as sharing).

| Category | Data type | Collected | Shared | Required / optional | Purposes |
|---|---|---|---|---|---|
| Personal info | Name | Yes | No | Optional | App functionality, Account management |
| Personal info | Email address | Yes (Google sign-in only) | No | Optional | Account management |
| Personal info | User IDs (account id) | Yes | No | Required | App functionality, Account management |
| Personal info | Phone number | Yes | No | Required | Account management, App functionality (OTP) |
| Personal info | Other info (business type, state/district, language) | Yes | No | Optional | Personalization, App functionality |
| Financial info | Purchase history / payment status | Yes | No | Optional | App functionality (subscription) |
| Financial info | Card / bank details | **No** (handled by Google Play and Razorpay) | – | – | – |
| App activity | App interactions (watchlist, alerts, ad unlocks) | Yes | No | Required | App functionality, Analytics |
| App activity | Other user-generated content (support messages) | Yes | No | Optional | App functionality, Customer support |
| Messages | Other in-app messages (support tickets) | Yes | No | Optional | Customer support |
| Device or other IDs | Device or other IDs (FCM push token, advertising ID) | Yes | **Yes** – advertising ID goes to Google AdMob | Required (push) / Optional (ads) | App functionality (push), Advertising |
| App info and performance | Diagnostics / crash logs (server-side error logs) | Yes | No | Required | App functionality, Security |
| Location | Approximate / precise location | **No** (permission removed while weather is off) | – | – | – |
| Photos, files, contacts, audio, health, calendar | **No** | – | – | – | – |

Notes
- AdMob receives advertising ID and ad interaction data → mark **Device or other IDs: shared, Advertising or marketing**. Ads are shown, so also answer "Yes" to **Contains ads** in App content.
- Razorpay/Play Billing receive payment details directly from the user; MolBhav does not receive card/UPI numbers → not "collected" by us.
- Firebase Cloud Messaging and MSG91 / WhatsApp Business act as processors for delivering messages → declared as part of collection, not "shared".
- All data is processed on our servers in India (current: user's PC via Cloudflare Tunnel; moving to a hosted VM).

## Section 3 – Other App content answers
| Item | Answer |
|---|---|
| Privacy policy URL | `https://jagtech.in/molbhav/privacy` (upload `privacy-policy.html` there – or any final URL; it must be public and not behind login) |
| Ads | Yes, contains ads (AdMob banner and rewarded) |
| App access | Login needed → give reviewers a test phone number with a fixed OTP, or a test account with password sign-in |
| Target audience | 18 and over; not designed for children |
| News app / COVID / government / health | No |
| Financial features | No loans, trading or banking; price information and a paid subscription only → "My app does not provide any financial features" |
| Content rating | Everyone: no violence, no user-to-user chat, in-app purchases yes |
| Permissions declared | INTERNET, POST_NOTIFICATIONS only (location removed) |
| Government app | No |

## To do before submitting
1. Host `privacy-policy.html` at a public URL and paste it in the Console.
2. Create a web page/form for deletion requests (Play requires a URL even when the app has in-app deletion).
3. Create the `support@jagtech.in` mailbox (policy and store listing both name it).
4. Confirm that the Play subscription and in-app purchase declaration match the Data safety form.
5. If weather (location) is switched on in a future release, add ACCESS_COARSE_LOCATION, change "Location: approximate → collected" and update the policy first.
