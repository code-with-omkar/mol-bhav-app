// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get appTitle => 'MolBhav';

  @override
  String get homeBannerTagline => 'Know the right price.';

  @override
  String get retry => 'Retry';

  @override
  String get back => 'Back';

  @override
  String get loading => 'Loading';

  @override
  String get errorNetwork =>
      'No internet connection. Check your network and try again.';

  @override
  String get errorServer =>
      'Something went wrong on our side. Please try again.';

  @override
  String get errorSession => 'Your session has expired. Please log in again.';

  @override
  String get errorUnexpected => 'Something went wrong. Please try again.';

  @override
  String get errorNotFound =>
      'We could not find that. It may have been removed.';

  @override
  String get errorTooManyRequests =>
      'Too many requests. Please wait a moment and try again.';

  @override
  String get errorUnavailable =>
      'The service is unavailable right now. Please try again shortly.';

  @override
  String get pageNotFoundTitle => 'Page not found';

  @override
  String get pageNotFoundBody =>
      'This page does not exist or has been removed.';

  @override
  String get goHome => 'Go to Home';

  @override
  String get taglineTranslation =>
      'Know the value. Compare the price. Buy better.';

  @override
  String get loginTitle => 'Log in with your mobile';

  @override
  String get loginSubtitle =>
      'We\'ll send a 6-digit OTP to verify your number.';

  @override
  String get mobileNumberLabel => 'Mobile number';

  @override
  String get mobileNumberHint => '98765 43210';

  @override
  String get mobileNumberInvalid => 'Enter a valid 10-digit mobile number.';

  @override
  String get sendOtp => 'Send OTP';

  @override
  String get appLanguage => 'App language';

  @override
  String get loginPrivacyNote => 'Your number is only used to sign you in.';

  @override
  String get otpTitle => 'Enter the OTP';

  @override
  String otpSentTo(String phone) {
    return 'Sent to $phone';
  }

  @override
  String get otpChangeNumber => 'Change';

  @override
  String otpResendIn(String time) {
    return 'Resend OTP in $time';
  }

  @override
  String get otpResend => 'Resend OTP';

  @override
  String get otpResent => 'A new OTP has been sent.';

  @override
  String get otpVerify => 'Verify & Continue';

  @override
  String get otpInvalid => 'The OTP is incorrect or has expired.';

  @override
  String get otpFieldLabel => 'One-time password';

  @override
  String get profileTitle => 'Your business';

  @override
  String get profileStep =>
      'Step 1 of 2 · Helps us show prices from the markets you buy in.';

  @override
  String get businessTypeLabel => 'Business type';

  @override
  String get stateLabel => 'State';

  @override
  String get districtLabel => 'District';

  @override
  String get selectPlaceholder => 'Select';

  @override
  String get selectStateFirst => 'Select a state first';

  @override
  String get preferredLanguageLabel => 'Preferred language';

  @override
  String get preferredLanguageHelper =>
      'Alerts, WhatsApp messages and reports use this language.';

  @override
  String get districtsLoadError => 'Couldn\'t load districts.';

  @override
  String get continueAction => 'Continue';

  @override
  String get selectCategoryTitle => 'Select Category';

  @override
  String get selectCategorySubtitle =>
      'Choose your procurement categories to get started. You can add more later.';

  @override
  String continueSelected(int count) {
    return 'Continue ($count selected)';
  }

  @override
  String get categoryComingSoon => 'Coming soon';

  @override
  String get categoriesEmpty => 'No categories are available right now.';

  @override
  String get navHome => 'Home';

  @override
  String get navMarkets => 'Markets';

  @override
  String get navWatchlist => 'Watchlist';

  @override
  String get navOpportunities => 'Opportunities';

  @override
  String get navAlerts => 'Alerts';

  @override
  String get navMore => 'More';

  @override
  String get priceUp => 'Price up';

  @override
  String get priceDown => 'Price down';

  @override
  String get priceFlat => 'No change';

  @override
  String timeToday(String time) {
    return 'Today, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'Yesterday, $time';
  }

  @override
  String timeOnDate(String date, String time) {
    return '$date, $time';
  }

  @override
  String updatedAt(String when) {
    return 'Updated $when';
  }

  @override
  String get priceDataDelayed =>
      'Market prices may be delayed — our data source is having trouble.';

  @override
  String get priceDataDismiss => 'Dismiss';

  @override
  String get greetingMorning => 'Good Morning,';

  @override
  String get greetingAfternoon => 'Good Afternoon,';

  @override
  String get greetingEvening => 'Good Evening,';

  @override
  String get homeSubtitle =>
      'Find the best buying opportunity for your business today.';

  @override
  String get homeBuyingToday => 'What are you buying today?';

  @override
  String get homeTopOpportunities => 'Today\'s Top Opportunities';

  @override
  String get viewAll => 'View All';

  @override
  String get homeMyWatchlist => 'My Watchlist';

  @override
  String get compareMarkets => 'Compare Markets';

  @override
  String get alertsLabel => 'Alerts';

  @override
  String bestPriceIn(String market) {
    return 'Best price in $market';
  }

  @override
  String get homeNoOpportunity => 'No new opportunities right now.';

  @override
  String get watchlistPriceNote =>
      'Middle price of the markets in your state (all markets where your state has none).';

  @override
  String get watchlistEmpty => 'Your watchlist is empty.';

  @override
  String get marketComparisonTitle => 'Market Comparison';

  @override
  String get share => 'Share';

  @override
  String get commodityLabel => 'Commodity';

  @override
  String get marketsLabel => 'Markets';

  @override
  String get columnMarket => 'Market';

  @override
  String columnPricePer(String unit) {
    return 'Price (₹/$unit)';
  }

  @override
  String get columnChange => 'Change';

  @override
  String arrivals(String quantity) {
    return 'Arrivals $quantity';
  }

  @override
  String bestMarket(String market) {
    return 'Best Market · $market';
  }

  @override
  String lowerThanYourMarket(String amount, String market) {
    return '$amount lower than $market (your market)';
  }

  @override
  String get comparisonAllStates => 'All states: 100 cheapest';

  @override
  String get comparisonEmpty => 'No prices for these markets yet.';

  @override
  String get browseByMandi => 'Browse by mandi';

  @override
  String get browseByCommodity => 'Browse by commodity';

  @override
  String get mandiLabel => 'Mandi';

  @override
  String get mandiPricesHint =>
      'Pick a state, district and mandi to see its latest prices.';

  @override
  String get mandiPricesEmpty => 'No recent prices at this mandi.';

  @override
  String get mandisEmpty => 'No mandis in this district yet.';

  @override
  String priceDate(String date) {
    return 'Price date: $date';
  }

  @override
  String get priceTrendsTitle => 'Price Trends';

  @override
  String get createAlertAction => 'Create alert';

  @override
  String trendTitle(String commodity, String market, String unit) {
    return '$commodity — $market (₹/$unit)';
  }

  @override
  String get statMin => 'Min';

  @override
  String get statModal => 'Modal';

  @override
  String get statMax => 'Max';

  @override
  String get relatedMarkets => 'Related Markets';

  @override
  String get trendCompareToday => 'Compare with other markets today';

  @override
  String get trendSummaryTitle => 'Today\'s price';

  @override
  String get trendVsYesterday => 'Since yesterday';

  @override
  String get trendVsWeek => 'Since last week';

  @override
  String get trendVsMonth => 'Since last month';

  @override
  String get trendLowest => 'Lowest';

  @override
  String get trendAverage => 'Average';

  @override
  String get trendHighest => 'Highest';

  @override
  String get trendBuyTitle => 'Best time to buy';

  @override
  String trendBuyLow(String percent) {
    return 'Good time to buy: $percent% below the recent average.';
  }

  @override
  String trendBuyHigh(String percent) {
    return 'Pricey right now: $percent% above the recent average. Buy only what you need.';
  }

  @override
  String get trendBuyFair => 'A fair price, close to the recent average.';

  @override
  String get trendBuyUnknown =>
      'Not enough price history yet to say if it is a good time.';

  @override
  String trendBuyWeekday(String day) {
    return '$day is usually the cheapest day.';
  }

  @override
  String get trendTableTitle => 'Daily prices';

  @override
  String get columnDate => 'Date';

  @override
  String get trendRelatedProducts => 'Related products';

  @override
  String get trendAlertTitle => 'Get told when the price drops';

  @override
  String trendAlertBody(String product, String market) {
    return 'Set an alert for $product at $market and we will notify you.';
  }

  @override
  String get trendEstimateTitle => 'Quick cost estimate';

  @override
  String trendEstimateResult(String total, String rate) {
    return 'About $total at $rate';
  }

  @override
  String get trendEstimateOpen => 'Open Cost Estimator';

  @override
  String trendStaleNote(String date, String price) {
    return 'This market has not reported lately. Last price: $price on $date.';
  }

  @override
  String get trendsEmpty =>
      'No price history for this range. Try another market, product or range.';

  @override
  String get trendProductLabel => 'Product';

  @override
  String get trendMarketLabel => 'Market';

  @override
  String get trendUnlockTitle => 'Unlock 90-day and 1-year trends';

  @override
  String get trendUnlockBody =>
      'Watch a short ad to see 90-day and 1-year price history for the next 24 hours.';

  @override
  String get trendUnlockWatch => 'Watch ad';

  @override
  String get trendUnlockFailed =>
      'The ad was not completed, so the longer ranges stay locked.';

  @override
  String get buyingOpportunityTitle => 'Buying Opportunity';

  @override
  String get editRequirement => 'Edit requirement';

  @override
  String requirementLine(String quantity, String place) {
    return 'Required quantity · $quantity · Deliver to $place';
  }

  @override
  String get bestPriceBadge => 'Best Price';

  @override
  String get potentialDifference => 'Potential Difference';

  @override
  String differenceCaption(String quantity, String market) {
    return 'on $quantity vs. buying in $market';
  }

  @override
  String get howCalculated => 'How we calculated this';

  @override
  String calculationLine(
    String reference,
    String best,
    String quantity,
    String total,
  ) {
    return '($reference − $best) × $quantity = $total. Prices from other districts include transport and handling.';
  }

  @override
  String viewMarketPrices(String market) {
    return 'View prices at $market';
  }

  @override
  String get watchlistTitle => 'My Watchlist';

  @override
  String get search => 'Search';

  @override
  String get addItem => 'Add item';

  @override
  String get sortLabel => 'Sort';

  @override
  String get sortPriceLow => 'Price: low to high';

  @override
  String get sortPriceHigh => 'Price: high to low';

  @override
  String get sortName => 'Name: A to Z';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortOldest => 'Oldest first';

  @override
  String get sortAdded => 'Recently added';

  @override
  String get sortRise => 'Biggest rise';

  @override
  String get sortFall => 'Biggest fall';

  @override
  String get filterLatestDay => 'Latest day only';

  @override
  String get filterBelowMiddle => 'Below middle price';

  @override
  String get filterPerKg => 'Per kg';

  @override
  String get filterPerQuintal => 'Per quintal';

  @override
  String get searchItemsHint => 'Search';

  @override
  String get sortNameReverse => 'Name: Z to A';

  @override
  String get filterAll => 'All';

  @override
  String alertBelow(String price) {
    return 'alert below $price';
  }

  @override
  String alertAbove(String price) {
    return 'alert above $price';
  }

  @override
  String get alertsTitle => 'Alerts';

  @override
  String get alertSettings => 'Alert settings';

  @override
  String get filterPriceSignals => 'Price Signals';

  @override
  String get filterOpportunities => 'Opportunities';

  @override
  String get kindSignal => 'Price Signal';

  @override
  String get kindOpportunity => 'Opportunity';

  @override
  String get kindSpike => 'Price Spike';

  @override
  String get sentOnWhatsApp => 'Sent on WhatsApp';

  @override
  String get sentAsPush => 'Push notification';

  @override
  String get viewOpportunity => 'View Opportunity';

  @override
  String get viewDetails => 'View Details';

  @override
  String get alertsEmpty => 'No alerts yet.';

  @override
  String get createAlertTitle => 'Create Alert';

  @override
  String get productLabel => 'Product';

  @override
  String get marketLabel => 'Market';

  @override
  String get reportDownloadedNotice => 'Report downloaded';

  @override
  String get estimateMarketLabel => 'Price at market';

  @override
  String get estimateCheapestMarket => 'Cheapest market';

  @override
  String get notifyWhen => 'Notify me when price';

  @override
  String get conditionBelow => 'Drops below';

  @override
  String get conditionAbove => 'Rises above';

  @override
  String get conditionPercent => 'Changes by %';

  @override
  String get priceLabel => 'Price';

  @override
  String get changeLabel => 'Change';

  @override
  String currentPriceIn(String market, String price) {
    return 'Current price in $market: $price';
  }

  @override
  String get sendVia => 'Send alert via';

  @override
  String get pushNotification => 'Push notification';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String whatsappTarget(String phone, String language) {
    return '$phone · in $language';
  }

  @override
  String get saveAlert => 'Save Alert';

  @override
  String get alertSaved => 'Alert saved.';

  @override
  String get costEstimatorTitle => 'Cost Estimator';

  @override
  String get materialLabel => 'Material';

  @override
  String get quantityLabel => 'Quantity';

  @override
  String get unitLabel => 'Unit';

  @override
  String get deliverToLabel => 'Deliver to';

  @override
  String get estimatedCost => 'Estimated cost';

  @override
  String estimateCaption(
    String quantity,
    String unit,
    String price,
    String source,
  ) {
    return '$quantity $unit × $price (lowest benchmark, $source)';
  }

  @override
  String estimateSavings(String amount, String average) {
    return 'Saves $amount vs. district average $average. Freight, handling and GST not included.';
  }

  @override
  String get columnSource => 'Source';

  @override
  String columnRupeePer(String unit) {
    return '₹/$unit';
  }

  @override
  String get saveEstimate => 'Save Estimate';

  @override
  String get estimateSaved => 'Estimate saved.';

  @override
  String get estimatePrompt => 'Enter a quantity to see the estimated cost.';

  @override
  String get reportsTitle => 'Reports';

  @override
  String thisWeek(String range) {
    return 'This week · $range';
  }

  @override
  String potentialSavingsFound(String amount) {
    return '$amount potential savings found';
  }

  @override
  String weekStats(String items, String alerts, String opportunities) {
    return '$items watchlist items · $alerts alerts · $opportunities opportunities';
  }

  @override
  String downloadPdf(String language) {
    return 'Download PDF ($language)';
  }

  @override
  String get weeklySummaries => 'Weekly summaries';

  @override
  String summaryTitle(String range) {
    return '$range summary';
  }

  @override
  String summaryMeta(String language, String pages) {
    return 'PDF · $language · $pages pages';
  }

  @override
  String get exportsTitle => 'Exports';

  @override
  String get proBadge => 'Pro';

  @override
  String get download => 'Download';

  @override
  String get reportsEmpty => 'No reports yet.';

  @override
  String get moreTitle => 'More';

  @override
  String get molbhavPro => 'MolBhav Pro';

  @override
  String get proSubtitle => 'Advanced alerts, exports, 1-year history';

  @override
  String pricePerMonth(String price) {
    return '$price/mo';
  }

  @override
  String get myCategories => 'My categories';

  @override
  String get languageLabel => 'Language';

  @override
  String get pushNotifications => 'Push notifications';

  @override
  String get whatsappAlerts => 'WhatsApp alerts';

  @override
  String get helpSupport => 'Help & support';

  @override
  String get logOut => 'Log out';

  @override
  String placeLine(String district, String state) {
    return '$district, $state';
  }

  @override
  String get choosePlanTitle => 'Choose your plan';

  @override
  String get currentPlan => 'Current plan';

  @override
  String get perMonth => '/ month';

  @override
  String get perYear => '/ year';

  @override
  String upgradeTo(String plan) {
    return 'Upgrade to $plan';
  }

  @override
  String get cancelAnytime => 'Cancel anytime. Prices include GST.';

  @override
  String freightLabel(String unit) {
    return 'Freight (₹ per $unit)';
  }

  @override
  String get handlingLabel => 'Loading & handling (₹, total)';

  @override
  String get landedOptionalHelper =>
      'Optional. Worked out on this phone and not saved with the estimate.';

  @override
  String get landedCostTitle => 'Landed cost (delivered)';

  @override
  String landedBreakdown(String goods, String freight, String handling) {
    return 'Goods $goods + freight $freight + handling $handling';
  }

  @override
  String get suppliersTitle => 'Suppliers';

  @override
  String get suppliersSubtitle =>
      'Regional suppliers and hubs, with a call button';

  @override
  String get suppliersSearchHint => 'Search suppliers by name';

  @override
  String get suppliersEmpty => 'No suppliers found.';

  @override
  String get supplierCall => 'Call';

  @override
  String get supplierCallFailed => 'Could not open the phone app.';

  @override
  String get permissionsTitle => 'Allow permissions';

  @override
  String get permissionsIntro =>
      'MolBhav works best with these two permissions. Your phone will ask for each.';

  @override
  String get permissionsIntroNotifications =>
      'MolBhav works best with notifications on. Your phone will ask you.';

  @override
  String get permissionsNotificationsTitle => 'Notifications';

  @override
  String get permissionsNotificationsBody =>
      'Price alerts and buying opportunities, when they happen.';

  @override
  String get permissionsLocationTitle => 'Location';

  @override
  String get permissionsLocationBody =>
      'Shows the weather for your area. Only an approximate position is used.';

  @override
  String get permissionsAllow => 'Allow';

  @override
  String get permissionsNotNow => 'Not now';

  @override
  String get permissionsChangeLater =>
      'You can change this any time in your phone\'s settings.';

  @override
  String get adminMarketsAddAll => 'Add every market from the feed';

  @override
  String get adminMarketsAddAllHint =>
      'Or add all states and markets in one go. States the catalog does not have are created.';

  @override
  String get adminMarketsAddAllTitle => 'Add every market?';

  @override
  String get adminMarketsAddAllBody =>
      'Every state and market from the last full pull is added to the catalog, which can be over a thousand markets. What is already there is left alone. This takes a little while.';

  @override
  String get adminMarketsAddAllConfirm => 'Add all';

  @override
  String adminMarketsAllDone(int markets, int states) {
    return '$markets markets and $states states added';
  }

  @override
  String adminMarketsAllDetail(int already, int other) {
    return '$already were already there, $other could not be added (no district or an invalid name).';
  }

  @override
  String get forgotPasswordAction => 'Forgot password?';

  @override
  String get forgotPasswordTitle => 'Forgot password';

  @override
  String get forgotPasswordIntro =>
      'Enter your mobile number. We will send a code to it.';

  @override
  String forgotPasswordSent(String number) {
    return 'Enter the code sent to $number and choose a new password.';
  }

  @override
  String get forgotPasswordSendCode => 'Send code';

  @override
  String get forgotPasswordCode => 'Code';

  @override
  String get forgotPasswordCodeRequired => 'Enter the code.';

  @override
  String get forgotPasswordReset => 'Set new password';

  @override
  String get forgotPasswordResend => 'Send the code again';

  @override
  String get forgotPasswordChangeNumber => 'Use a different number';

  @override
  String get copyAction => 'Copy';

  @override
  String get doneAction => 'Done';

  @override
  String get adminUserResetPasswordAction => 'Reset password';

  @override
  String get adminUserResetPasswordTitle => 'Reset this user\'s password?';

  @override
  String get adminUserResetPasswordBody =>
      'A new random password is created and the old one stops working. You will see it once. Pass it on to the user and ask them to change it.';

  @override
  String get adminUserResetPasswordConfirm => 'Reset';

  @override
  String get adminUserResetPasswordDone => 'New password';

  @override
  String get adminUserResetPasswordShownOnce =>
      'Shown only once. Share it with the user in person or by phone.';

  @override
  String get deleteAccountTitle => 'Delete account';

  @override
  String get deleteAccountSubtitle =>
      'Permanently remove your account and data';

  @override
  String get deleteAccountWarning =>
      'This permanently deletes your account, profile, watchlist, alerts, reports and support messages. It cannot be undone.';

  @override
  String get deleteAccountConfirmTitle => 'Delete your account?';

  @override
  String get deleteAccountConfirmBody =>
      'Your data will be removed for good. This cannot be undone.';

  @override
  String get deleteAccountAction => 'Delete my account';

  @override
  String get deleteAccountDone => 'Your account has been deleted.';

  @override
  String get adminFeatureSubscriptions => 'Paid plans';

  @override
  String get adminFeatureSubscriptionsHint =>
      'Subscription and plan screens, and checkout';

  @override
  String get notificationView => 'View';

  @override
  String get changePasswordTitle => 'Change password';

  @override
  String get changePasswordSubtitle => 'Choose a new password for signing in';

  @override
  String get currentPasswordLabel => 'Current password';

  @override
  String get currentPasswordRequired => 'Enter your current password.';

  @override
  String get newPasswordLabel => 'New password';

  @override
  String get passwordsDontMatch => 'The passwords do not match.';

  @override
  String get passwordSameAsCurrent =>
      'Choose a password different from the current one.';

  @override
  String get changePasswordAction => 'Change password';

  @override
  String get passwordChanged => 'Password changed. Please sign in again.';

  @override
  String landedPerUnit(String amount, String unit) {
    return '$amount per $unit delivered';
  }

  @override
  String get yourNameLabel => 'Your name';

  @override
  String get yourNameHint => 'e.g. Ramesh Patil';

  @override
  String get nameErrorLength => 'Enter 2–60 characters.';

  @override
  String get nameErrorCharacters => 'Use letters, spaces and . \' - only.';

  @override
  String get addYourName => 'Add your name';

  @override
  String get addToWatchlist => 'Add to watchlist';

  @override
  String get addToWatchlistTitle => 'Add to watchlist';

  @override
  String get removeFromWatchlist => 'Remove from watchlist';

  @override
  String get addedToWatchlist => 'Added to watchlist.';

  @override
  String get alreadyInWatchlist => 'Already in watchlist.';

  @override
  String removedFromWatchlist(String name) {
    return '$name removed from watchlist.';
  }

  @override
  String get undo => 'Undo';

  @override
  String get searchWatchlistHint => 'Search your watchlist';

  @override
  String get searchProductsHint => 'Search products';

  @override
  String get noMatches => 'Nothing matches your search.';

  @override
  String get categoryLabel => 'Category';

  @override
  String get allVarieties => 'All varieties';

  @override
  String get quickCostEstimate => 'Cost Estimate';

  @override
  String get estimateSavedLabel => 'Saved';

  @override
  String get unitLockedHelper => 'Prices are quoted in this unit.';

  @override
  String get anyDistrict => 'Any district';

  @override
  String get estimateNoPrices =>
      'No recent prices for this material here. Try another district or material.';

  @override
  String estimateSavingsVsAverage(String amount, String average) {
    return 'Saves $amount vs. the average of compared locations ($average). Includes applicable charges.';
  }

  @override
  String get savedEstimates => 'Saved estimates';

  @override
  String get savedEstimatesEmpty => 'No saved estimates yet.';

  @override
  String get deleteEstimate => 'Delete estimate';

  @override
  String get generateReport => 'Generate a report';

  @override
  String get reportTypeLabel => 'Report type';

  @override
  String get reportWeeklySummaryPdf => 'Weekly summary (PDF)';

  @override
  String get reportPriceHistoryCsv => 'Price history (CSV)';

  @override
  String get reportWeeklySummary => 'Weekly summary';

  @override
  String get reportPriceHistory => 'Price history';

  @override
  String get reportPeriodLabel => 'Period';

  @override
  String lastDays(int days) {
    return 'Last $days days';
  }

  @override
  String get customRange => 'Custom';

  @override
  String get reportLanguageLabel => 'Report language';

  @override
  String get generate => 'Generate';

  @override
  String get reportGenerating => 'Generating…';

  @override
  String get reportFailed => 'Failed';

  @override
  String get reportReady => 'Your report is ready. Tap it to download.';

  @override
  String get reportNeedsPro => 'Price history exports need MolBhav Pro.';

  @override
  String get yourReports => 'Your reports';

  @override
  String get optionalAllMandis => 'All mandis (optional)';

  @override
  String get allMandis => 'All mandis';

  @override
  String get csvProNote => 'Daily prices for one product, ready for Excel.';

  @override
  String fileSavedNoViewer(String name) {
    return 'Saved $name, but no app here can open it.';
  }

  @override
  String alertRose(String product, String percent) {
    return '$product rose $percent%';
  }

  @override
  String alertDropped(String product, String percent) {
    return '$product dropped $percent%';
  }

  @override
  String alertRoseIn(String product, String percent, String market) {
    return '$product rose $percent% in $market';
  }

  @override
  String alertDroppedIn(String product, String percent, String market) {
    return '$product dropped $percent% in $market';
  }

  @override
  String alertPreviousPrice(String price) {
    return 'Previous: $price';
  }

  @override
  String alertCurrentPrice(String price) {
    return 'Current: $price';
  }

  @override
  String get showAllStates => 'Show mandis from all states';

  @override
  String reportRequestedAt(String dateTime) {
    return 'Requested $dateTime';
  }

  @override
  String reportGeneratedAt(String dateTime) {
    return 'Generated $dateTime';
  }

  @override
  String get reportNotDownloadedYet => 'Not downloaded yet';

  @override
  String reportDownloadedAt(String dateTime) {
    return 'Downloaded $dateTime';
  }

  @override
  String get reportReadyLabel => 'Ready';

  @override
  String get contactUs => 'Contact us';

  @override
  String get contactWhatsApp => 'WhatsApp us';

  @override
  String get contactCall => 'Call us';

  @override
  String get contactEmail => 'Email us';

  @override
  String get cannotOpenLink => 'No app on this device can open that.';

  @override
  String get supportWhatsAppPrefill => 'Hello MolBhav, I need help with';

  @override
  String get supportEmailSubject => 'MolBhav support request';

  @override
  String get supportEmailIntro => 'Please describe what you need help with:';

  @override
  String get appVersionLabel => 'App version';

  @override
  String get accountLabel => 'Account';

  @override
  String get faqTitle => 'Common questions';

  @override
  String get faqEmpty => 'No questions are available right now.';

  @override
  String get raiseTicket => 'Raise a ticket';

  @override
  String get myTickets => 'My tickets';

  @override
  String get ticketsEmpty => 'You have not raised a ticket yet.';

  @override
  String get ticketTitle => 'Ticket';

  @override
  String get ticketRaised => 'Ticket raised. We will reply here.';

  @override
  String get submitTicket => 'Submit ticket';

  @override
  String get ticketCategoryLabel => 'What is it about?';

  @override
  String get ticketCategoryAccount => 'Account';

  @override
  String get ticketCategoryPayment => 'Payment';

  @override
  String get ticketCategoryData => 'Prices & data';

  @override
  String get ticketCategoryOther => 'Something else';

  @override
  String get ticketCategorySuggestion => 'Suggestion';

  @override
  String get suggestionBox => 'Suggestion Box';

  @override
  String get suggestionBoxSubtitle => 'Tell us what would make MolBhav better';

  @override
  String get suggestionIntro =>
      'Share an idea or a missing feature. We read every one, and any reply appears in your tickets.';

  @override
  String get suggestionSubjectHint => 'Add onion prices for my market';

  @override
  String get suggestionMessageHint =>
      'Describe your idea and how it would help you.';

  @override
  String get sendSuggestion => 'Send suggestion';

  @override
  String get suggestionSent => 'Thank you! Your suggestion was sent.';

  @override
  String get mySuggestions => 'My suggestions';

  @override
  String get ticketSubjectLabel => 'Subject';

  @override
  String get ticketSubjectHint => 'Onion price for APMC Pune looks wrong';

  @override
  String ticketSubjectHelper(int count) {
    return 'At least $count characters.';
  }

  @override
  String get ticketMessageLabel => 'Message';

  @override
  String get ticketMessageHint =>
      'Tell us what happened, and what you expected instead.';

  @override
  String get ticketStatusOpen => 'Open';

  @override
  String get ticketStatusInProgress => 'In progress';

  @override
  String get ticketStatusResolved => 'Resolved';

  @override
  String get ticketStatusClosed => 'Closed';

  @override
  String ticketUpdatedAt(String dateTime) {
    return 'Updated $dateTime';
  }

  @override
  String get ticketAuthorYou => 'You';

  @override
  String get ticketAuthorSupport => 'Support';

  @override
  String get ticketReplyHint => 'Write a reply';

  @override
  String get sendReply => 'Send reply';

  @override
  String get ticketClosedNotice =>
      'This ticket is closed. Raise a new one if you still need help.';

  @override
  String get sharePrice => 'Share price';

  @override
  String get shareModalLabel => 'Modal price';

  @override
  String shareModalLine(String price) {
    return 'Modal: $price';
  }

  @override
  String sharePriceHeadline(String product, String market) {
    return '$product at $market';
  }

  @override
  String shareRange(String min, String max) {
    return 'Range: $min – $max';
  }

  @override
  String sourceLine(String source) {
    return 'Source: $source';
  }

  @override
  String get shareImageSaved => 'Price card saved to your downloads.';

  @override
  String get fromLink => 'Shared';

  @override
  String get inviteFriend => 'Invite a friend';

  @override
  String get inviteFriendSubtitle => 'Share MolBhav with other buyers';

  @override
  String get inviteMessage =>
      'I use MolBhav to check daily mandi and material prices before I buy. Try it:';

  @override
  String get myRulesAction => 'My Rules';

  @override
  String get alertRulesTitle => 'My Alert Rules';

  @override
  String get alertRulesEmpty =>
      'No alert rules yet. Tap “Create alert” to add one.';

  @override
  String get alertRuleDeleted => 'Alert rule deleted.';

  @override
  String get alertRuleActiveLabel => 'Active';

  @override
  String get alertRuleInactiveLabel => 'Paused';

  @override
  String alertRuleConditionBelow(String price) {
    return 'Price below $price';
  }

  @override
  String alertRuleConditionAbove(String price) {
    return 'Price above $price';
  }

  @override
  String alertRuleConditionDrop(String percent) {
    return 'Drops by $percent%';
  }

  @override
  String alertRuleConditionSpike(String percent) {
    return 'Spikes by $percent%';
  }

  @override
  String get alertRulesEditTitle => 'Edit Alert Rule';

  @override
  String get alertRulesThresholdPercentLabel => 'Threshold (%)';

  @override
  String alertRulesThresholdPriceLabel(String unit) {
    return 'Threshold (₹/$unit)';
  }

  @override
  String get alertRulesActiveLabel => 'Active';

  @override
  String get alertRulesCancel => 'Cancel';

  @override
  String get alertRulesSave => 'Save';

  @override
  String get changeNumberAction => 'Change number';

  @override
  String resendOtpIn(int seconds) {
    return 'Resend OTP in ${seconds}s';
  }

  @override
  String get resendOtpAction => 'Resend OTP';

  @override
  String otpAutoFillHint(String phone) {
    return 'Enter OTP sent to $phone';
  }

  @override
  String get notificationSettingsTitle => 'Notification Settings';

  @override
  String get pushNotificationsLabel => 'Push notifications';

  @override
  String get alertPushLabel => 'Price alert push';

  @override
  String get priceUpdatePushLabel => 'Daily price update push';

  @override
  String get whatsappNotificationsLabel => 'WhatsApp notifications';

  @override
  String get alertWhatsappLabel => 'Price alert on WhatsApp';

  @override
  String get notificationSettingsAction => 'Notification settings';

  @override
  String get monthlyBilling => 'Monthly';

  @override
  String get yearlyBillingPlain => 'Yearly';

  @override
  String yearlyBilling(int percent) {
    return 'Yearly (Save $percent%)';
  }

  @override
  String get upgradeToPro => 'Upgrade to Pro';

  @override
  String get renewPro => 'Renew Pro';

  @override
  String get mySubscription => 'My Subscription';

  @override
  String subscriptionActive(String date) {
    return 'Active — renews $date';
  }

  @override
  String get subscriptionExpired => 'Expired';

  @override
  String get subscriptionCancelled => 'Cancelled';

  @override
  String get subscriptionPending => 'Payment pending';

  @override
  String get subscriptionFree => 'Free Plan';

  @override
  String get cancelSubscription => 'Cancel Subscription';

  @override
  String get cancelSubscriptionConfirm =>
      'Cancel your Pro subscription? Pro features stop right away and the rest of the period is not refunded.';

  @override
  String get keepSubscription => 'Keep Pro';

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String get summaryPlan => 'Plan';

  @override
  String get summaryDiscount => 'Coupon discount';

  @override
  String get summaryTotal => 'Total';

  @override
  String get couponCode => 'Coupon Code';

  @override
  String couponApplied(String amount) {
    return 'Coupon applied! You save $amount';
  }

  @override
  String get couponInvalid => 'Invalid or expired coupon';

  @override
  String proceedToPay(String amount) {
    return 'Pay $amount';
  }

  @override
  String get confirmingPayment => 'Confirming payment…';

  @override
  String get paymentSuccess => 'Payment Successful!';

  @override
  String get paymentSuccessMessage =>
      'You are now a Pro subscriber. Enjoy all premium features.';

  @override
  String get exploreProFeatures => 'Explore Pro Features';

  @override
  String get paymentFailed => 'Payment Failed';

  @override
  String get paymentsMobileOnly => 'Payments are available in the mobile app';

  @override
  String get paymentActivationPending =>
      'Payment received — activation pending. Pull to refresh in a minute.';

  @override
  String get externalWalletUnsupported =>
      'External wallets are not supported. Choose another payment method.';

  @override
  String get upgradeToUnlock => 'Upgrade to Pro to unlock this feature';

  @override
  String get seePlans => 'See Plans';

  @override
  String get proFeatureReports => 'Price history export (CSV)';

  @override
  String get proFeatureAlerts => 'Price alert rules';

  @override
  String get proFeatureProcurement => 'Procurement cost estimator';

  @override
  String get proFeatureComparison => 'Mandi price comparison';

  @override
  String get freeFeatureBasicPrices => 'Basic daily prices';

  @override
  String get freeFeatureWatchlist => 'Personal watchlist';

  @override
  String get proFeatureEverythingInFree => 'Everything in Free';

  @override
  String get passwordLabel => 'Password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get passwordLoginSubtitle => 'Enter your mobile number and password.';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerSubtitle =>
      'Choose a password to log in with your mobile number.';

  @override
  String get loginAction => 'Log in';

  @override
  String get createAccountAction => 'Create account';

  @override
  String get switchToRegister => 'New to MolBhav? Create an account';

  @override
  String get switchToLogin => 'Already have an account? Log in';

  @override
  String get passwordRequired => 'Enter your password.';

  @override
  String get passwordTooWeak =>
      'Use at least 8 characters with a letter and a number.';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match.';

  @override
  String get invalidCredentials => 'Incorrect mobile number or password.';

  @override
  String get accountExists =>
      'This number already has an account. Log in instead.';

  @override
  String get useOtpInstead => 'Log in with OTP instead';

  @override
  String get usePasswordInstead => 'Log in with password instead';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get unlockWatchlistTitle =>
      'உங்கள் இலவச கண்காணிப்புப் பட்டியல் நிரம்பிவிட்டது';

  @override
  String get unlockAlertsTitle =>
      'உங்கள் இலவச எச்சரிக்கைகளைப் பயன்படுத்திவிட்டீர்கள்';

  @override
  String get unlockReportTitle => 'இந்த அறிக்கையைத் திறக்கவும்';

  @override
  String unlockWatchlistBody(int slots) {
    return 'மேலும் $slots பொருட்களைச் சேர்க்க ஒரு சிறிய விளம்பரத்தைப் பாருங்கள், அல்லது வரம்பற்ற பட்டியலுக்கு Pro பெறுங்கள்.';
  }

  @override
  String unlockAlertsBody(int slots) {
    return 'மேலும் $slots எச்சரிக்கைகளைச் சேர்க்க ஒரு சிறிய விளம்பரத்தைப் பாருங்கள், அல்லது வரம்பற்ற எச்சரிக்கைகளுக்கு Pro பெறுங்கள்.';
  }

  @override
  String get unlockReportBody =>
      'இந்த அறிக்கையை இலவசமாகப் பெற சிறிய விளம்பரங்களைப் பாருங்கள், அல்லது வரம்பற்ற அறிக்கைகளுக்கு Pro பெறுங்கள்.';

  @override
  String get unlockLimitUsed =>
      'தற்போதைக்கு இலவச வரம்பை அடைந்துவிட்டீர்கள். வரம்பற்ற அணுகலுக்கு Pro பெறுங்கள்.';

  @override
  String get unlockProOnly =>
      'இங்கே விளம்பரங்கள் கிடைக்கவில்லை. வரம்பற்ற அணுகலுக்கு Pro பெறுங்கள்.';

  @override
  String watchAdsButton(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString விளம்பரங்கள் பாருங்கள்',
      one: '1 விளம்பரம் பாருங்கள்',
    );
    return '$_temp0';
  }

  @override
  String get goProNoAds => 'Pro பெறுங்கள் – விளம்பரம் இல்லை';

  @override
  String unlockAdProgress(int current, int total) {
    return 'விளம்பரம் $current / $total';
  }

  @override
  String get unlockVerifying => 'உறுதிப்படுத்துகிறோம்…';

  @override
  String get unlockGranted => 'திறக்கப்பட்டது! மீண்டும் முயல்கிறோம்…';

  @override
  String get unlockFailed =>
      'விளம்பரத்தை உறுதிப்படுத்த முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get reportFreeUnlockHint =>
      'இலவசத் திட்டம்: சிறிய விளம்பரங்களைப் பார்த்து நாளுக்குச் சில முறை விலை வரலாற்றைத் திறக்கலாம். Pro: வரம்பற்றது.';

  @override
  String get adsPersonalisedTitle => 'தனிப்பயன் விளம்பரங்கள்';

  @override
  String get adsPersonalisedSubtitle =>
      'நீங்கள் MolBhav-ஐப் பயன்படுத்தும் விதத்தின் அடிப்படையில் விளம்பரங்களைக் காட்டு. அணைத்தால் விளம்பரங்கள் வரும், ஆனால் உங்களை அடிப்படையாகக் கொண்டிருக்காது.';

  @override
  String get homeWeatherAnimationTitle => 'Home weather animation';

  @override
  String get homeWeatherAnimationSubtitle =>
      'Moving clouds, rain and sun behind the Home header. Off: weather still shows on the icon.';

  @override
  String get promotionSponsored => 'ஸ்பான்சர் செய்யப்பட்டது';

  @override
  String get adminSchedulesTitle => 'Data pull schedules';

  @override
  String get adminSchedulesSubtitle =>
      'When government prices are pulled automatically';

  @override
  String get adminDashboardTitle => 'Admin dashboard';

  @override
  String get adminAppTitle => 'App management';

  @override
  String get adminTabDashboard => 'Dashboard';

  @override
  String get adminTabApp => 'App';

  @override
  String get adminTabAds => 'Ads';

  @override
  String get adminTicketsTitle => 'Support tickets';

  @override
  String get adminSupportSubtitle => 'Read and reply to tickets from users';

  @override
  String get adminSupportEmpty => 'No tickets here.';

  @override
  String get adminSupportTicketTitle => 'Ticket';

  @override
  String get adminSupportStatus => 'Status';

  @override
  String get adminSupportAuthorUser => 'User';

  @override
  String get adminSupportClosedNotice =>
      'This ticket is closed. It cannot be replied to or opened again.';

  @override
  String get adminSupportCloseTitle => 'Close this ticket?';

  @override
  String get adminSupportCloseBody =>
      'A closed ticket is final: nobody can reply to it or open it again. Mark it Resolved instead if the user may still write back.';

  @override
  String get adminSupportCloseConfirm => 'Close ticket';

  @override
  String get adminCampaignsTitle => 'Campaigns';

  @override
  String get adminCampaignsManage => 'Manage campaigns';

  @override
  String get adminCampaignsNew => 'New campaign';

  @override
  String get adminCampaignsEmpty => 'No campaigns here.';

  @override
  String get adminCampaignEditTitle => 'Edit campaign';

  @override
  String get adminPlacementHomeFeed => 'Home feed';

  @override
  String get adminPlacementMandiPrices => 'Mandi prices';

  @override
  String get adminPlacementMarketComparison => 'Market comparison';

  @override
  String get adminCampaignAdvertiser => 'Advertiser';

  @override
  String get adminCampaignChooseAdvertiser => 'Choose an advertiser';

  @override
  String get adminCampaignAddAdvertiser => 'Add an advertiser';

  @override
  String get adminCampaignName => 'Campaign name';

  @override
  String get adminCampaignPlacement => 'Where it appears';

  @override
  String get adminCampaignAdTitle => 'The ad';

  @override
  String get adminCampaignHeadline => 'Headline';

  @override
  String get adminCampaignText => 'Text';

  @override
  String get adminCampaignButton => 'Button label';

  @override
  String get adminCampaignLink => 'Button link';

  @override
  String get adminCampaignImage => 'Image link (optional)';

  @override
  String get adminCampaignWhenTitle => 'When it runs';

  @override
  String get adminCampaignStarts => 'Starts';

  @override
  String get adminCampaignEnds => 'Ends';

  @override
  String get adminCampaignPickDate => 'Pick a date';

  @override
  String get adminCampaignPriority => 'Priority';

  @override
  String get adminCampaignPriorityHint =>
      '0 to 100. When two campaigns fit, the higher number shows first.';

  @override
  String get adminCampaignCap => 'Daily views limit (optional)';

  @override
  String get adminCampaignCapHint =>
      'The most times it is shown in one day, across all users. Leave empty for no limit.';

  @override
  String get adminCampaignAudienceTitle => 'Who sees it';

  @override
  String get adminCampaignCategories => 'Categories';

  @override
  String get adminCampaignChooseCategories => 'Choose categories';

  @override
  String get adminCampaignStates => 'States (all states when none chosen)';

  @override
  String get adminCampaignPreview => 'Preview';

  @override
  String adminCampaignStatusTitle(String status) {
    return 'Status: $status';
  }

  @override
  String get adminCampaignActivate => 'Activate';

  @override
  String get adminCampaignPause => 'Pause';

  @override
  String get adminCampaignEnd => 'End campaign';

  @override
  String get adminCampaignEndTitle => 'End this campaign?';

  @override
  String get adminCampaignEndBody =>
      'An ended campaign stops showing for good and cannot be edited or restarted.';

  @override
  String get adminCampaignEndConfirm => 'End campaign';

  @override
  String get adminCampaignEndedNote =>
      'This campaign has ended. It can no longer be changed.';

  @override
  String get adminCampaignTargetsReset =>
      'This campaign is targeted in more detail than this form can show. Saving sets its audience to the categories and states chosen here.';

  @override
  String get adminCampaignSave => 'Save campaign';

  @override
  String get adminCampaignCreated =>
      'Campaign created as a draft. Activate it to start showing it.';

  @override
  String get adminCampaignErrRequired => 'Required';

  @override
  String get adminCampaignErrLink => 'Use a web address starting with https://';

  @override
  String get adminCampaignErrDates => 'The end must not be before the start';

  @override
  String get adminCampaignErrPriority => 'Use a whole number from 0 to 100';

  @override
  String get adminCampaignErrCap => 'Use a whole number of 1 or more';

  @override
  String get adminCampaignErrCategories => 'Choose at least one category';

  @override
  String get adminAdvertiserTitle => 'Add an advertiser';

  @override
  String get adminAdvertiserName => 'Business name';

  @override
  String get adminAdvertiserContact => 'Contact name (optional)';

  @override
  String get adminAdvertiserPhone => 'Contact phone (optional)';

  @override
  String get adminAdvertiserGst => 'GST number (optional, 15 characters)';

  @override
  String get adminAdvertiserSave => 'Add';

  @override
  String get adminPlansTitle => 'Plans';

  @override
  String get adminPlansSubtitle => 'Prices and on/off for subscription plans';

  @override
  String get adminPlansIntro =>
      'Changing a price changes what new subscribers are charged.';

  @override
  String get adminPlansNew => 'New plan';

  @override
  String get adminPlansEmpty => 'No plans yet.';

  @override
  String get adminPlanEditTitle => 'Edit plan';

  @override
  String get adminPlanCode => 'Plan code';

  @override
  String get adminPlanCodeHint => 'Cannot be changed once the plan is created.';

  @override
  String get adminPlanName => 'Name';

  @override
  String get adminPlanPrice => 'Price (₹)';

  @override
  String get adminPlanPeriod => 'Billing';

  @override
  String get adminPlanMonthly => 'Monthly';

  @override
  String get adminPlanYearly => 'Yearly';

  @override
  String adminPlanPerMonth(String price) {
    return '$price / month';
  }

  @override
  String adminPlanPerYear(String price) {
    return '$price / year';
  }

  @override
  String get adminPlanActive => 'Available to buy';

  @override
  String get adminPlanOff => 'Off';

  @override
  String get adminPlanSave => 'Save plan';

  @override
  String get adminPlanErrCode => 'Use letters, digits, - or _ (up to 32)';

  @override
  String get adminPlanErrName => 'Required (up to 100 characters)';

  @override
  String get adminPlanErrPrice => 'Use a price like 149 or 149.50';

  @override
  String get adminCouponsTitle => 'Coupons';

  @override
  String get adminCouponsSubtitle => 'Discount codes for subscriptions';

  @override
  String get adminCouponsNew => 'New coupon';

  @override
  String get adminCouponsEmpty => 'No coupons yet.';

  @override
  String get adminCouponCode => 'Coupon code';

  @override
  String get adminCouponPercent => 'Percent off';

  @override
  String get adminCouponFixed => 'Amount off';

  @override
  String get adminCouponValuePercent => 'Percent off (1 to 100)';

  @override
  String get adminCouponValueFixed => 'Amount off (₹)';

  @override
  String get adminCouponPlan => 'Works on';

  @override
  String get adminCouponAnyPlan => 'Any plan';

  @override
  String get adminCouponMin => 'Minimum price (₹, optional)';

  @override
  String get adminCouponMaxUses => 'Use limit (optional)';

  @override
  String adminCouponMaxUsesNote(int used) {
    return 'Already used $used times. Leave empty for no limit.';
  }

  @override
  String get adminCouponStarts => 'Starts';

  @override
  String get adminCouponEnds => 'Ends (optional)';

  @override
  String get adminCouponNoEnd => 'No end date';

  @override
  String get adminCouponClearEnd => 'Remove end date';

  @override
  String get adminCouponActive => 'Switched on';

  @override
  String get adminCouponSave => 'Save coupon';

  @override
  String get adminCouponOff => 'Off';

  @override
  String get adminCouponExpired => 'Expired';

  @override
  String get adminCouponUsedUp => 'Used up';

  @override
  String adminCouponPercentOff(int percent) {
    return '$percent% off';
  }

  @override
  String adminCouponAmountOff(String amount) {
    return '$amount off';
  }

  @override
  String adminCouponMinNote(String amount) {
    return 'from $amount';
  }

  @override
  String adminCouponFrom(String date) {
    return 'From $date';
  }

  @override
  String adminCouponUsed(int used) {
    return 'Used $used';
  }

  @override
  String adminCouponUsedOf(int used, int max) {
    return 'Used $used of $max';
  }

  @override
  String get adminCouponErrCode => 'Use letters, digits, - or _ (up to 50)';

  @override
  String get adminCouponErrPercent => 'Use a whole number from 1 to 100';

  @override
  String get adminCouponErrAmount => 'Use an amount like 50 or 49.50';

  @override
  String get adminCouponErrMaxUses => 'Use a whole number of 1 or more';

  @override
  String adminCouponErrMaxUsesBelow(int used) {
    return 'Use a whole number, not below the $used already used';
  }

  @override
  String get adminCouponErrDates => 'The end must not be before the start';

  @override
  String get adminCouponErrMin => 'Use an amount like 100 or 99.50';

  @override
  String get adminSubsTitle => 'Subscriptions';

  @override
  String get adminSubsSubtitle => 'See who has a plan, and end one early';

  @override
  String get adminSubsEmpty => 'No subscriptions here.';

  @override
  String get adminSubPending => 'Awaiting payment';

  @override
  String get adminSubCancelled => 'Cancelled';

  @override
  String get adminSubExpired => 'Expired';

  @override
  String get adminSubUnknownUser => 'Unknown user';

  @override
  String adminSubStarted(String date) {
    return 'Started $date';
  }

  @override
  String adminSubEnds(String date) {
    return 'Ends $date';
  }

  @override
  String adminSubCancelledOn(String date) {
    return 'Cancelled $date';
  }

  @override
  String adminSubEndedOn(String date) {
    return 'Ended $date';
  }

  @override
  String get adminSubAutoRenew => 'Renews automatically';

  @override
  String get adminSubWaiting => 'Waiting for the payment to be confirmed';

  @override
  String get adminSubEndNow => 'End now';

  @override
  String get adminSubEndTitle => 'End this subscription?';

  @override
  String get adminSubEndBody =>
      'They lose their plan right away and go back to the free plan. This cannot be undone.';

  @override
  String get adminSubEndConfirm => 'End subscription';

  @override
  String get adminSubEnded => 'Subscription ended.';

  @override
  String get adminAuditTitle => 'Activity log';

  @override
  String get adminAuditSubtitle =>
      'Who changed what in the admin app, and when';

  @override
  String get adminAuditEmpty =>
      'Nothing has been recorded yet. Admin changes will appear here.';

  @override
  String adminAuditBy(String actor) {
    return 'by $actor';
  }

  @override
  String get adminAuditUnknownActor => 'an account that no longer exists';

  @override
  String get adminMarketsTitle => 'Add markets';

  @override
  String get adminMarketsSubtitle =>
      'Add markets from the price feed to the catalog';

  @override
  String get adminMarketsIntro =>
      'Pick a state and its markets from the last full pull. Each one is added to the catalog with its district, so its prices can be saved at the next pull. Prices appear only for products already in the catalog.';

  @override
  String get adminMarketsNoFeed =>
      'The markets in the price feed have not been recorded yet. Run a full pull (Run now with no filters) on a day the feed has data, then come back.';

  @override
  String get adminMarketsOpenSchedules => 'Open data pulls';

  @override
  String get adminMarketsState => 'State';

  @override
  String get adminMarketsMarkets => 'Markets';

  @override
  String get adminMarketsChoose => 'Choose markets';

  @override
  String get adminMarketsChooseState => 'Choose a state';

  @override
  String adminMarketsAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count markets',
      one: 'Add 1 market',
      zero: 'Add markets',
    );
    return '$_temp0';
  }

  @override
  String adminMarketsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count markets',
      one: 'Added 1 market',
      zero: 'No markets were added',
    );
    return '$_temp0';
  }

  @override
  String get adminMarketsAddedHint =>
      'Their prices will be saved from the next pull.';

  @override
  String get adminMarketsNotAdded => 'Not added';

  @override
  String get adminMarketsSkipNotInFeed => 'Not in the feed list for this state';

  @override
  String get adminMarketsSkipAlreadyInCatalog => 'Already in the catalog';

  @override
  String get adminMarketsSkipCodeInvalid =>
      'The name cannot be used as a code (it must start with a letter)';

  @override
  String get adminMarketsSkipDistrictUnknown =>
      'The feed gave no district. Run a full pull again.';

  @override
  String get adminMarketsSkipNameInvalid => 'Refused by the catalog name rules';

  @override
  String get adminProductsTitle => 'Products';

  @override
  String get adminProductsSubtitle =>
      'Search the catalog and edit product names';

  @override
  String get adminProductsSearchHint => 'Search by name or code';

  @override
  String get adminProductsEmpty => 'No products found.';

  @override
  String get adminProductsHint => 'Tap a product to edit its names.';

  @override
  String get adminProductEditTitle => 'Edit product';

  @override
  String get adminProductNameEn => 'Name in English';

  @override
  String get adminProductNameHi => 'Name in Hindi';

  @override
  String get adminProductNameMr => 'Name in Marathi';

  @override
  String get adminProductNameOptional =>
      'Optional. Users of that language see the English name when this is empty.';

  @override
  String get adminProductErrEnglish => 'Enter the English name.';

  @override
  String get adminProductActive => 'Shown in the app';

  @override
  String get adminProductActiveHint =>
      'Off hides the product from users; its prices are kept.';

  @override
  String get adminProductSave => 'Save product';

  @override
  String get adminProductNew => 'New product';

  @override
  String adminVariantsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Variants ($count)',
      one: 'Variants (1)',
      zero: 'Variants',
    );
    return '$_temp0';
  }

  @override
  String get adminVariantsTitle => 'Variants';

  @override
  String get adminVariantsIntro =>
      'Grades or forms of this product, like Large or Dry. Tap one to rename it or switch it off.';

  @override
  String get adminVariantsEmpty => 'This product has no variants.';

  @override
  String get adminVariantNew => 'New variant';

  @override
  String get adminVariantEdit => 'Edit variant';

  @override
  String get adminProductCode => 'Code';

  @override
  String get adminProductCodeHint =>
      'Lowercase letters, digits and hyphens; starts with a letter. For a price feed commodity use its name, like red-onion. It cannot be changed later.';

  @override
  String get adminProductErrCode =>
      'Use lowercase letters, digits and hyphens, starting with a letter.';

  @override
  String get adminProductErrSubCategory => 'Choose a sub-category.';

  @override
  String get adminProductErrUnit => 'Choose a unit.';

  @override
  String get adminCategoriesTitle => 'Categories';

  @override
  String get adminCategoriesSubtitle =>
      'Add and rename categories and sub-categories';

  @override
  String get adminCategoriesIntro =>
      'Tap a category or sub-category to rename it or switch it off. Products sit under a sub-category.';

  @override
  String get adminCategoriesEmpty => 'No categories yet.';

  @override
  String get adminCategoryNew => 'New category';

  @override
  String get adminCategoryEdit => 'Edit category';

  @override
  String get adminSubCategoryNew => 'New sub-category';

  @override
  String get adminSubCategoryEdit => 'Edit sub-category';

  @override
  String get adminCategoryCodeHint =>
      'Lowercase letters, digits and hyphens; starts with a letter. It cannot be changed later.';

  @override
  String get adminCategoryActiveHint =>
      'Off hides it from users; what is under it is kept.';

  @override
  String get adminCategorySave => 'Save';

  @override
  String get adminUnitsTitle => 'Units';

  @override
  String get adminUnitsSubtitle => 'Add and rename units of measure';

  @override
  String get adminUnitsIntro =>
      'Tap a unit to rename it or switch it off. Products are priced in a unit.';

  @override
  String get adminUnitsEmpty => 'No units yet.';

  @override
  String get adminUnitNew => 'New unit';

  @override
  String get adminUnitEdit => 'Edit unit';

  @override
  String get adminUnitSymbol => 'Symbol';

  @override
  String get adminUnitErrSymbol => 'Enter a short symbol, up to 16 characters.';

  @override
  String get adminUnitDimension => 'What it measures';

  @override
  String get adminUnitChooseDimension => 'Choose what it measures';

  @override
  String get adminUnitErrDimension => 'Choose what the unit measures.';

  @override
  String get adminUnitFactor => 'How many base units';

  @override
  String adminUnitFactorIn(String unit) {
    return 'Amount in $unit';
  }

  @override
  String get adminUnitFactorHint =>
      'How much one of this unit is, for example 100 for a quintal in kg. It cannot be changed later.';

  @override
  String get adminUnitErrFactor =>
      'Enter a number above zero, with up to 6 decimals.';

  @override
  String get adminUnitActiveHint =>
      'Off stops it being offered for new products; existing prices are kept.';

  @override
  String get adminUnitDimMass => 'Weight';

  @override
  String get adminUnitDimVolume => 'Volume';

  @override
  String get adminUnitDimCount => 'Count';

  @override
  String get adminUnitDimLength => 'Length';

  @override
  String get adminUnitDimArea => 'Area';

  @override
  String get adminMandisTitle => 'Mandis';

  @override
  String get adminMandisSubtitle => 'Search, add, rename and move mandis';

  @override
  String get adminMandisEmpty => 'No mandis found.';

  @override
  String get adminMandiNew => 'New mandi';

  @override
  String get adminMandiEdit => 'Edit mandi';

  @override
  String get adminMandiName => 'Name';

  @override
  String get adminMandiErrName => 'Enter the mandi\'s name.';

  @override
  String get adminMandiDistrict => 'District';

  @override
  String get adminMandiChooseDistrict => 'Choose a district';

  @override
  String get adminMandiErrDistrict => 'Choose a district.';

  @override
  String get adminMandiCodeHint =>
      'Lowercase letters, digits and hyphens; starts with a letter. For a price feed market use its name, like rajkot. It cannot be changed later.';

  @override
  String get adminMandiActiveHint =>
      'Off hides it from users; its prices are kept.';

  @override
  String get adminStatesTitle => 'States and districts';

  @override
  String get adminStatesSubtitle => 'Add and rename states and districts';

  @override
  String get adminStatesIntro =>
      'Tap a state or district to rename it or switch it off. Mandis sit in a district.';

  @override
  String get adminStatesEmpty => 'No states yet.';

  @override
  String get adminStateNew => 'New state';

  @override
  String get adminStateEdit => 'Edit state';

  @override
  String get adminDistrictNew => 'New district';

  @override
  String get adminDistrictEdit => 'Edit district';

  @override
  String get adminPlaceErrName => 'Enter a name.';

  @override
  String get adminStateCodeHint =>
      '2 to 10 letters or digits, like MH. It cannot be changed later.';

  @override
  String get adminStateErrCode => 'Use 2 to 10 letters or digits.';

  @override
  String get adminPlaceActiveHint =>
      'Off hides it from users; what is under it is kept.';

  @override
  String get adminSuppliersTitle => 'Suppliers and hubs';

  @override
  String get adminSuppliersSubtitle =>
      'Search, add and edit suppliers and hubs';

  @override
  String get adminSuppliersEmpty => 'No suppliers found.';

  @override
  String get adminSupplierNew => 'New supplier';

  @override
  String get adminSupplierEdit => 'Edit supplier';

  @override
  String get adminSupplierPhone => 'Contact phone';

  @override
  String get adminSupplierPhoneHint =>
      'Optional. Digits, with + for a country code.';

  @override
  String get adminSupplierErrPhone =>
      'Enter a valid phone number, or leave it empty.';

  @override
  String get adminSupplierActiveHint => 'Off hides it from users.';

  @override
  String get adminCommoditiesTitle => 'Add commodities';

  @override
  String get adminCommoditiesSubtitle =>
      'Add commodities from the price feed to the catalog';

  @override
  String get adminCommoditiesIntro =>
      'Pick the sub-category and unit, then the commodities from the last full pull. Each one is added as a product with its feed name in English, so its prices can be saved at the next pull. Add the Hindi and Marathi names later in the catalog.';

  @override
  String get adminCommoditiesNoFeed =>
      'The commodities in the price feed have not been recorded yet. Run a full pull (Run now with no filters) on a day the feed has data, then come back.';

  @override
  String get adminCommoditiesSubCategory => 'Sub-category';

  @override
  String get adminCommoditiesChooseSubCategory => 'Choose a sub-category';

  @override
  String get adminCommoditiesUnit => 'Unit';

  @override
  String get adminCommoditiesChooseUnit => 'Choose a unit';

  @override
  String get adminCommoditiesCommodities => 'Commodities';

  @override
  String get adminCommoditiesChoose => 'Choose commodities';

  @override
  String adminCommoditiesAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count commodities',
      one: 'Add 1 commodity',
      zero: 'Add commodities',
    );
    return '$_temp0';
  }

  @override
  String adminCommoditiesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count commodities',
      one: 'Added 1 commodity',
      zero: 'No commodities were added',
    );
    return '$_temp0';
  }

  @override
  String get adminCommoditiesAddedHint =>
      'Their prices will be saved from the next pull.';

  @override
  String get adminCommoditiesSkipNotInFeed => 'Not in the feed list';

  @override
  String get appVersionTitle => 'Please update MolBhav';

  @override
  String get appVersionBody =>
      'This version of the app is no longer supported. Update to keep using MolBhav.';

  @override
  String appVersionYours(String installed, String minimum) {
    return 'Your version $installed · needed $minimum or newer';
  }

  @override
  String get appVersionUpdate => 'Update now';

  @override
  String get adminVersionTitle => 'Minimum app version';

  @override
  String get adminVersionSubtitle =>
      'Make old builds update before they can be used';

  @override
  String get adminVersionIntro =>
      'Builds older than this show an update page instead of the app. Leave the version empty to allow every build. Admins are never blocked, so a mistake can always be undone.';

  @override
  String adminVersionThisApp(String version) {
    return 'This app is version $version.';
  }

  @override
  String get adminVersionMinimum => 'Minimum version';

  @override
  String get adminVersionLink => 'Update link';

  @override
  String get adminVersionInvalid => 'Use a version like 1.2.0.';

  @override
  String get adminVersionLinkInvalid =>
      'Use a web address starting with https://.';

  @override
  String get adminFeaturesTitle => 'Feature switches';

  @override
  String get adminFeaturesSubtitle =>
      'Turn parts of the app on or off for everyone';

  @override
  String get adminFeaturesIntro =>
      'Everything is on by default. A part you switch off disappears for all users within about ten minutes, or when they reopen the app.';

  @override
  String get adminFeatureAds => 'Ads';

  @override
  String get adminFeatureAdsHint =>
      'Sponsored cards and ad slots inside screens. Banner and reward ads are not affected.';

  @override
  String get adminFeatureAdsBannerTop => 'Banner ad: top';

  @override
  String get adminFeatureAdsBannerTopHint =>
      'A banner across the top of Home, Alerts and Watchlist.';

  @override
  String get adminFeatureAdsBannerMiddle => 'Banner ad: middle';

  @override
  String get adminFeatureAdsBannerMiddleHint =>
      'A banner between sections on Home and Watchlist.';

  @override
  String get adminFeatureAdsBannerBottom => 'Banner ad: bottom';

  @override
  String get adminFeatureAdsBannerBottomHint =>
      'A banner fixed to the bottom of Home, Alerts and Watchlist.';

  @override
  String get adminFeatureReports => 'Reports';

  @override
  String get adminFeatureReportsHint => 'The Reports screen and its shortcuts';

  @override
  String get adminFeatureCostEstimator => 'Cost estimator';

  @override
  String get adminFeatureCostEstimatorHint =>
      'The cost estimator and its shortcuts';

  @override
  String get appNoticeDismiss => 'Close message';

  @override
  String get appNoticeMaintenanceTitle => 'We will be back soon';

  @override
  String get appNoticeCheckAgain => 'Check again';

  @override
  String get adminNoticeTitle => 'App message';

  @override
  String get adminNoticeSubtitle =>
      'Show a note or a maintenance page to all users';

  @override
  String get adminNoticeIntro =>
      'One message that every user of the app sees. Switch it off when it is no longer needed; the text is kept.';

  @override
  String get adminNoticeShow => 'Show to users';

  @override
  String get adminNoticeType => 'Type';

  @override
  String get adminNoticeInfo => 'Note';

  @override
  String get adminNoticeWarning => 'Warning';

  @override
  String get adminNoticeMaintenance => 'Maintenance';

  @override
  String get adminNoticeMaintenanceHint =>
      'Maintenance replaces the app with a \"back soon\" page until you switch it off. The admin app keeps working.';

  @override
  String get adminNoticeMessage => 'Message';

  @override
  String get adminNoticeMessageHint => 'What should users read?';

  @override
  String get adminNoticePreview => 'Preview';

  @override
  String get adminNoticeSave => 'Save';

  @override
  String get adminNoticeSaved => 'Saved';

  @override
  String get adminNoticeMessageRequired =>
      'Write the message users should see, or switch it off.';

  @override
  String get bannerSponsored => 'Sponsored';

  @override
  String get bannerInfo => 'Info';

  @override
  String get bannerSampleTitle => 'Buy at the right price';

  @override
  String get bannerSampleBody =>
      'Compare mandi prices and find the cheapest market today.';

  @override
  String get adminBannersTitle => 'Home banners';

  @override
  String get adminBannersSubtitle =>
      'Pictures that scroll at the top of Home: ads and information';

  @override
  String get adminBannersIntro =>
      'Pictures shown at the top of Home. Each picture has its own shape; pictures with the same shape share a row and move on by themselves. A picture is fitted on a white background.';

  @override
  String get adminBannersShape => 'Shape (width:height)';

  @override
  String get adminBannersAdd => 'Add banner';

  @override
  String get adminBannersEmpty =>
      'No banners yet. Users see nothing there until you add one.';

  @override
  String get adminBannersPick => 'Choose picture';

  @override
  String get adminBannersPickHint => 'JPG, PNG or WebP, up to 1 MB.';

  @override
  String get adminBannersTooLarge =>
      'That picture is over 1 MB. Choose a smaller one.';

  @override
  String get adminBannersKindAd => 'Ad';

  @override
  String get adminBannersKindInfo => 'Info';

  @override
  String get adminBannersTitleField => 'Note for you (users do not see it)';

  @override
  String get adminBannersLink => 'Link when tapped (optional)';

  @override
  String get adminBannersLinkHint => 'https://… or /more/estimator';

  @override
  String get adminBannersVisible => 'Visible to users';

  @override
  String get adminBannersMoveUp => 'Move earlier';

  @override
  String get adminBannersMoveDown => 'Move later';

  @override
  String get adminBannersDelete => 'Delete';

  @override
  String get adminBannersDeleteTitle => 'Delete this banner?';

  @override
  String get adminBannersDeleteBody => 'The picture is removed for good.';

  @override
  String get adminBannersCancel => 'Cancel';

  @override
  String get homeNumMovers => 'Your watchlist today';

  @override
  String homeNumMoversValue(int up, int down) {
    return '$up up · $down down';
  }

  @override
  String get homeNumMoversCaption => 'Price moves since yesterday';

  @override
  String get homeNumSaving => 'Best saving';

  @override
  String homeNumSavingValue(String percent) {
    return '$percent% cheaper';
  }

  @override
  String get homeNumUpdated => 'Prices updated today';

  @override
  String get homeNumUpdatedToday => 'Fresh today';

  @override
  String get homeNumCheapest => 'Cheapest market';

  @override
  String get adminHistoryTitle => 'Pull history';

  @override
  String get adminHistorySubtitle => 'Recent runs and the rows that failed';

  @override
  String get adminHistoryEmpty => 'No runs yet.';

  @override
  String get adminTriggerScheduled => 'Scheduled';

  @override
  String get adminTriggerManual => 'Manual';

  @override
  String get adminTriggerUpload => 'Upload';

  @override
  String get adminJobTitle => 'Pull run';

  @override
  String get adminJobErrorsTitle => 'Rows that failed';

  @override
  String get adminJobErrorsFailed => 'Couldn\'t load the failed rows.';

  @override
  String get adminJobShowMore => 'Show more';

  @override
  String get adminTabUsers => 'Users';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get adminUsersSearchHint => 'Search phone number or name';

  @override
  String get adminUsersEmpty => 'No users match.';

  @override
  String get adminUserActive => 'Active';

  @override
  String get adminUserAdminBadge => 'Admin';

  @override
  String get adminUserDetailTitle => 'User';

  @override
  String get adminUserPhone => 'Phone';

  @override
  String get adminUserLocation => 'Location';

  @override
  String get adminUserBusiness => 'Business';

  @override
  String get adminUserCategories => 'Categories';

  @override
  String get adminUserJoined => 'Joined';

  @override
  String get adminUserLastLogin => 'Last login';

  @override
  String get adminUserNever => 'Never';

  @override
  String get adminUserSubscription => 'Latest subscription';

  @override
  String get adminUserSubscriptionNone => 'None';

  @override
  String adminUserSubscriptionValue(String plan, String status, String date) {
    return '$plan · $status until $date';
  }

  @override
  String get adminUserTickets => 'Support tickets';

  @override
  String adminUserTicketsValue(int total, int open) {
    return '$total total · $open open';
  }

  @override
  String get adminUserSuspendAction => 'Suspend account';

  @override
  String get adminUserReinstateAction => 'Reinstate account';

  @override
  String get adminUserSuspendTitle => 'Suspend this account?';

  @override
  String get adminUserSuspendBody =>
      'They won\'t be able to sign in or renew their session until you reinstate them.';

  @override
  String get adminUserSuspendConfirm => 'Suspend';

  @override
  String adminRangeDays(int days) {
    return '$days days';
  }

  @override
  String get adminAdsTotalsTitle => 'Delivery';

  @override
  String get adminAdsClicks => 'Clicks';

  @override
  String get adminAdsImpressions => 'Impressions';

  @override
  String get adminAdsClickRateShort => 'Click rate';

  @override
  String get adminAdsDailyClicks => 'Clicks per day';

  @override
  String get adminAdsCampaignsTitle => 'Campaigns';

  @override
  String get adminAdsNoCampaigns => 'No campaigns yet.';

  @override
  String adminAdsChangeNote(int days) {
    return 'Change compared with the previous $days days.';
  }

  @override
  String get adminAdsPlacementsTitle => 'Placements';

  @override
  String adminAdsCampaignCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count campaigns',
      one: '1 campaign',
    );
    return '$_temp0';
  }

  @override
  String get adminAdsChangeNew => 'New';

  @override
  String adminAdsChangePoints(String value) {
    return '$value pts';
  }

  @override
  String get adminAdsDailyImpressions => 'Impressions per day';

  @override
  String get adminAdsDailyClickRate => 'Click rate per day';

  @override
  String get adminCampaignTitle => 'Campaign';

  @override
  String get adminCampaignNoDelivery =>
      'No ads were shown for this campaign in this range.';

  @override
  String get campaignStatusDraft => 'Draft';

  @override
  String get campaignStatusActive => 'Active';

  @override
  String get campaignStatusPaused => 'Paused';

  @override
  String get campaignStatusEnded => 'Ended';

  @override
  String get adminSwitchToUserView => 'View as user';

  @override
  String get adminSwitchToAdminView => 'Admin view';

  @override
  String get adminSwitchToAdminViewSubtitle =>
      'Dashboard, ads, users and app management';

  @override
  String get adminUsersTitle => 'Users';

  @override
  String get adminUsersTotal => 'Total users';

  @override
  String get adminUsersNew => 'New (7 days)';

  @override
  String get adminUsersActive => 'Active (7 days)';

  @override
  String get adminUsersPro => 'Pro';

  @override
  String get adminUsersFree => 'Free';

  @override
  String get adminUsersSuspended => 'Suspended';

  @override
  String get adminAdsTitle => 'Ads';

  @override
  String get adminAdsClicksToday => 'Clicks today';

  @override
  String get adminAdsImpressionsToday => 'Impressions today';

  @override
  String get adminAdsClickRate => 'Click rate (7 days)';

  @override
  String get adminAdsCampaigns => 'Active campaigns';

  @override
  String get adminAdsRewarded => 'Rewarded views (7 days)';

  @override
  String get adminAdsNote =>
      'Sponsored ads we serve and rewarded views. AdMob banner clicks show in AdMob.';

  @override
  String get adminFeedsTitle => 'Price data';

  @override
  String get adminFeedsOk => 'Up to date';

  @override
  String get adminFeedsDelayed => 'Delayed';

  @override
  String get adminFeedsLastUpdated => 'Last updated';

  @override
  String get adminFeedsLastAttempt => 'Last pull';

  @override
  String get adminSupportTitle => 'Support';

  @override
  String get adminSupportOpen => 'Open tickets';

  @override
  String get adminSchedulesHint =>
      'Times are India Standard Time. A source without a schedule is pulled only when you tap Run now.';

  @override
  String get adminNoSources => 'No price sources yet.';

  @override
  String scheduleDaily(String time) {
    return 'Daily at $time IST';
  }

  @override
  String scheduleWeekly(String day, String time) {
    return 'Every $day at $time IST';
  }

  @override
  String scheduleEveryNHours(String hours, String time) {
    return 'Every $hours h from $time IST';
  }

  @override
  String get scheduleNotConfigured => 'Not scheduled';

  @override
  String get scheduleStatusOn => 'On';

  @override
  String get scheduleStatusPaused => 'Paused';

  @override
  String get scheduleStatusNone => 'Not scheduled';

  @override
  String get sourceInactive => 'Source inactive';

  @override
  String scheduleNextRun(String when) {
    return 'Next run: $when';
  }

  @override
  String scheduleLastRun(String when, String status) {
    return 'Last run: $when · $status';
  }

  @override
  String get jobStatusRunning => 'Running';

  @override
  String get jobStatusSucceeded => 'Succeeded';

  @override
  String get jobStatusPartial => 'Partly saved';

  @override
  String get jobStatusFailed => 'Failed';

  @override
  String jobCounts(String saved, String failed) {
    return '$saved saved, $failed failed';
  }

  @override
  String get runNowAction => 'Run now';

  @override
  String get editScheduleAction => 'Edit schedule';

  @override
  String get saveScheduleAction => 'Save schedule';

  @override
  String get scheduleFrequencyLabel => 'Frequency';

  @override
  String get frequencyDaily => 'Daily';

  @override
  String get frequencyWeekly => 'Weekly';

  @override
  String get frequencyEveryNHours => 'Every few hours';

  @override
  String get scheduleTimeLabel => 'Time (IST)';

  @override
  String get scheduleDayLabel => 'Day';

  @override
  String get scheduleIntervalLabel => 'Repeat every';

  @override
  String intervalHoursOption(String hours) {
    return '$hours hours';
  }

  @override
  String get scheduleEnabledLabel => 'Run automatically';

  @override
  String get scheduleFilterTitle => 'What to pull';

  @override
  String get scheduleFilterHint =>
      'Pick what to pull. Leave a field on All to pull everything.';

  @override
  String get filterStatesLabel => 'States';

  @override
  String get filterCommoditiesLabel => 'Commodities';

  @override
  String get filterMarketsLabel => 'Markets';

  @override
  String get filterAllOption => 'All';

  @override
  String filterSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get filterSearchHint => 'Search';

  @override
  String get filterOptionsEmpty =>
      'The lists fill after the first full pull. Run now with everything on All to do that.';

  @override
  String get filterOptionsError =>
      'Couldn\'t load the choices. Close this and try again.';

  @override
  String get runFilterNote =>
      'Only this run is filtered. Scheduled runs always pull everything.';

  @override
  String get scheduleSaved => 'Schedule saved.';

  @override
  String get runCompleted => 'Run finished. See the last run on the card.';

  @override
  String get backfillAction => 'Pull past days';

  @override
  String get backfillPickerTitle => 'Market days to pull';

  @override
  String backfillTooLong(String max) {
    return 'Pick at most $max days at a time.';
  }

  @override
  String backfillQueued(String days) {
    return '$days day(s) queued. Pull down to refresh as they finish.';
  }

  @override
  String jobMarketDay(String date) {
    return 'Market day: $date';
  }

  @override
  String jobUnchanged(String count) {
    return '$count unchanged';
  }

  @override
  String get uploadCsvAction => 'Upload CSV';

  @override
  String get uploadCompleted => 'CSV imported. See the last run on the card.';

  @override
  String get uploadTooLarge =>
      'The file is larger than 10 MB. Split it by date or state.';

  @override
  String get jobFromUpload => 'from CSV upload';

  @override
  String get adminAllCategories => 'All';

  @override
  String get runAllAction => 'Run all';

  @override
  String categoryRunQueued(String count) {
    return '$count source(s) queued. Pull down to refresh as they finish.';
  }

  @override
  String get addSourceAction => 'Add source';

  @override
  String get editSourceAction => 'Edit source';

  @override
  String get sourceCodeLabel => 'Code';

  @override
  String get sourceCodeHint => 'e.g. cpwd-dsr. Cannot be changed later.';

  @override
  String get sourceCodeInvalid =>
      'Use lowercase letters, digits and hyphens, starting with a letter.';

  @override
  String get sourceNameLabel => 'Name';

  @override
  String get sourceNameRequired => 'Enter a name.';

  @override
  String get sourceCategoryLabel => 'Category';

  @override
  String get sourceActiveLabel => 'Active';

  @override
  String get saveSourceAction => 'Save source';

  @override
  String get sourceCreated => 'Source added.';

  @override
  String get sourceUpdated => 'Source updated.';

  @override
  String get categoryNoSources => 'No sources in this category yet.';

  @override
  String get csvTemplateAction => 'CSV format';

  @override
  String get csvTemplateTitle => 'CSV template';

  @override
  String get csvTemplateBody =>
      'Every source accepts a CSV whose first line is this header. Use MolBhav product codes and mandi or supplier codes; location_kind is mandi or supplier; dates as yyyy-MM-dd. Rows for products outside the source\'s category are rejected. Agmarknet also accepts the data.gov.in and portal exports.';

  @override
  String get csvTemplateCopied => 'Header copied.';

  @override
  String get weatherTitle => 'Weather';

  @override
  String get weatherToday => 'Today';

  @override
  String get weatherTomorrow => 'Tomorrow';

  @override
  String get weatherSevenDay => '7-day forecast';

  @override
  String get weatherSelectDay => 'Select day';

  @override
  String weatherStation(String station) {
    return 'IMD · $station';
  }

  @override
  String weatherRainChance(String percent) {
    return '$percent% rain';
  }

  @override
  String get weatherHumidity => 'Humidity';

  @override
  String get weatherWind => 'Wind';

  @override
  String weatherWindValue(String speed) {
    return '$speed km/h';
  }

  @override
  String weatherTempRange(String min, String max) {
    return '$min° / $max°';
  }

  @override
  String weatherTempDegrees(String temp) {
    return '$temp°';
  }

  @override
  String weatherUpdated(String time) {
    return 'Updated $time';
  }

  @override
  String get weatherClear => 'Clear';

  @override
  String get weatherPartlyCloudy => 'Partly cloudy';

  @override
  String get weatherCloudy => 'Cloudy';

  @override
  String get weatherRain => 'Rain';

  @override
  String get weatherThunderstorm => 'Thunderstorm';

  @override
  String get weatherPermissionTitle => 'Show weather for your area?';

  @override
  String get weatherPermissionBody =>
      'MolBhav uses your approximate location once to find the nearest IMD weather station. It stays on this device.';

  @override
  String get weatherAllow => 'Allow';

  @override
  String get weatherNotNow => 'Not now';

  @override
  String get weatherEnableLocation => 'Enable location';

  @override
  String get weatherOpenSettings => 'Open settings';

  @override
  String get weatherNoForecast => 'No forecast';

  @override
  String get weatherNoForecastBody =>
      'Allow location to see the weather for your area.';

  @override
  String get weatherServiceOff =>
      'Location is turned off. Turn it on to see the weather for your area.';

  @override
  String get weatherDeniedForever =>
      'Location permission is blocked. Allow it in settings to see the weather.';

  @override
  String get weatherOutOfCoverage => 'No IMD weather station near you.';

  @override
  String get weatherUnavailable => 'Could not find your location.';

  @override
  String alertRuleConditionChange(String percent) {
    return 'Changes by $percent% (up or down)';
  }

  @override
  String get savePasswordLabel => 'Save password';

  @override
  String get savePasswordHint =>
      'Stored securely on this phone. Turn off on shared phones.';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get orDivider => 'or';

  @override
  String get googlePhoneTitle => 'One more step';

  @override
  String get googlePhoneSubtitle =>
      'Enter your mobile number. We use it for WhatsApp price alerts and support.';

  @override
  String get googlePhoneContinue => 'Create account';

  @override
  String get googleAccountExists =>
      'This mobile number already has an account. Log in with your password, then link Google from More.';

  @override
  String get googleSignInFailed =>
      'Google sign-in did not work. Please try again.';

  @override
  String get googleSignInTitle => 'Google sign-in';

  @override
  String get googleLinked => 'Linked';

  @override
  String googleLinkedAs(String email) {
    return 'Linked: $email';
  }

  @override
  String get googleUnlinkAction => 'Unlink';

  @override
  String get googleLinkAction => 'Link Google account';

  @override
  String get googleLinkHint =>
      'Sign in with Google next time instead of your password.';

  @override
  String get googleLinkedElsewhere =>
      'This Google account is already linked to another MolBhav account.';

  @override
  String get googleLastSignInMethod =>
      'Set a password before unlinking Google — it is your only way to sign in.';

  @override
  String get weatherHomePrompt => 'Tap to see the forecast for your area';

  @override
  String get weatherHomeLoading => 'Getting the forecast…';

  @override
  String get notificationPrefsSaveFailed =>
      'Couldn\'t save your notification settings. Please try again.';

  @override
  String opportunityTitle(String product, String percent, String market) {
    return '$product is $percent% cheaper in $market';
  }

  @override
  String opportunityHomePrice(String market, String price) {
    return '$market: $price';
  }

  @override
  String alertLastUpdate(String date, String price) {
    return 'Last price update: $date at $price';
  }

  @override
  String opportunityLandedPrice(String price) {
    return 'Landed price: $price';
  }

  @override
  String opportunityMeta(String percent, String market) {
    return '$percent% cheaper than $market after costs';
  }

  @override
  String get adminFindOpportunities => 'Find opportunities now';

  @override
  String adminOpportunitiesResult(int found, int compared) {
    return '$found new opportunities ($compared watchlist items compared)';
  }

  @override
  String get adminOpportunitiesFailed => 'Couldn\'t run the opportunity scan.';

  @override
  String get alertRuleDeleteFailed =>
      'Couldn\'t delete this alert. Please try again.';

  @override
  String homeOpportunityPosition(int index, int count) {
    return 'Opportunity $index of $count';
  }

  @override
  String comparisonMarketsSelected(int count, int total) {
    return '$count of $total markets';
  }

  @override
  String get comparisonChooseMarkets => 'Choose markets';

  @override
  String get searchMarketsHint => 'Search markets';

  @override
  String get selectAllAction => 'Select all';

  @override
  String get clearSelectionAction => 'Clear';

  @override
  String get applyAction => 'Apply';

  @override
  String comparisonShowAll(int count) {
    return 'Show all $count markets';
  }

  @override
  String get comparisonShowFewer => 'Show fewer';

  @override
  String get opportunitiesEmpty =>
      'No buying opportunities yet. One appears when a product on your watchlist is at least 10% cheaper in another market after costs.';

  @override
  String opportunityShareText(
    String product,
    String price,
    String unit,
    String market,
    String saving,
    String quantity,
    String reference,
  ) {
    return '$product: $price/$unit at $market — $saving cheaper on $quantity than $reference (after costs). Found on MolBhav.';
  }

  @override
  String get editQuantityTitle => 'Required quantity';

  @override
  String get editQuantityHelper => 'Recalculates the saving for this quantity.';

  @override
  String get dataSourcesTitle => 'Data sources & disclaimer';

  @override
  String get dataSourcesDisclaimer =>
      'MolBhav is an independent app. It does not represent any government body, and it is not run by, affiliated with or endorsed by one.';

  @override
  String get dataSourcesNote =>
      'Mandi prices shown in this app come from public data published by the Government of India (Agmarknet). Check the official sources below.';

  @override
  String get dataSourcesOfficial => 'Official sources';

  @override
  String get allDistricts => 'All districts';

  @override
  String get homeStartTitle => 'Start your watchlist';

  @override
  String get homeStartBody =>
      'Add the products you buy to see their prices and the best markets here.';

  @override
  String get sortWatchlistFirst => 'My watchlist first';

  @override
  String get alertsStateEmpty => 'No alerts for this state yet.';

  @override
  String get alertsShowAllStates => 'Show all states';

  @override
  String get allStatesLabel => 'All states';

  @override
  String get whatsNewTitle => 'What\'s new';

  @override
  String get whatsNewWatchlist => 'Watchlist products now show first';

  @override
  String get whatsNewLocation => 'Markets and alerts open on your location';

  @override
  String get whatsNewHome => 'A simpler start on the home screen';

  @override
  String get whatsNewEstimator => 'Easier to read cost estimator';

  @override
  String get whatsNewAds => 'Watch an ad to unlock more';

  @override
  String unlockWatchlistBodyAdsOnly(int slots) {
    return 'Watch a short ad to add $slots more items.';
  }

  @override
  String unlockAlertsBodyAdsOnly(int slots) {
    return 'Watch a short ad to add $slots more alerts.';
  }

  @override
  String get unlockReportBodyAdsOnly =>
      'Watch short ads to get this report free.';

  @override
  String get unlockLimitUsedAdsOnly =>
      'You\'ve reached the free limit for now. Please try again later.';

  @override
  String get reportFreeUnlockHintAdsOnly =>
      'Free plan: unlock price history by watching short ads, a few times a day.';
}
