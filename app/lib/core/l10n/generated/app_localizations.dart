import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('mr'),
    Locale('ta'),
    Locale('te'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'MolBhav'**
  String get appTitle;

  /// No description provided for @homeBannerTagline.
  ///
  /// In en, this message translates to:
  /// **'Know the right price.'**
  String get homeBannerTagline;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No internet connection. Check your network and try again.'**
  String get errorNetwork;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again.'**
  String get errorServer;

  /// No description provided for @errorSession.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please log in again.'**
  String get errorSession;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorUnexpected;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find that. It may have been removed.'**
  String get errorNotFound;

  /// No description provided for @errorTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please wait a moment and try again.'**
  String get errorTooManyRequests;

  /// No description provided for @errorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The service is unavailable right now. Please try again shortly.'**
  String get errorUnavailable;

  /// No description provided for @pageNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Page not found'**
  String get pageNotFoundTitle;

  /// No description provided for @pageNotFoundBody.
  ///
  /// In en, this message translates to:
  /// **'This page does not exist or has been removed.'**
  String get pageNotFoundBody;

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get goHome;

  /// Translation of the Hindi brand tagline, shown under it.
  ///
  /// In en, this message translates to:
  /// **'Know the value. Compare the price. Buy better.'**
  String get taglineTranslation;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Log in with your mobile'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a 6-digit OTP to verify your number.'**
  String get loginSubtitle;

  /// No description provided for @mobileNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumberLabel;

  /// Placeholder showing the 5+5 digit grouping.
  ///
  /// In en, this message translates to:
  /// **'98765 43210'**
  String get mobileNumberHint;

  /// No description provided for @mobileNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit mobile number.'**
  String get mobileNumberInvalid;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtp;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get appLanguage;

  /// No description provided for @loginPrivacyNote.
  ///
  /// In en, this message translates to:
  /// **'Your number is only used to sign you in.'**
  String get loginPrivacyNote;

  /// No description provided for @otpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the OTP'**
  String get otpTitle;

  /// No description provided for @otpSentTo.
  ///
  /// In en, this message translates to:
  /// **'Sent to {phone}'**
  String otpSentTo(String phone);

  /// No description provided for @otpChangeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get otpChangeNumber;

  /// No description provided for @otpResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in {time}'**
  String otpResendIn(String time);

  /// No description provided for @otpResend.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get otpResend;

  /// No description provided for @otpResent.
  ///
  /// In en, this message translates to:
  /// **'A new OTP has been sent.'**
  String get otpResent;

  /// No description provided for @otpVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify & Continue'**
  String get otpVerify;

  /// No description provided for @otpInvalid.
  ///
  /// In en, this message translates to:
  /// **'The OTP is incorrect or has expired.'**
  String get otpInvalid;

  /// No description provided for @otpFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'One-time password'**
  String get otpFieldLabel;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Your business'**
  String get profileTitle;

  /// No description provided for @profileStep.
  ///
  /// In en, this message translates to:
  /// **'Step 1 of 2 · Helps us show prices from the markets you buy in.'**
  String get profileStep;

  /// No description provided for @businessTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Business type'**
  String get businessTypeLabel;

  /// No description provided for @stateLabel.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get stateLabel;

  /// No description provided for @districtLabel.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get districtLabel;

  /// No description provided for @selectPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectPlaceholder;

  /// No description provided for @selectStateFirst.
  ///
  /// In en, this message translates to:
  /// **'Select a state first'**
  String get selectStateFirst;

  /// No description provided for @preferredLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Preferred language'**
  String get preferredLanguageLabel;

  /// No description provided for @preferredLanguageHelper.
  ///
  /// In en, this message translates to:
  /// **'Alerts, WhatsApp messages and reports use this language.'**
  String get preferredLanguageHelper;

  /// No description provided for @districtsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load districts.'**
  String get districtsLoadError;

  /// No description provided for @continueAction.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueAction;

  /// No description provided for @selectCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Select Category'**
  String get selectCategoryTitle;

  /// No description provided for @selectCategorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your procurement categories to get started. You can add more later.'**
  String get selectCategorySubtitle;

  /// No description provided for @continueSelected.
  ///
  /// In en, this message translates to:
  /// **'Continue ({count} selected)'**
  String continueSelected(int count);

  /// No description provided for @categoryComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get categoryComingSoon;

  /// No description provided for @categoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories are available right now.'**
  String get categoriesEmpty;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navMarkets.
  ///
  /// In en, this message translates to:
  /// **'Markets'**
  String get navMarkets;

  /// No description provided for @navWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Watchlist'**
  String get navWatchlist;

  /// No description provided for @navOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Opportunities'**
  String get navOpportunities;

  /// No description provided for @navAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get navAlerts;

  /// No description provided for @navMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get navMore;

  /// No description provided for @priceUp.
  ///
  /// In en, this message translates to:
  /// **'Price up'**
  String get priceUp;

  /// No description provided for @priceDown.
  ///
  /// In en, this message translates to:
  /// **'Price down'**
  String get priceDown;

  /// No description provided for @priceFlat.
  ///
  /// In en, this message translates to:
  /// **'No change'**
  String get priceFlat;

  /// No description provided for @timeToday.
  ///
  /// In en, this message translates to:
  /// **'Today, {time}'**
  String timeToday(String time);

  /// No description provided for @timeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday, {time}'**
  String timeYesterday(String time);

  /// No description provided for @timeOnDate.
  ///
  /// In en, this message translates to:
  /// **'{date}, {time}'**
  String timeOnDate(String date, String time);

  /// No description provided for @updatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated {when}'**
  String updatedAt(String when);

  /// No description provided for @priceDataDelayed.
  ///
  /// In en, this message translates to:
  /// **'Market prices may be delayed — our data source is having trouble.'**
  String get priceDataDelayed;

  /// No description provided for @priceDataDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get priceDataDismiss;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good Morning,'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good Afternoon,'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good Evening,'**
  String get greetingEvening;

  /// No description provided for @homeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find the best buying opportunity for your business today.'**
  String get homeSubtitle;

  /// No description provided for @homeBuyingToday.
  ///
  /// In en, this message translates to:
  /// **'What are you buying today?'**
  String get homeBuyingToday;

  /// No description provided for @homeTopOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Top Opportunities'**
  String get homeTopOpportunities;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @homeMyWatchlist.
  ///
  /// In en, this message translates to:
  /// **'My Watchlist'**
  String get homeMyWatchlist;

  /// No description provided for @compareMarkets.
  ///
  /// In en, this message translates to:
  /// **'Compare Markets'**
  String get compareMarkets;

  /// No description provided for @alertsLabel.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alertsLabel;

  /// No description provided for @bestPriceIn.
  ///
  /// In en, this message translates to:
  /// **'Best price in {market}'**
  String bestPriceIn(String market);

  /// No description provided for @homeNoOpportunity.
  ///
  /// In en, this message translates to:
  /// **'No new opportunities right now.'**
  String get homeNoOpportunity;

  /// No description provided for @watchlistPriceNote.
  ///
  /// In en, this message translates to:
  /// **'Middle price of the markets in your state (all markets where your state has none).'**
  String get watchlistPriceNote;

  /// No description provided for @watchlistEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your watchlist is empty.'**
  String get watchlistEmpty;

  /// No description provided for @marketComparisonTitle.
  ///
  /// In en, this message translates to:
  /// **'Market Comparison'**
  String get marketComparisonTitle;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @commodityLabel.
  ///
  /// In en, this message translates to:
  /// **'Commodity'**
  String get commodityLabel;

  /// No description provided for @marketsLabel.
  ///
  /// In en, this message translates to:
  /// **'Markets'**
  String get marketsLabel;

  /// No description provided for @columnMarket.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get columnMarket;

  /// No description provided for @columnPricePer.
  ///
  /// In en, this message translates to:
  /// **'Price (₹/{unit})'**
  String columnPricePer(String unit);

  /// No description provided for @columnChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get columnChange;

  /// No description provided for @arrivals.
  ///
  /// In en, this message translates to:
  /// **'Arrivals {quantity}'**
  String arrivals(String quantity);

  /// No description provided for @bestMarket.
  ///
  /// In en, this message translates to:
  /// **'Best Market · {market}'**
  String bestMarket(String market);

  /// No description provided for @lowerThanYourMarket.
  ///
  /// In en, this message translates to:
  /// **'{amount} lower than {market} (your market)'**
  String lowerThanYourMarket(String amount, String market);

  /// No description provided for @comparisonAllStates.
  ///
  /// In en, this message translates to:
  /// **'All states: 100 cheapest'**
  String get comparisonAllStates;

  /// No description provided for @comparisonEmpty.
  ///
  /// In en, this message translates to:
  /// **'No prices for these markets yet.'**
  String get comparisonEmpty;

  /// No description provided for @browseByMandi.
  ///
  /// In en, this message translates to:
  /// **'Browse by mandi'**
  String get browseByMandi;

  /// No description provided for @browseByCommodity.
  ///
  /// In en, this message translates to:
  /// **'Browse by commodity'**
  String get browseByCommodity;

  /// No description provided for @mandiLabel.
  ///
  /// In en, this message translates to:
  /// **'Mandi'**
  String get mandiLabel;

  /// No description provided for @mandiPricesHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a state, district and mandi to see its latest prices.'**
  String get mandiPricesHint;

  /// No description provided for @mandiPricesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No recent prices at this mandi.'**
  String get mandiPricesEmpty;

  /// No description provided for @mandisEmpty.
  ///
  /// In en, this message translates to:
  /// **'No mandis in this district yet.'**
  String get mandisEmpty;

  /// No description provided for @priceDate.
  ///
  /// In en, this message translates to:
  /// **'Price date: {date}'**
  String priceDate(String date);

  /// No description provided for @priceTrendsTitle.
  ///
  /// In en, this message translates to:
  /// **'Price Trends'**
  String get priceTrendsTitle;

  /// No description provided for @createAlertAction.
  ///
  /// In en, this message translates to:
  /// **'Create alert'**
  String get createAlertAction;

  /// No description provided for @trendTitle.
  ///
  /// In en, this message translates to:
  /// **'{commodity} — {market} (₹/{unit})'**
  String trendTitle(String commodity, String market, String unit);

  /// No description provided for @statMin.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get statMin;

  /// No description provided for @statModal.
  ///
  /// In en, this message translates to:
  /// **'Modal'**
  String get statModal;

  /// No description provided for @statMax.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get statMax;

  /// No description provided for @relatedMarkets.
  ///
  /// In en, this message translates to:
  /// **'Related Markets'**
  String get relatedMarkets;

  /// No description provided for @trendCompareToday.
  ///
  /// In en, this message translates to:
  /// **'Compare with other markets today'**
  String get trendCompareToday;

  /// No description provided for @trendSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Today\'s price'**
  String get trendSummaryTitle;

  /// No description provided for @trendVsYesterday.
  ///
  /// In en, this message translates to:
  /// **'Since yesterday'**
  String get trendVsYesterday;

  /// No description provided for @trendVsWeek.
  ///
  /// In en, this message translates to:
  /// **'Since last week'**
  String get trendVsWeek;

  /// No description provided for @trendVsMonth.
  ///
  /// In en, this message translates to:
  /// **'Since last month'**
  String get trendVsMonth;

  /// No description provided for @trendLowest.
  ///
  /// In en, this message translates to:
  /// **'Lowest'**
  String get trendLowest;

  /// No description provided for @trendAverage.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get trendAverage;

  /// No description provided for @trendHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest'**
  String get trendHighest;

  /// No description provided for @trendBuyTitle.
  ///
  /// In en, this message translates to:
  /// **'Best time to buy'**
  String get trendBuyTitle;

  /// No description provided for @trendBuyLow.
  ///
  /// In en, this message translates to:
  /// **'Good time to buy: {percent}% below the recent average.'**
  String trendBuyLow(String percent);

  /// No description provided for @trendBuyHigh.
  ///
  /// In en, this message translates to:
  /// **'Pricey right now: {percent}% above the recent average. Buy only what you need.'**
  String trendBuyHigh(String percent);

  /// No description provided for @trendBuyFair.
  ///
  /// In en, this message translates to:
  /// **'A fair price, close to the recent average.'**
  String get trendBuyFair;

  /// No description provided for @trendBuyUnknown.
  ///
  /// In en, this message translates to:
  /// **'Not enough price history yet to say if it is a good time.'**
  String get trendBuyUnknown;

  /// No description provided for @trendBuyWeekday.
  ///
  /// In en, this message translates to:
  /// **'{day} is usually the cheapest day.'**
  String trendBuyWeekday(String day);

  /// No description provided for @trendTableTitle.
  ///
  /// In en, this message translates to:
  /// **'Daily prices'**
  String get trendTableTitle;

  /// No description provided for @columnDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get columnDate;

  /// No description provided for @trendRelatedProducts.
  ///
  /// In en, this message translates to:
  /// **'Related products'**
  String get trendRelatedProducts;

  /// No description provided for @trendAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Get told when the price drops'**
  String get trendAlertTitle;

  /// No description provided for @trendAlertBody.
  ///
  /// In en, this message translates to:
  /// **'Set an alert for {product} at {market} and we will notify you.'**
  String trendAlertBody(String product, String market);

  /// No description provided for @trendEstimateTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick cost estimate'**
  String get trendEstimateTitle;

  /// No description provided for @trendEstimateResult.
  ///
  /// In en, this message translates to:
  /// **'About {total} at {rate}'**
  String trendEstimateResult(String total, String rate);

  /// No description provided for @trendEstimateOpen.
  ///
  /// In en, this message translates to:
  /// **'Open Cost Estimator'**
  String get trendEstimateOpen;

  /// No description provided for @trendStaleNote.
  ///
  /// In en, this message translates to:
  /// **'This market has not reported lately. Last price: {price} on {date}.'**
  String trendStaleNote(String date, String price);

  /// No description provided for @trendsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No price history for this range. Try another market, product or range.'**
  String get trendsEmpty;

  /// No description provided for @trendProductLabel.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get trendProductLabel;

  /// No description provided for @trendMarketLabel.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get trendMarketLabel;

  /// No description provided for @trendUnlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock 90-day and 1-year trends'**
  String get trendUnlockTitle;

  /// No description provided for @trendUnlockBody.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to see 90-day and 1-year price history for the next 24 hours.'**
  String get trendUnlockBody;

  /// No description provided for @trendUnlockWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch ad'**
  String get trendUnlockWatch;

  /// No description provided for @trendUnlockFailed.
  ///
  /// In en, this message translates to:
  /// **'The ad was not completed, so the longer ranges stay locked.'**
  String get trendUnlockFailed;

  /// No description provided for @buyingOpportunityTitle.
  ///
  /// In en, this message translates to:
  /// **'Buying Opportunity'**
  String get buyingOpportunityTitle;

  /// No description provided for @editRequirement.
  ///
  /// In en, this message translates to:
  /// **'Edit requirement'**
  String get editRequirement;

  /// No description provided for @requirementLine.
  ///
  /// In en, this message translates to:
  /// **'Required quantity · {quantity} · Deliver to {place}'**
  String requirementLine(String quantity, String place);

  /// No description provided for @bestPriceBadge.
  ///
  /// In en, this message translates to:
  /// **'Best Price'**
  String get bestPriceBadge;

  /// No description provided for @potentialDifference.
  ///
  /// In en, this message translates to:
  /// **'Potential Difference'**
  String get potentialDifference;

  /// No description provided for @differenceCaption.
  ///
  /// In en, this message translates to:
  /// **'on {quantity} vs. buying in {market}'**
  String differenceCaption(String quantity, String market);

  /// No description provided for @howCalculated.
  ///
  /// In en, this message translates to:
  /// **'How we calculated this'**
  String get howCalculated;

  /// No description provided for @calculationLine.
  ///
  /// In en, this message translates to:
  /// **'({reference} − {best}) × {quantity} = {total}. Prices from other districts include transport and handling.'**
  String calculationLine(
    String reference,
    String best,
    String quantity,
    String total,
  );

  /// No description provided for @viewMarketPrices.
  ///
  /// In en, this message translates to:
  /// **'View prices at {market}'**
  String viewMarketPrices(String market);

  /// No description provided for @watchlistTitle.
  ///
  /// In en, this message translates to:
  /// **'My Watchlist'**
  String get watchlistTitle;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @addItem.
  ///
  /// In en, this message translates to:
  /// **'Add item'**
  String get addItem;

  /// No description provided for @sortLabel.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sortLabel;

  /// No description provided for @sortPriceLow.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get sortPriceLow;

  /// No description provided for @sortPriceHigh.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get sortPriceHigh;

  /// No description provided for @sortName.
  ///
  /// In en, this message translates to:
  /// **'Name: A to Z'**
  String get sortName;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sortNewest;

  /// No description provided for @sortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get sortOldest;

  /// No description provided for @sortAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get sortAdded;

  /// No description provided for @sortRise.
  ///
  /// In en, this message translates to:
  /// **'Biggest rise'**
  String get sortRise;

  /// No description provided for @sortFall.
  ///
  /// In en, this message translates to:
  /// **'Biggest fall'**
  String get sortFall;

  /// No description provided for @filterLatestDay.
  ///
  /// In en, this message translates to:
  /// **'Latest day only'**
  String get filterLatestDay;

  /// No description provided for @filterBelowMiddle.
  ///
  /// In en, this message translates to:
  /// **'Below middle price'**
  String get filterBelowMiddle;

  /// No description provided for @filterPerKg.
  ///
  /// In en, this message translates to:
  /// **'Per kg'**
  String get filterPerKg;

  /// No description provided for @filterPerQuintal.
  ///
  /// In en, this message translates to:
  /// **'Per quintal'**
  String get filterPerQuintal;

  /// No description provided for @searchItemsHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchItemsHint;

  /// No description provided for @sortNameReverse.
  ///
  /// In en, this message translates to:
  /// **'Name: Z to A'**
  String get sortNameReverse;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @alertBelow.
  ///
  /// In en, this message translates to:
  /// **'alert below {price}'**
  String alertBelow(String price);

  /// No description provided for @alertAbove.
  ///
  /// In en, this message translates to:
  /// **'alert above {price}'**
  String alertAbove(String price);

  /// No description provided for @alertsTitle.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alertsTitle;

  /// No description provided for @alertSettings.
  ///
  /// In en, this message translates to:
  /// **'Alert settings'**
  String get alertSettings;

  /// No description provided for @filterPriceSignals.
  ///
  /// In en, this message translates to:
  /// **'Price Signals'**
  String get filterPriceSignals;

  /// No description provided for @filterOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Opportunities'**
  String get filterOpportunities;

  /// No description provided for @kindSignal.
  ///
  /// In en, this message translates to:
  /// **'Price Signal'**
  String get kindSignal;

  /// No description provided for @kindOpportunity.
  ///
  /// In en, this message translates to:
  /// **'Opportunity'**
  String get kindOpportunity;

  /// No description provided for @kindSpike.
  ///
  /// In en, this message translates to:
  /// **'Price Spike'**
  String get kindSpike;

  /// No description provided for @sentOnWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Sent on WhatsApp'**
  String get sentOnWhatsApp;

  /// No description provided for @sentAsPush.
  ///
  /// In en, this message translates to:
  /// **'Push notification'**
  String get sentAsPush;

  /// No description provided for @viewOpportunity.
  ///
  /// In en, this message translates to:
  /// **'View Opportunity'**
  String get viewOpportunity;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @alertsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No alerts yet.'**
  String get alertsEmpty;

  /// No description provided for @createAlertTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Alert'**
  String get createAlertTitle;

  /// No description provided for @productLabel.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get productLabel;

  /// No description provided for @marketLabel.
  ///
  /// In en, this message translates to:
  /// **'Market'**
  String get marketLabel;

  /// No description provided for @reportDownloadedNotice.
  ///
  /// In en, this message translates to:
  /// **'Report downloaded'**
  String get reportDownloadedNotice;

  /// No description provided for @estimateMarketLabel.
  ///
  /// In en, this message translates to:
  /// **'Price at market'**
  String get estimateMarketLabel;

  /// No description provided for @estimateCheapestMarket.
  ///
  /// In en, this message translates to:
  /// **'Cheapest market'**
  String get estimateCheapestMarket;

  /// No description provided for @notifyWhen.
  ///
  /// In en, this message translates to:
  /// **'Notify me when price'**
  String get notifyWhen;

  /// No description provided for @conditionBelow.
  ///
  /// In en, this message translates to:
  /// **'Drops below'**
  String get conditionBelow;

  /// No description provided for @conditionAbove.
  ///
  /// In en, this message translates to:
  /// **'Rises above'**
  String get conditionAbove;

  /// No description provided for @conditionPercent.
  ///
  /// In en, this message translates to:
  /// **'Changes by %'**
  String get conditionPercent;

  /// No description provided for @priceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceLabel;

  /// No description provided for @changeLabel.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeLabel;

  /// No description provided for @currentPriceIn.
  ///
  /// In en, this message translates to:
  /// **'Current price in {market}: {price}'**
  String currentPriceIn(String market, String price);

  /// No description provided for @sendVia.
  ///
  /// In en, this message translates to:
  /// **'Send alert via'**
  String get sendVia;

  /// No description provided for @pushNotification.
  ///
  /// In en, this message translates to:
  /// **'Push notification'**
  String get pushNotification;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @whatsappTarget.
  ///
  /// In en, this message translates to:
  /// **'{phone} · in {language}'**
  String whatsappTarget(String phone, String language);

  /// No description provided for @saveAlert.
  ///
  /// In en, this message translates to:
  /// **'Save Alert'**
  String get saveAlert;

  /// No description provided for @alertSaved.
  ///
  /// In en, this message translates to:
  /// **'Alert saved.'**
  String get alertSaved;

  /// No description provided for @costEstimatorTitle.
  ///
  /// In en, this message translates to:
  /// **'Cost Estimator'**
  String get costEstimatorTitle;

  /// No description provided for @materialLabel.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get materialLabel;

  /// No description provided for @quantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantityLabel;

  /// No description provided for @unitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get unitLabel;

  /// No description provided for @deliverToLabel.
  ///
  /// In en, this message translates to:
  /// **'Deliver to'**
  String get deliverToLabel;

  /// No description provided for @estimatedCost.
  ///
  /// In en, this message translates to:
  /// **'Estimated cost'**
  String get estimatedCost;

  /// No description provided for @estimateCaption.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit} × {price} (lowest benchmark, {source})'**
  String estimateCaption(
    String quantity,
    String unit,
    String price,
    String source,
  );

  /// No description provided for @estimateSavings.
  ///
  /// In en, this message translates to:
  /// **'Saves {amount} vs. district average {average}. Freight, handling and GST not included.'**
  String estimateSavings(String amount, String average);

  /// No description provided for @columnSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get columnSource;

  /// No description provided for @columnRupeePer.
  ///
  /// In en, this message translates to:
  /// **'₹/{unit}'**
  String columnRupeePer(String unit);

  /// No description provided for @saveEstimate.
  ///
  /// In en, this message translates to:
  /// **'Save Estimate'**
  String get saveEstimate;

  /// No description provided for @estimateSaved.
  ///
  /// In en, this message translates to:
  /// **'Estimate saved.'**
  String get estimateSaved;

  /// No description provided for @estimatePrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity to see the estimated cost.'**
  String get estimatePrompt;

  /// No description provided for @reportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reportsTitle;

  /// No description provided for @thisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week · {range}'**
  String thisWeek(String range);

  /// No description provided for @potentialSavingsFound.
  ///
  /// In en, this message translates to:
  /// **'{amount} potential savings found'**
  String potentialSavingsFound(String amount);

  /// No description provided for @weekStats.
  ///
  /// In en, this message translates to:
  /// **'{items} watchlist items · {alerts} alerts · {opportunities} opportunities'**
  String weekStats(String items, String alerts, String opportunities);

  /// No description provided for @downloadPdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF ({language})'**
  String downloadPdf(String language);

  /// No description provided for @weeklySummaries.
  ///
  /// In en, this message translates to:
  /// **'Weekly summaries'**
  String get weeklySummaries;

  /// No description provided for @summaryTitle.
  ///
  /// In en, this message translates to:
  /// **'{range} summary'**
  String summaryTitle(String range);

  /// No description provided for @summaryMeta.
  ///
  /// In en, this message translates to:
  /// **'PDF · {language} · {pages} pages'**
  String summaryMeta(String language, String pages);

  /// No description provided for @exportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Exports'**
  String get exportsTitle;

  /// No description provided for @proBadge.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get proBadge;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @reportsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reports yet.'**
  String get reportsEmpty;

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// No description provided for @molbhavPro.
  ///
  /// In en, this message translates to:
  /// **'MolBhav Pro'**
  String get molbhavPro;

  /// No description provided for @proSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Advanced alerts, exports, 1-year history'**
  String get proSubtitle;

  /// No description provided for @pricePerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price}/mo'**
  String pricePerMonth(String price);

  /// No description provided for @myCategories.
  ///
  /// In en, this message translates to:
  /// **'My categories'**
  String get myCategories;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotifications;

  /// No description provided for @whatsappAlerts.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp alerts'**
  String get whatsappAlerts;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & support'**
  String get helpSupport;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @placeLine.
  ///
  /// In en, this message translates to:
  /// **'{district}, {state}'**
  String placeLine(String district, String state);

  /// No description provided for @choosePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your plan'**
  String get choosePlanTitle;

  /// No description provided for @currentPlan.
  ///
  /// In en, this message translates to:
  /// **'Current plan'**
  String get currentPlan;

  /// No description provided for @perMonth.
  ///
  /// In en, this message translates to:
  /// **'/ month'**
  String get perMonth;

  /// No description provided for @perYear.
  ///
  /// In en, this message translates to:
  /// **'/ year'**
  String get perYear;

  /// No description provided for @upgradeTo.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to {plan}'**
  String upgradeTo(String plan);

  /// No description provided for @cancelAnytime.
  ///
  /// In en, this message translates to:
  /// **'Cancel anytime. Prices include GST.'**
  String get cancelAnytime;

  /// No description provided for @freightLabel.
  ///
  /// In en, this message translates to:
  /// **'Freight (₹ per {unit})'**
  String freightLabel(String unit);

  /// No description provided for @handlingLabel.
  ///
  /// In en, this message translates to:
  /// **'Loading & handling (₹, total)'**
  String get handlingLabel;

  /// No description provided for @landedOptionalHelper.
  ///
  /// In en, this message translates to:
  /// **'Optional. Worked out on this phone and not saved with the estimate.'**
  String get landedOptionalHelper;

  /// No description provided for @landedCostTitle.
  ///
  /// In en, this message translates to:
  /// **'Landed cost (delivered)'**
  String get landedCostTitle;

  /// No description provided for @landedBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Goods {goods} + freight {freight} + handling {handling}'**
  String landedBreakdown(String goods, String freight, String handling);

  /// No description provided for @suppliersTitle.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get suppliersTitle;

  /// No description provided for @suppliersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Regional suppliers and hubs, with a call button'**
  String get suppliersSubtitle;

  /// No description provided for @suppliersSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search suppliers by name'**
  String get suppliersSearchHint;

  /// No description provided for @suppliersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No suppliers found.'**
  String get suppliersEmpty;

  /// No description provided for @supplierCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get supplierCall;

  /// No description provided for @supplierCallFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the phone app.'**
  String get supplierCallFailed;

  /// No description provided for @permissionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow permissions'**
  String get permissionsTitle;

  /// No description provided for @permissionsIntro.
  ///
  /// In en, this message translates to:
  /// **'MolBhav works best with these two permissions. Your phone will ask for each.'**
  String get permissionsIntro;

  /// No description provided for @permissionsIntroNotifications.
  ///
  /// In en, this message translates to:
  /// **'MolBhav works best with notifications on. Your phone will ask you.'**
  String get permissionsIntroNotifications;

  /// No description provided for @permissionsNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get permissionsNotificationsTitle;

  /// No description provided for @permissionsNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'Price alerts and buying opportunities, when they happen.'**
  String get permissionsNotificationsBody;

  /// No description provided for @permissionsLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get permissionsLocationTitle;

  /// No description provided for @permissionsLocationBody.
  ///
  /// In en, this message translates to:
  /// **'Shows the weather for your area. Only an approximate position is used.'**
  String get permissionsLocationBody;

  /// No description provided for @permissionsAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get permissionsAllow;

  /// No description provided for @permissionsNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get permissionsNotNow;

  /// No description provided for @permissionsChangeLater.
  ///
  /// In en, this message translates to:
  /// **'You can change this any time in your phone\'s settings.'**
  String get permissionsChangeLater;

  /// No description provided for @adminMarketsAddAll.
  ///
  /// In en, this message translates to:
  /// **'Add every market from the feed'**
  String get adminMarketsAddAll;

  /// No description provided for @adminMarketsAddAllHint.
  ///
  /// In en, this message translates to:
  /// **'Or add all states and markets in one go. States the catalog does not have are created.'**
  String get adminMarketsAddAllHint;

  /// No description provided for @adminMarketsAddAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Add every market?'**
  String get adminMarketsAddAllTitle;

  /// No description provided for @adminMarketsAddAllBody.
  ///
  /// In en, this message translates to:
  /// **'Every state and market from the last full pull is added to the catalog, which can be over a thousand markets. What is already there is left alone. This takes a little while.'**
  String get adminMarketsAddAllBody;

  /// No description provided for @adminMarketsAddAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Add all'**
  String get adminMarketsAddAllConfirm;

  /// No description provided for @adminMarketsAllDone.
  ///
  /// In en, this message translates to:
  /// **'{markets} markets and {states} states added'**
  String adminMarketsAllDone(int markets, int states);

  /// No description provided for @adminMarketsAllDetail.
  ///
  /// In en, this message translates to:
  /// **'{already} were already there, {other} could not be added (no district or an invalid name).'**
  String adminMarketsAllDetail(int already, int other);

  /// No description provided for @forgotPasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPasswordAction;

  /// No description provided for @forgotPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot password'**
  String get forgotPasswordTitle;

  /// No description provided for @forgotPasswordIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number. We will send a code to it.'**
  String get forgotPasswordIntro;

  /// No description provided for @forgotPasswordSent.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to {number} and choose a new password.'**
  String forgotPasswordSent(String number);

  /// No description provided for @forgotPasswordSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get forgotPasswordSendCode;

  /// No description provided for @forgotPasswordCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get forgotPasswordCode;

  /// No description provided for @forgotPasswordCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the code.'**
  String get forgotPasswordCodeRequired;

  /// No description provided for @forgotPasswordReset.
  ///
  /// In en, this message translates to:
  /// **'Set new password'**
  String get forgotPasswordReset;

  /// No description provided for @forgotPasswordResend.
  ///
  /// In en, this message translates to:
  /// **'Send the code again'**
  String get forgotPasswordResend;

  /// No description provided for @forgotPasswordChangeNumber.
  ///
  /// In en, this message translates to:
  /// **'Use a different number'**
  String get forgotPasswordChangeNumber;

  /// No description provided for @copyAction.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyAction;

  /// No description provided for @doneAction.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get doneAction;

  /// No description provided for @adminUserResetPasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get adminUserResetPasswordAction;

  /// No description provided for @adminUserResetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset this user\'s password?'**
  String get adminUserResetPasswordTitle;

  /// No description provided for @adminUserResetPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'A new random password is created and the old one stops working. You will see it once. Pass it on to the user and ask them to change it.'**
  String get adminUserResetPasswordBody;

  /// No description provided for @adminUserResetPasswordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get adminUserResetPasswordConfirm;

  /// No description provided for @adminUserResetPasswordDone.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get adminUserResetPasswordDone;

  /// No description provided for @adminUserResetPasswordShownOnce.
  ///
  /// In en, this message translates to:
  /// **'Shown only once. Share it with the user in person or by phone.'**
  String get adminUserResetPasswordShownOnce;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove your account and data'**
  String get deleteAccountSubtitle;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account, profile, watchlist, alerts, reports and support messages. It cannot be undone.'**
  String get deleteAccountWarning;

  /// No description provided for @deleteAccountConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountConfirmTitle;

  /// No description provided for @deleteAccountConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Your data will be removed for good. This cannot be undone.'**
  String get deleteAccountConfirmBody;

  /// No description provided for @deleteAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccountAction;

  /// No description provided for @deleteAccountDone.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get deleteAccountDone;

  /// No description provided for @adminFeatureSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Paid plans'**
  String get adminFeatureSubscriptions;

  /// No description provided for @adminFeatureSubscriptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Subscription and plan screens, and checkout'**
  String get adminFeatureSubscriptionsHint;

  /// No description provided for @notificationView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get notificationView;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePasswordTitle;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password for signing in'**
  String get changePasswordSubtitle;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPasswordLabel;

  /// No description provided for @currentPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password.'**
  String get currentPasswordRequired;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPasswordLabel;

  /// No description provided for @passwordsDontMatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match.'**
  String get passwordsDontMatch;

  /// No description provided for @passwordSameAsCurrent.
  ///
  /// In en, this message translates to:
  /// **'Choose a password different from the current one.'**
  String get passwordSameAsCurrent;

  /// No description provided for @changePasswordAction.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get changePasswordAction;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Please sign in again.'**
  String get passwordChanged;

  /// No description provided for @landedPerUnit.
  ///
  /// In en, this message translates to:
  /// **'{amount} per {unit} delivered'**
  String landedPerUnit(String amount, String unit);

  /// No description provided for @yourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourNameLabel;

  /// No description provided for @yourNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Ramesh Patil'**
  String get yourNameHint;

  /// No description provided for @nameErrorLength.
  ///
  /// In en, this message translates to:
  /// **'Enter 2–60 characters.'**
  String get nameErrorLength;

  /// No description provided for @nameErrorCharacters.
  ///
  /// In en, this message translates to:
  /// **'Use letters, spaces and . \' - only.'**
  String get nameErrorCharacters;

  /// No description provided for @addYourName.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get addYourName;

  /// No description provided for @addToWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Add to watchlist'**
  String get addToWatchlist;

  /// No description provided for @addToWatchlistTitle.
  ///
  /// In en, this message translates to:
  /// **'Add to watchlist'**
  String get addToWatchlistTitle;

  /// No description provided for @removeFromWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Remove from watchlist'**
  String get removeFromWatchlist;

  /// No description provided for @addedToWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Added to watchlist.'**
  String get addedToWatchlist;

  /// No description provided for @alreadyInWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Already in watchlist.'**
  String get alreadyInWatchlist;

  /// No description provided for @removedFromWatchlist.
  ///
  /// In en, this message translates to:
  /// **'{name} removed from watchlist.'**
  String removedFromWatchlist(String name);

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @searchWatchlistHint.
  ///
  /// In en, this message translates to:
  /// **'Search your watchlist'**
  String get searchWatchlistHint;

  /// No description provided for @searchProductsHint.
  ///
  /// In en, this message translates to:
  /// **'Search products'**
  String get searchProductsHint;

  /// No description provided for @noMatches.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches your search.'**
  String get noMatches;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @allVarieties.
  ///
  /// In en, this message translates to:
  /// **'All varieties'**
  String get allVarieties;

  /// No description provided for @quickCostEstimate.
  ///
  /// In en, this message translates to:
  /// **'Cost Estimate'**
  String get quickCostEstimate;

  /// No description provided for @estimateSavedLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get estimateSavedLabel;

  /// No description provided for @unitLockedHelper.
  ///
  /// In en, this message translates to:
  /// **'Prices are quoted in this unit.'**
  String get unitLockedHelper;

  /// No description provided for @anyDistrict.
  ///
  /// In en, this message translates to:
  /// **'Any district'**
  String get anyDistrict;

  /// No description provided for @estimateNoPrices.
  ///
  /// In en, this message translates to:
  /// **'No recent prices for this material here. Try another district or material.'**
  String get estimateNoPrices;

  /// No description provided for @estimateSavingsVsAverage.
  ///
  /// In en, this message translates to:
  /// **'Saves {amount} vs. the average of compared locations ({average}). Includes applicable charges.'**
  String estimateSavingsVsAverage(String amount, String average);

  /// No description provided for @savedEstimates.
  ///
  /// In en, this message translates to:
  /// **'Saved estimates'**
  String get savedEstimates;

  /// No description provided for @savedEstimatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved estimates yet.'**
  String get savedEstimatesEmpty;

  /// No description provided for @deleteEstimate.
  ///
  /// In en, this message translates to:
  /// **'Delete estimate'**
  String get deleteEstimate;

  /// No description provided for @generateReport.
  ///
  /// In en, this message translates to:
  /// **'Generate a report'**
  String get generateReport;

  /// No description provided for @reportTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Report type'**
  String get reportTypeLabel;

  /// No description provided for @reportWeeklySummaryPdf.
  ///
  /// In en, this message translates to:
  /// **'Weekly summary (PDF)'**
  String get reportWeeklySummaryPdf;

  /// No description provided for @reportPriceHistoryCsv.
  ///
  /// In en, this message translates to:
  /// **'Price history (CSV)'**
  String get reportPriceHistoryCsv;

  /// No description provided for @reportWeeklySummary.
  ///
  /// In en, this message translates to:
  /// **'Weekly summary'**
  String get reportWeeklySummary;

  /// No description provided for @reportPriceHistory.
  ///
  /// In en, this message translates to:
  /// **'Price history'**
  String get reportPriceHistory;

  /// No description provided for @reportPeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Period'**
  String get reportPeriodLabel;

  /// No description provided for @lastDays.
  ///
  /// In en, this message translates to:
  /// **'Last {days} days'**
  String lastDays(int days);

  /// No description provided for @customRange.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get customRange;

  /// No description provided for @reportLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'Report language'**
  String get reportLanguageLabel;

  /// No description provided for @generate.
  ///
  /// In en, this message translates to:
  /// **'Generate'**
  String get generate;

  /// No description provided for @reportGenerating.
  ///
  /// In en, this message translates to:
  /// **'Generating…'**
  String get reportGenerating;

  /// No description provided for @reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get reportFailed;

  /// No description provided for @reportReady.
  ///
  /// In en, this message translates to:
  /// **'Your report is ready. Tap it to download.'**
  String get reportReady;

  /// No description provided for @reportNeedsPro.
  ///
  /// In en, this message translates to:
  /// **'Price history exports need MolBhav Pro.'**
  String get reportNeedsPro;

  /// No description provided for @yourReports.
  ///
  /// In en, this message translates to:
  /// **'Your reports'**
  String get yourReports;

  /// No description provided for @optionalAllMandis.
  ///
  /// In en, this message translates to:
  /// **'All mandis (optional)'**
  String get optionalAllMandis;

  /// No description provided for @allMandis.
  ///
  /// In en, this message translates to:
  /// **'All mandis'**
  String get allMandis;

  /// No description provided for @csvProNote.
  ///
  /// In en, this message translates to:
  /// **'Daily prices for one product, ready for Excel.'**
  String get csvProNote;

  /// No description provided for @fileSavedNoViewer.
  ///
  /// In en, this message translates to:
  /// **'Saved {name}, but no app here can open it.'**
  String fileSavedNoViewer(String name);

  /// No description provided for @alertRose.
  ///
  /// In en, this message translates to:
  /// **'{product} rose {percent}%'**
  String alertRose(String product, String percent);

  /// No description provided for @alertDropped.
  ///
  /// In en, this message translates to:
  /// **'{product} dropped {percent}%'**
  String alertDropped(String product, String percent);

  /// No description provided for @alertRoseIn.
  ///
  /// In en, this message translates to:
  /// **'{product} rose {percent}% in {market}'**
  String alertRoseIn(String product, String percent, String market);

  /// No description provided for @alertDroppedIn.
  ///
  /// In en, this message translates to:
  /// **'{product} dropped {percent}% in {market}'**
  String alertDroppedIn(String product, String percent, String market);

  /// No description provided for @alertPreviousPrice.
  ///
  /// In en, this message translates to:
  /// **'Previous: {price}'**
  String alertPreviousPrice(String price);

  /// No description provided for @alertCurrentPrice.
  ///
  /// In en, this message translates to:
  /// **'Current: {price}'**
  String alertCurrentPrice(String price);

  /// No description provided for @showAllStates.
  ///
  /// In en, this message translates to:
  /// **'Show mandis from all states'**
  String get showAllStates;

  /// No description provided for @reportRequestedAt.
  ///
  /// In en, this message translates to:
  /// **'Requested {dateTime}'**
  String reportRequestedAt(String dateTime);

  /// No description provided for @reportGeneratedAt.
  ///
  /// In en, this message translates to:
  /// **'Generated {dateTime}'**
  String reportGeneratedAt(String dateTime);

  /// No description provided for @reportNotDownloadedYet.
  ///
  /// In en, this message translates to:
  /// **'Not downloaded yet'**
  String get reportNotDownloadedYet;

  /// No description provided for @reportDownloadedAt.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {dateTime}'**
  String reportDownloadedAt(String dateTime);

  /// No description provided for @reportReadyLabel.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get reportReadyLabel;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @contactWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp us'**
  String get contactWhatsApp;

  /// No description provided for @contactCall.
  ///
  /// In en, this message translates to:
  /// **'Call us'**
  String get contactCall;

  /// No description provided for @contactEmail.
  ///
  /// In en, this message translates to:
  /// **'Email us'**
  String get contactEmail;

  /// No description provided for @cannotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'No app on this device can open that.'**
  String get cannotOpenLink;

  /// No description provided for @supportWhatsAppPrefill.
  ///
  /// In en, this message translates to:
  /// **'Hello MolBhav, I need help with'**
  String get supportWhatsAppPrefill;

  /// No description provided for @supportEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'MolBhav support request'**
  String get supportEmailSubject;

  /// No description provided for @supportEmailIntro.
  ///
  /// In en, this message translates to:
  /// **'Please describe what you need help with:'**
  String get supportEmailIntro;

  /// No description provided for @appVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'App version'**
  String get appVersionLabel;

  /// No description provided for @accountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountLabel;

  /// No description provided for @faqTitle.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get faqTitle;

  /// No description provided for @faqEmpty.
  ///
  /// In en, this message translates to:
  /// **'No questions are available right now.'**
  String get faqEmpty;

  /// No description provided for @raiseTicket.
  ///
  /// In en, this message translates to:
  /// **'Raise a ticket'**
  String get raiseTicket;

  /// No description provided for @myTickets.
  ///
  /// In en, this message translates to:
  /// **'My tickets'**
  String get myTickets;

  /// No description provided for @ticketsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have not raised a ticket yet.'**
  String get ticketsEmpty;

  /// No description provided for @ticketTitle.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get ticketTitle;

  /// No description provided for @ticketRaised.
  ///
  /// In en, this message translates to:
  /// **'Ticket raised. We will reply here.'**
  String get ticketRaised;

  /// No description provided for @submitTicket.
  ///
  /// In en, this message translates to:
  /// **'Submit ticket'**
  String get submitTicket;

  /// No description provided for @ticketCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'What is it about?'**
  String get ticketCategoryLabel;

  /// No description provided for @ticketCategoryAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get ticketCategoryAccount;

  /// No description provided for @ticketCategoryPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get ticketCategoryPayment;

  /// No description provided for @ticketCategoryData.
  ///
  /// In en, this message translates to:
  /// **'Prices & data'**
  String get ticketCategoryData;

  /// No description provided for @ticketCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get ticketCategoryOther;

  /// No description provided for @ticketCategorySuggestion.
  ///
  /// In en, this message translates to:
  /// **'Suggestion'**
  String get ticketCategorySuggestion;

  /// No description provided for @suggestionBox.
  ///
  /// In en, this message translates to:
  /// **'Suggestion Box'**
  String get suggestionBox;

  /// No description provided for @suggestionBoxSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us what would make MolBhav better'**
  String get suggestionBoxSubtitle;

  /// No description provided for @suggestionIntro.
  ///
  /// In en, this message translates to:
  /// **'Share an idea or a missing feature. We read every one, and any reply appears in your tickets.'**
  String get suggestionIntro;

  /// No description provided for @suggestionSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'Add onion prices for my market'**
  String get suggestionSubjectHint;

  /// No description provided for @suggestionMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Describe your idea and how it would help you.'**
  String get suggestionMessageHint;

  /// No description provided for @sendSuggestion.
  ///
  /// In en, this message translates to:
  /// **'Send suggestion'**
  String get sendSuggestion;

  /// No description provided for @suggestionSent.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your suggestion was sent.'**
  String get suggestionSent;

  /// No description provided for @mySuggestions.
  ///
  /// In en, this message translates to:
  /// **'My suggestions'**
  String get mySuggestions;

  /// No description provided for @ticketSubjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get ticketSubjectLabel;

  /// No description provided for @ticketSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'Onion price for APMC Pune looks wrong'**
  String get ticketSubjectHint;

  /// No description provided for @ticketSubjectHelper.
  ///
  /// In en, this message translates to:
  /// **'At least {count} characters.'**
  String ticketSubjectHelper(int count);

  /// No description provided for @ticketMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get ticketMessageLabel;

  /// No description provided for @ticketMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened, and what you expected instead.'**
  String get ticketMessageHint;

  /// No description provided for @ticketStatusOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get ticketStatusOpen;

  /// No description provided for @ticketStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get ticketStatusInProgress;

  /// No description provided for @ticketStatusResolved.
  ///
  /// In en, this message translates to:
  /// **'Resolved'**
  String get ticketStatusResolved;

  /// No description provided for @ticketStatusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get ticketStatusClosed;

  /// No description provided for @ticketUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated {dateTime}'**
  String ticketUpdatedAt(String dateTime);

  /// No description provided for @ticketAuthorYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get ticketAuthorYou;

  /// No description provided for @ticketAuthorSupport.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get ticketAuthorSupport;

  /// No description provided for @ticketReplyHint.
  ///
  /// In en, this message translates to:
  /// **'Write a reply'**
  String get ticketReplyHint;

  /// No description provided for @sendReply.
  ///
  /// In en, this message translates to:
  /// **'Send reply'**
  String get sendReply;

  /// No description provided for @ticketClosedNotice.
  ///
  /// In en, this message translates to:
  /// **'This ticket is closed. Raise a new one if you still need help.'**
  String get ticketClosedNotice;

  /// No description provided for @sharePrice.
  ///
  /// In en, this message translates to:
  /// **'Share price'**
  String get sharePrice;

  /// No description provided for @shareModalLabel.
  ///
  /// In en, this message translates to:
  /// **'Modal price'**
  String get shareModalLabel;

  /// No description provided for @shareModalLine.
  ///
  /// In en, this message translates to:
  /// **'Modal: {price}'**
  String shareModalLine(String price);

  /// No description provided for @sharePriceHeadline.
  ///
  /// In en, this message translates to:
  /// **'{product} at {market}'**
  String sharePriceHeadline(String product, String market);

  /// No description provided for @shareRange.
  ///
  /// In en, this message translates to:
  /// **'Range: {min} – {max}'**
  String shareRange(String min, String max);

  /// No description provided for @sourceLine.
  ///
  /// In en, this message translates to:
  /// **'Source: {source}'**
  String sourceLine(String source);

  /// No description provided for @shareImageSaved.
  ///
  /// In en, this message translates to:
  /// **'Price card saved to your downloads.'**
  String get shareImageSaved;

  /// No description provided for @fromLink.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get fromLink;

  /// No description provided for @inviteFriend.
  ///
  /// In en, this message translates to:
  /// **'Invite a friend'**
  String get inviteFriend;

  /// No description provided for @inviteFriendSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share MolBhav with other buyers'**
  String get inviteFriendSubtitle;

  /// No description provided for @inviteMessage.
  ///
  /// In en, this message translates to:
  /// **'I use MolBhav to check daily mandi and material prices before I buy. Try it:'**
  String get inviteMessage;

  /// No description provided for @myRulesAction.
  ///
  /// In en, this message translates to:
  /// **'My Rules'**
  String get myRulesAction;

  /// No description provided for @alertRulesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Alert Rules'**
  String get alertRulesTitle;

  /// No description provided for @alertRulesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No alert rules yet. Tap “Create alert” to add one.'**
  String get alertRulesEmpty;

  /// No description provided for @alertRuleDeleted.
  ///
  /// In en, this message translates to:
  /// **'Alert rule deleted.'**
  String get alertRuleDeleted;

  /// No description provided for @alertRuleActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get alertRuleActiveLabel;

  /// No description provided for @alertRuleInactiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get alertRuleInactiveLabel;

  /// No description provided for @alertRuleConditionBelow.
  ///
  /// In en, this message translates to:
  /// **'Price below {price}'**
  String alertRuleConditionBelow(String price);

  /// No description provided for @alertRuleConditionAbove.
  ///
  /// In en, this message translates to:
  /// **'Price above {price}'**
  String alertRuleConditionAbove(String price);

  /// No description provided for @alertRuleConditionDrop.
  ///
  /// In en, this message translates to:
  /// **'Drops by {percent}%'**
  String alertRuleConditionDrop(String percent);

  /// No description provided for @alertRuleConditionSpike.
  ///
  /// In en, this message translates to:
  /// **'Spikes by {percent}%'**
  String alertRuleConditionSpike(String percent);

  /// No description provided for @alertRulesEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Alert Rule'**
  String get alertRulesEditTitle;

  /// No description provided for @alertRulesThresholdPercentLabel.
  ///
  /// In en, this message translates to:
  /// **'Threshold (%)'**
  String get alertRulesThresholdPercentLabel;

  /// No description provided for @alertRulesThresholdPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Threshold (₹/{unit})'**
  String alertRulesThresholdPriceLabel(String unit);

  /// No description provided for @alertRulesActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get alertRulesActiveLabel;

  /// No description provided for @alertRulesCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get alertRulesCancel;

  /// No description provided for @alertRulesSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get alertRulesSave;

  /// No description provided for @changeNumberAction.
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get changeNumberAction;

  /// No description provided for @resendOtpIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in {seconds}s'**
  String resendOtpIn(int seconds);

  /// No description provided for @resendOtpAction.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtpAction;

  /// No description provided for @otpAutoFillHint.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP sent to {phone}'**
  String otpAutoFillHint(String phone);

  /// No description provided for @notificationSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notification Settings'**
  String get notificationSettingsTitle;

  /// No description provided for @pushNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pushNotificationsLabel;

  /// No description provided for @alertPushLabel.
  ///
  /// In en, this message translates to:
  /// **'Price alert push'**
  String get alertPushLabel;

  /// No description provided for @priceUpdatePushLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily price update push'**
  String get priceUpdatePushLabel;

  /// No description provided for @whatsappNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp notifications'**
  String get whatsappNotificationsLabel;

  /// No description provided for @alertWhatsappLabel.
  ///
  /// In en, this message translates to:
  /// **'Price alert on WhatsApp'**
  String get alertWhatsappLabel;

  /// No description provided for @notificationSettingsAction.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get notificationSettingsAction;

  /// No description provided for @monthlyBilling.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthlyBilling;

  /// No description provided for @yearlyBillingPlain.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get yearlyBillingPlain;

  /// No description provided for @yearlyBilling.
  ///
  /// In en, this message translates to:
  /// **'Yearly (Save {percent}%)'**
  String yearlyBilling(int percent);

  /// No description provided for @upgradeToPro.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro'**
  String get upgradeToPro;

  /// No description provided for @renewPro.
  ///
  /// In en, this message translates to:
  /// **'Renew Pro'**
  String get renewPro;

  /// No description provided for @mySubscription.
  ///
  /// In en, this message translates to:
  /// **'My Subscription'**
  String get mySubscription;

  /// No description provided for @subscriptionActive.
  ///
  /// In en, this message translates to:
  /// **'Active — renews {date}'**
  String subscriptionActive(String date);

  /// No description provided for @subscriptionExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get subscriptionExpired;

  /// No description provided for @subscriptionCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get subscriptionCancelled;

  /// No description provided for @subscriptionPending.
  ///
  /// In en, this message translates to:
  /// **'Payment pending'**
  String get subscriptionPending;

  /// No description provided for @subscriptionFree.
  ///
  /// In en, this message translates to:
  /// **'Free Plan'**
  String get subscriptionFree;

  /// No description provided for @cancelSubscription.
  ///
  /// In en, this message translates to:
  /// **'Cancel Subscription'**
  String get cancelSubscription;

  /// No description provided for @cancelSubscriptionConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel your Pro subscription? Pro features stop right away and the rest of the period is not refunded.'**
  String get cancelSubscriptionConfirm;

  /// No description provided for @keepSubscription.
  ///
  /// In en, this message translates to:
  /// **'Keep Pro'**
  String get keepSubscription;

  /// No description provided for @checkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkoutTitle;

  /// No description provided for @summaryPlan.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get summaryPlan;

  /// No description provided for @summaryDiscount.
  ///
  /// In en, this message translates to:
  /// **'Coupon discount'**
  String get summaryDiscount;

  /// No description provided for @summaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get summaryTotal;

  /// No description provided for @couponCode.
  ///
  /// In en, this message translates to:
  /// **'Coupon Code'**
  String get couponCode;

  /// No description provided for @couponApplied.
  ///
  /// In en, this message translates to:
  /// **'Coupon applied! You save {amount}'**
  String couponApplied(String amount);

  /// No description provided for @couponInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid or expired coupon'**
  String get couponInvalid;

  /// No description provided for @proceedToPay.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String proceedToPay(String amount);

  /// No description provided for @confirmingPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirming payment…'**
  String get confirmingPayment;

  /// No description provided for @paymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful!'**
  String get paymentSuccess;

  /// No description provided for @paymentSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'You are now a Pro subscriber. Enjoy all premium features.'**
  String get paymentSuccessMessage;

  /// No description provided for @exploreProFeatures.
  ///
  /// In en, this message translates to:
  /// **'Explore Pro Features'**
  String get exploreProFeatures;

  /// No description provided for @paymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment Failed'**
  String get paymentFailed;

  /// No description provided for @paymentsMobileOnly.
  ///
  /// In en, this message translates to:
  /// **'Payments are available in the mobile app'**
  String get paymentsMobileOnly;

  /// No description provided for @paymentActivationPending.
  ///
  /// In en, this message translates to:
  /// **'Payment received — activation pending. Pull to refresh in a minute.'**
  String get paymentActivationPending;

  /// No description provided for @externalWalletUnsupported.
  ///
  /// In en, this message translates to:
  /// **'External wallets are not supported. Choose another payment method.'**
  String get externalWalletUnsupported;

  /// No description provided for @upgradeToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Pro to unlock this feature'**
  String get upgradeToUnlock;

  /// No description provided for @seePlans.
  ///
  /// In en, this message translates to:
  /// **'See Plans'**
  String get seePlans;

  /// No description provided for @proFeatureReports.
  ///
  /// In en, this message translates to:
  /// **'Price history export (CSV)'**
  String get proFeatureReports;

  /// No description provided for @proFeatureAlerts.
  ///
  /// In en, this message translates to:
  /// **'Price alert rules'**
  String get proFeatureAlerts;

  /// No description provided for @proFeatureProcurement.
  ///
  /// In en, this message translates to:
  /// **'Procurement cost estimator'**
  String get proFeatureProcurement;

  /// No description provided for @proFeatureComparison.
  ///
  /// In en, this message translates to:
  /// **'Mandi price comparison'**
  String get proFeatureComparison;

  /// No description provided for @freeFeatureBasicPrices.
  ///
  /// In en, this message translates to:
  /// **'Basic daily prices'**
  String get freeFeatureBasicPrices;

  /// No description provided for @freeFeatureWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Personal watchlist'**
  String get freeFeatureWatchlist;

  /// No description provided for @proFeatureEverythingInFree.
  ///
  /// In en, this message translates to:
  /// **'Everything in Free'**
  String get proFeatureEverythingInFree;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @passwordLoginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number and password.'**
  String get passwordLoginSubtitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a password to log in with your mobile number.'**
  String get registerSubtitle;

  /// No description provided for @loginAction.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginAction;

  /// No description provided for @createAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountAction;

  /// No description provided for @switchToRegister.
  ///
  /// In en, this message translates to:
  /// **'New to MolBhav? Create an account'**
  String get switchToRegister;

  /// No description provided for @switchToLogin.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get switchToLogin;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get passwordRequired;

  /// No description provided for @passwordTooWeak.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters with a letter and a number.'**
  String get passwordTooWeak;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @invalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect mobile number or password.'**
  String get invalidCredentials;

  /// No description provided for @accountExists.
  ///
  /// In en, this message translates to:
  /// **'This number already has an account. Log in instead.'**
  String get accountExists;

  /// No description provided for @useOtpInstead.
  ///
  /// In en, this message translates to:
  /// **'Log in with OTP instead'**
  String get useOtpInstead;

  /// No description provided for @usePasswordInstead.
  ///
  /// In en, this message translates to:
  /// **'Log in with password instead'**
  String get usePasswordInstead;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @unlockWatchlistTitle.
  ///
  /// In en, this message translates to:
  /// **'Your free watchlist is full'**
  String get unlockWatchlistTitle;

  /// No description provided for @unlockAlertsTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used your free alerts'**
  String get unlockAlertsTitle;

  /// No description provided for @unlockReportTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock this report'**
  String get unlockReportTitle;

  /// No description provided for @unlockWatchlistBody.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to add {slots} more items, or go Pro for an unlimited watchlist.'**
  String unlockWatchlistBody(int slots);

  /// No description provided for @unlockAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to add {slots} more alerts, or go Pro for unlimited alerts.'**
  String unlockAlertsBody(int slots);

  /// No description provided for @unlockReportBody.
  ///
  /// In en, this message translates to:
  /// **'Watch short ads to get this report free, or go Pro for unlimited reports.'**
  String get unlockReportBody;

  /// No description provided for @unlockLimitUsed.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the free limit for now. Go Pro for unlimited access.'**
  String get unlockLimitUsed;

  /// No description provided for @unlockProOnly.
  ///
  /// In en, this message translates to:
  /// **'Ads aren\'t available here. Go Pro for unlimited access.'**
  String get unlockProOnly;

  /// No description provided for @watchAdsButton.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Watch 1 ad} other{Watch {count} ads}}'**
  String watchAdsButton(num count);

  /// No description provided for @goProNoAds.
  ///
  /// In en, this message translates to:
  /// **'Go Pro – no ads'**
  String get goProNoAds;

  /// No description provided for @unlockAdProgress.
  ///
  /// In en, this message translates to:
  /// **'Ad {current} of {total}'**
  String unlockAdProgress(int current, int total);

  /// No description provided for @unlockVerifying.
  ///
  /// In en, this message translates to:
  /// **'Confirming…'**
  String get unlockVerifying;

  /// No description provided for @unlockGranted.
  ///
  /// In en, this message translates to:
  /// **'Unlocked! Trying again…'**
  String get unlockGranted;

  /// No description provided for @unlockFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t confirm the ad. Please try again.'**
  String get unlockFailed;

  /// No description provided for @reportFreeUnlockHint.
  ///
  /// In en, this message translates to:
  /// **'Free plan: unlock price history by watching short ads, a few times a day. Pro: unlimited.'**
  String get reportFreeUnlockHint;

  /// No description provided for @adsPersonalisedTitle.
  ///
  /// In en, this message translates to:
  /// **'Personalised ads'**
  String get adsPersonalisedTitle;

  /// No description provided for @adsPersonalisedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show ads based on how you use MolBhav. Off: ads still appear but aren\'t based on you.'**
  String get adsPersonalisedSubtitle;

  /// No description provided for @homeWeatherAnimationTitle.
  ///
  /// In en, this message translates to:
  /// **'Home weather animation'**
  String get homeWeatherAnimationTitle;

  /// No description provided for @homeWeatherAnimationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Moving clouds, rain and sun behind the Home header. Off: weather still shows on the icon.'**
  String get homeWeatherAnimationSubtitle;

  /// Label on a paid advertiser's card.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get promotionSponsored;

  /// No description provided for @adminSchedulesTitle.
  ///
  /// In en, this message translates to:
  /// **'Data pull schedules'**
  String get adminSchedulesTitle;

  /// No description provided for @adminSchedulesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When government prices are pulled automatically'**
  String get adminSchedulesSubtitle;

  /// No description provided for @adminDashboardTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin dashboard'**
  String get adminDashboardTitle;

  /// No description provided for @adminAppTitle.
  ///
  /// In en, this message translates to:
  /// **'App management'**
  String get adminAppTitle;

  /// No description provided for @adminTabDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get adminTabDashboard;

  /// No description provided for @adminTabApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get adminTabApp;

  /// No description provided for @adminTabAds.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get adminTabAds;

  /// No description provided for @adminTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'Support tickets'**
  String get adminTicketsTitle;

  /// No description provided for @adminSupportSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Read and reply to tickets from users'**
  String get adminSupportSubtitle;

  /// No description provided for @adminSupportEmpty.
  ///
  /// In en, this message translates to:
  /// **'No tickets here.'**
  String get adminSupportEmpty;

  /// No description provided for @adminSupportTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get adminSupportTicketTitle;

  /// No description provided for @adminSupportStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get adminSupportStatus;

  /// No description provided for @adminSupportAuthorUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get adminSupportAuthorUser;

  /// No description provided for @adminSupportClosedNotice.
  ///
  /// In en, this message translates to:
  /// **'This ticket is closed. It cannot be replied to or opened again.'**
  String get adminSupportClosedNotice;

  /// No description provided for @adminSupportCloseTitle.
  ///
  /// In en, this message translates to:
  /// **'Close this ticket?'**
  String get adminSupportCloseTitle;

  /// No description provided for @adminSupportCloseBody.
  ///
  /// In en, this message translates to:
  /// **'A closed ticket is final: nobody can reply to it or open it again. Mark it Resolved instead if the user may still write back.'**
  String get adminSupportCloseBody;

  /// No description provided for @adminSupportCloseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Close ticket'**
  String get adminSupportCloseConfirm;

  /// No description provided for @adminCampaignsTitle.
  ///
  /// In en, this message translates to:
  /// **'Campaigns'**
  String get adminCampaignsTitle;

  /// No description provided for @adminCampaignsManage.
  ///
  /// In en, this message translates to:
  /// **'Manage campaigns'**
  String get adminCampaignsManage;

  /// No description provided for @adminCampaignsNew.
  ///
  /// In en, this message translates to:
  /// **'New campaign'**
  String get adminCampaignsNew;

  /// No description provided for @adminCampaignsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No campaigns here.'**
  String get adminCampaignsEmpty;

  /// No description provided for @adminCampaignEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit campaign'**
  String get adminCampaignEditTitle;

  /// No description provided for @adminPlacementHomeFeed.
  ///
  /// In en, this message translates to:
  /// **'Home feed'**
  String get adminPlacementHomeFeed;

  /// No description provided for @adminPlacementMandiPrices.
  ///
  /// In en, this message translates to:
  /// **'Mandi prices'**
  String get adminPlacementMandiPrices;

  /// No description provided for @adminPlacementMarketComparison.
  ///
  /// In en, this message translates to:
  /// **'Market comparison'**
  String get adminPlacementMarketComparison;

  /// No description provided for @adminCampaignAdvertiser.
  ///
  /// In en, this message translates to:
  /// **'Advertiser'**
  String get adminCampaignAdvertiser;

  /// No description provided for @adminCampaignChooseAdvertiser.
  ///
  /// In en, this message translates to:
  /// **'Choose an advertiser'**
  String get adminCampaignChooseAdvertiser;

  /// No description provided for @adminCampaignAddAdvertiser.
  ///
  /// In en, this message translates to:
  /// **'Add an advertiser'**
  String get adminCampaignAddAdvertiser;

  /// No description provided for @adminCampaignName.
  ///
  /// In en, this message translates to:
  /// **'Campaign name'**
  String get adminCampaignName;

  /// No description provided for @adminCampaignPlacement.
  ///
  /// In en, this message translates to:
  /// **'Where it appears'**
  String get adminCampaignPlacement;

  /// No description provided for @adminCampaignAdTitle.
  ///
  /// In en, this message translates to:
  /// **'The ad'**
  String get adminCampaignAdTitle;

  /// No description provided for @adminCampaignHeadline.
  ///
  /// In en, this message translates to:
  /// **'Headline'**
  String get adminCampaignHeadline;

  /// No description provided for @adminCampaignText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get adminCampaignText;

  /// No description provided for @adminCampaignButton.
  ///
  /// In en, this message translates to:
  /// **'Button label'**
  String get adminCampaignButton;

  /// No description provided for @adminCampaignLink.
  ///
  /// In en, this message translates to:
  /// **'Button link'**
  String get adminCampaignLink;

  /// No description provided for @adminCampaignImage.
  ///
  /// In en, this message translates to:
  /// **'Image link (optional)'**
  String get adminCampaignImage;

  /// No description provided for @adminCampaignWhenTitle.
  ///
  /// In en, this message translates to:
  /// **'When it runs'**
  String get adminCampaignWhenTitle;

  /// No description provided for @adminCampaignStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get adminCampaignStarts;

  /// No description provided for @adminCampaignEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends'**
  String get adminCampaignEnds;

  /// No description provided for @adminCampaignPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get adminCampaignPickDate;

  /// No description provided for @adminCampaignPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get adminCampaignPriority;

  /// No description provided for @adminCampaignPriorityHint.
  ///
  /// In en, this message translates to:
  /// **'0 to 100. When two campaigns fit, the higher number shows first.'**
  String get adminCampaignPriorityHint;

  /// No description provided for @adminCampaignCap.
  ///
  /// In en, this message translates to:
  /// **'Daily views limit (optional)'**
  String get adminCampaignCap;

  /// No description provided for @adminCampaignCapHint.
  ///
  /// In en, this message translates to:
  /// **'The most times it is shown in one day, across all users. Leave empty for no limit.'**
  String get adminCampaignCapHint;

  /// No description provided for @adminCampaignAudienceTitle.
  ///
  /// In en, this message translates to:
  /// **'Who sees it'**
  String get adminCampaignAudienceTitle;

  /// No description provided for @adminCampaignCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get adminCampaignCategories;

  /// No description provided for @adminCampaignChooseCategories.
  ///
  /// In en, this message translates to:
  /// **'Choose categories'**
  String get adminCampaignChooseCategories;

  /// No description provided for @adminCampaignStates.
  ///
  /// In en, this message translates to:
  /// **'States (all states when none chosen)'**
  String get adminCampaignStates;

  /// No description provided for @adminCampaignPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get adminCampaignPreview;

  /// No description provided for @adminCampaignStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String adminCampaignStatusTitle(String status);

  /// No description provided for @adminCampaignActivate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get adminCampaignActivate;

  /// No description provided for @adminCampaignPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get adminCampaignPause;

  /// No description provided for @adminCampaignEnd.
  ///
  /// In en, this message translates to:
  /// **'End campaign'**
  String get adminCampaignEnd;

  /// No description provided for @adminCampaignEndTitle.
  ///
  /// In en, this message translates to:
  /// **'End this campaign?'**
  String get adminCampaignEndTitle;

  /// No description provided for @adminCampaignEndBody.
  ///
  /// In en, this message translates to:
  /// **'An ended campaign stops showing for good and cannot be edited or restarted.'**
  String get adminCampaignEndBody;

  /// No description provided for @adminCampaignEndConfirm.
  ///
  /// In en, this message translates to:
  /// **'End campaign'**
  String get adminCampaignEndConfirm;

  /// No description provided for @adminCampaignEndedNote.
  ///
  /// In en, this message translates to:
  /// **'This campaign has ended. It can no longer be changed.'**
  String get adminCampaignEndedNote;

  /// No description provided for @adminCampaignTargetsReset.
  ///
  /// In en, this message translates to:
  /// **'This campaign is targeted in more detail than this form can show. Saving sets its audience to the categories and states chosen here.'**
  String get adminCampaignTargetsReset;

  /// No description provided for @adminCampaignSave.
  ///
  /// In en, this message translates to:
  /// **'Save campaign'**
  String get adminCampaignSave;

  /// No description provided for @adminCampaignCreated.
  ///
  /// In en, this message translates to:
  /// **'Campaign created as a draft. Activate it to start showing it.'**
  String get adminCampaignCreated;

  /// No description provided for @adminCampaignErrRequired.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get adminCampaignErrRequired;

  /// No description provided for @adminCampaignErrLink.
  ///
  /// In en, this message translates to:
  /// **'Use a web address starting with https://'**
  String get adminCampaignErrLink;

  /// No description provided for @adminCampaignErrDates.
  ///
  /// In en, this message translates to:
  /// **'The end must not be before the start'**
  String get adminCampaignErrDates;

  /// No description provided for @adminCampaignErrPriority.
  ///
  /// In en, this message translates to:
  /// **'Use a whole number from 0 to 100'**
  String get adminCampaignErrPriority;

  /// No description provided for @adminCampaignErrCap.
  ///
  /// In en, this message translates to:
  /// **'Use a whole number of 1 or more'**
  String get adminCampaignErrCap;

  /// No description provided for @adminCampaignErrCategories.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one category'**
  String get adminCampaignErrCategories;

  /// No description provided for @adminAdvertiserTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an advertiser'**
  String get adminAdvertiserTitle;

  /// No description provided for @adminAdvertiserName.
  ///
  /// In en, this message translates to:
  /// **'Business name'**
  String get adminAdvertiserName;

  /// No description provided for @adminAdvertiserContact.
  ///
  /// In en, this message translates to:
  /// **'Contact name (optional)'**
  String get adminAdvertiserContact;

  /// No description provided for @adminAdvertiserPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone (optional)'**
  String get adminAdvertiserPhone;

  /// No description provided for @adminAdvertiserGst.
  ///
  /// In en, this message translates to:
  /// **'GST number (optional, 15 characters)'**
  String get adminAdvertiserGst;

  /// No description provided for @adminAdvertiserSave.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get adminAdvertiserSave;

  /// No description provided for @adminPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get adminPlansTitle;

  /// No description provided for @adminPlansSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prices and on/off for subscription plans'**
  String get adminPlansSubtitle;

  /// No description provided for @adminPlansIntro.
  ///
  /// In en, this message translates to:
  /// **'Changing a price changes what new subscribers are charged.'**
  String get adminPlansIntro;

  /// No description provided for @adminPlansNew.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get adminPlansNew;

  /// No description provided for @adminPlansEmpty.
  ///
  /// In en, this message translates to:
  /// **'No plans yet.'**
  String get adminPlansEmpty;

  /// No description provided for @adminPlanEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit plan'**
  String get adminPlanEditTitle;

  /// No description provided for @adminPlanCode.
  ///
  /// In en, this message translates to:
  /// **'Plan code'**
  String get adminPlanCode;

  /// No description provided for @adminPlanCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Cannot be changed once the plan is created.'**
  String get adminPlanCodeHint;

  /// No description provided for @adminPlanName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get adminPlanName;

  /// No description provided for @adminPlanPrice.
  ///
  /// In en, this message translates to:
  /// **'Price (₹)'**
  String get adminPlanPrice;

  /// No description provided for @adminPlanPeriod.
  ///
  /// In en, this message translates to:
  /// **'Billing'**
  String get adminPlanPeriod;

  /// No description provided for @adminPlanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get adminPlanMonthly;

  /// No description provided for @adminPlanYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get adminPlanYearly;

  /// No description provided for @adminPlanPerMonth.
  ///
  /// In en, this message translates to:
  /// **'{price} / month'**
  String adminPlanPerMonth(String price);

  /// No description provided for @adminPlanPerYear.
  ///
  /// In en, this message translates to:
  /// **'{price} / year'**
  String adminPlanPerYear(String price);

  /// No description provided for @adminPlanActive.
  ///
  /// In en, this message translates to:
  /// **'Available to buy'**
  String get adminPlanActive;

  /// No description provided for @adminPlanOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get adminPlanOff;

  /// No description provided for @adminPlanSave.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get adminPlanSave;

  /// No description provided for @adminPlanErrCode.
  ///
  /// In en, this message translates to:
  /// **'Use letters, digits, - or _ (up to 32)'**
  String get adminPlanErrCode;

  /// No description provided for @adminPlanErrName.
  ///
  /// In en, this message translates to:
  /// **'Required (up to 100 characters)'**
  String get adminPlanErrName;

  /// No description provided for @adminPlanErrPrice.
  ///
  /// In en, this message translates to:
  /// **'Use a price like 149 or 149.50'**
  String get adminPlanErrPrice;

  /// No description provided for @adminCouponsTitle.
  ///
  /// In en, this message translates to:
  /// **'Coupons'**
  String get adminCouponsTitle;

  /// No description provided for @adminCouponsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discount codes for subscriptions'**
  String get adminCouponsSubtitle;

  /// No description provided for @adminCouponsNew.
  ///
  /// In en, this message translates to:
  /// **'New coupon'**
  String get adminCouponsNew;

  /// No description provided for @adminCouponsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No coupons yet.'**
  String get adminCouponsEmpty;

  /// No description provided for @adminCouponCode.
  ///
  /// In en, this message translates to:
  /// **'Coupon code'**
  String get adminCouponCode;

  /// No description provided for @adminCouponPercent.
  ///
  /// In en, this message translates to:
  /// **'Percent off'**
  String get adminCouponPercent;

  /// No description provided for @adminCouponFixed.
  ///
  /// In en, this message translates to:
  /// **'Amount off'**
  String get adminCouponFixed;

  /// No description provided for @adminCouponValuePercent.
  ///
  /// In en, this message translates to:
  /// **'Percent off (1 to 100)'**
  String get adminCouponValuePercent;

  /// No description provided for @adminCouponValueFixed.
  ///
  /// In en, this message translates to:
  /// **'Amount off (₹)'**
  String get adminCouponValueFixed;

  /// No description provided for @adminCouponPlan.
  ///
  /// In en, this message translates to:
  /// **'Works on'**
  String get adminCouponPlan;

  /// No description provided for @adminCouponAnyPlan.
  ///
  /// In en, this message translates to:
  /// **'Any plan'**
  String get adminCouponAnyPlan;

  /// No description provided for @adminCouponMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum price (₹, optional)'**
  String get adminCouponMin;

  /// No description provided for @adminCouponMaxUses.
  ///
  /// In en, this message translates to:
  /// **'Use limit (optional)'**
  String get adminCouponMaxUses;

  /// No description provided for @adminCouponMaxUsesNote.
  ///
  /// In en, this message translates to:
  /// **'Already used {used} times. Leave empty for no limit.'**
  String adminCouponMaxUsesNote(int used);

  /// No description provided for @adminCouponStarts.
  ///
  /// In en, this message translates to:
  /// **'Starts'**
  String get adminCouponStarts;

  /// No description provided for @adminCouponEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends (optional)'**
  String get adminCouponEnds;

  /// No description provided for @adminCouponNoEnd.
  ///
  /// In en, this message translates to:
  /// **'No end date'**
  String get adminCouponNoEnd;

  /// No description provided for @adminCouponClearEnd.
  ///
  /// In en, this message translates to:
  /// **'Remove end date'**
  String get adminCouponClearEnd;

  /// No description provided for @adminCouponActive.
  ///
  /// In en, this message translates to:
  /// **'Switched on'**
  String get adminCouponActive;

  /// No description provided for @adminCouponSave.
  ///
  /// In en, this message translates to:
  /// **'Save coupon'**
  String get adminCouponSave;

  /// No description provided for @adminCouponOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get adminCouponOff;

  /// No description provided for @adminCouponExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get adminCouponExpired;

  /// No description provided for @adminCouponUsedUp.
  ///
  /// In en, this message translates to:
  /// **'Used up'**
  String get adminCouponUsedUp;

  /// No description provided for @adminCouponPercentOff.
  ///
  /// In en, this message translates to:
  /// **'{percent}% off'**
  String adminCouponPercentOff(int percent);

  /// No description provided for @adminCouponAmountOff.
  ///
  /// In en, this message translates to:
  /// **'{amount} off'**
  String adminCouponAmountOff(String amount);

  /// No description provided for @adminCouponMinNote.
  ///
  /// In en, this message translates to:
  /// **'from {amount}'**
  String adminCouponMinNote(String amount);

  /// No description provided for @adminCouponFrom.
  ///
  /// In en, this message translates to:
  /// **'From {date}'**
  String adminCouponFrom(String date);

  /// No description provided for @adminCouponUsed.
  ///
  /// In en, this message translates to:
  /// **'Used {used}'**
  String adminCouponUsed(int used);

  /// No description provided for @adminCouponUsedOf.
  ///
  /// In en, this message translates to:
  /// **'Used {used} of {max}'**
  String adminCouponUsedOf(int used, int max);

  /// No description provided for @adminCouponErrCode.
  ///
  /// In en, this message translates to:
  /// **'Use letters, digits, - or _ (up to 50)'**
  String get adminCouponErrCode;

  /// No description provided for @adminCouponErrPercent.
  ///
  /// In en, this message translates to:
  /// **'Use a whole number from 1 to 100'**
  String get adminCouponErrPercent;

  /// No description provided for @adminCouponErrAmount.
  ///
  /// In en, this message translates to:
  /// **'Use an amount like 50 or 49.50'**
  String get adminCouponErrAmount;

  /// No description provided for @adminCouponErrMaxUses.
  ///
  /// In en, this message translates to:
  /// **'Use a whole number of 1 or more'**
  String get adminCouponErrMaxUses;

  /// No description provided for @adminCouponErrMaxUsesBelow.
  ///
  /// In en, this message translates to:
  /// **'Use a whole number, not below the {used} already used'**
  String adminCouponErrMaxUsesBelow(int used);

  /// No description provided for @adminCouponErrDates.
  ///
  /// In en, this message translates to:
  /// **'The end must not be before the start'**
  String get adminCouponErrDates;

  /// No description provided for @adminCouponErrMin.
  ///
  /// In en, this message translates to:
  /// **'Use an amount like 100 or 99.50'**
  String get adminCouponErrMin;

  /// No description provided for @adminSubsTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get adminSubsTitle;

  /// No description provided for @adminSubsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'See who has a plan, and end one early'**
  String get adminSubsSubtitle;

  /// No description provided for @adminSubsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions here.'**
  String get adminSubsEmpty;

  /// No description provided for @adminSubPending.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get adminSubPending;

  /// No description provided for @adminSubCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get adminSubCancelled;

  /// No description provided for @adminSubExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get adminSubExpired;

  /// No description provided for @adminSubUnknownUser.
  ///
  /// In en, this message translates to:
  /// **'Unknown user'**
  String get adminSubUnknownUser;

  /// No description provided for @adminSubStarted.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String adminSubStarted(String date);

  /// No description provided for @adminSubEnds.
  ///
  /// In en, this message translates to:
  /// **'Ends {date}'**
  String adminSubEnds(String date);

  /// No description provided for @adminSubCancelledOn.
  ///
  /// In en, this message translates to:
  /// **'Cancelled {date}'**
  String adminSubCancelledOn(String date);

  /// No description provided for @adminSubEndedOn.
  ///
  /// In en, this message translates to:
  /// **'Ended {date}'**
  String adminSubEndedOn(String date);

  /// No description provided for @adminSubAutoRenew.
  ///
  /// In en, this message translates to:
  /// **'Renews automatically'**
  String get adminSubAutoRenew;

  /// No description provided for @adminSubWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the payment to be confirmed'**
  String get adminSubWaiting;

  /// No description provided for @adminSubEndNow.
  ///
  /// In en, this message translates to:
  /// **'End now'**
  String get adminSubEndNow;

  /// No description provided for @adminSubEndTitle.
  ///
  /// In en, this message translates to:
  /// **'End this subscription?'**
  String get adminSubEndTitle;

  /// No description provided for @adminSubEndBody.
  ///
  /// In en, this message translates to:
  /// **'They lose their plan right away and go back to the free plan. This cannot be undone.'**
  String get adminSubEndBody;

  /// No description provided for @adminSubEndConfirm.
  ///
  /// In en, this message translates to:
  /// **'End subscription'**
  String get adminSubEndConfirm;

  /// No description provided for @adminSubEnded.
  ///
  /// In en, this message translates to:
  /// **'Subscription ended.'**
  String get adminSubEnded;

  /// No description provided for @adminAuditTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity log'**
  String get adminAuditTitle;

  /// No description provided for @adminAuditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Who changed what in the admin app, and when'**
  String get adminAuditSubtitle;

  /// No description provided for @adminAuditEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been recorded yet. Admin changes will appear here.'**
  String get adminAuditEmpty;

  /// No description provided for @adminAuditBy.
  ///
  /// In en, this message translates to:
  /// **'by {actor}'**
  String adminAuditBy(String actor);

  /// No description provided for @adminAuditUnknownActor.
  ///
  /// In en, this message translates to:
  /// **'an account that no longer exists'**
  String get adminAuditUnknownActor;

  /// No description provided for @adminMarketsTitle.
  ///
  /// In en, this message translates to:
  /// **'Add markets'**
  String get adminMarketsTitle;

  /// No description provided for @adminMarketsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add markets from the price feed to the catalog'**
  String get adminMarketsSubtitle;

  /// No description provided for @adminMarketsIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick a state and its markets from the last full pull. Each one is added to the catalog with its district, so its prices can be saved at the next pull. Prices appear only for products already in the catalog.'**
  String get adminMarketsIntro;

  /// No description provided for @adminMarketsNoFeed.
  ///
  /// In en, this message translates to:
  /// **'The markets in the price feed have not been recorded yet. Run a full pull (Run now with no filters) on a day the feed has data, then come back.'**
  String get adminMarketsNoFeed;

  /// No description provided for @adminMarketsOpenSchedules.
  ///
  /// In en, this message translates to:
  /// **'Open data pulls'**
  String get adminMarketsOpenSchedules;

  /// No description provided for @adminMarketsState.
  ///
  /// In en, this message translates to:
  /// **'State'**
  String get adminMarketsState;

  /// No description provided for @adminMarketsMarkets.
  ///
  /// In en, this message translates to:
  /// **'Markets'**
  String get adminMarketsMarkets;

  /// No description provided for @adminMarketsChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose markets'**
  String get adminMarketsChoose;

  /// No description provided for @adminMarketsChooseState.
  ///
  /// In en, this message translates to:
  /// **'Choose a state'**
  String get adminMarketsChooseState;

  /// No description provided for @adminMarketsAdd.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Add markets} =1{Add 1 market} other{Add {count} markets}}'**
  String adminMarketsAdd(int count);

  /// No description provided for @adminMarketsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No markets were added} =1{Added 1 market} other{Added {count} markets}}'**
  String adminMarketsAdded(int count);

  /// No description provided for @adminMarketsAddedHint.
  ///
  /// In en, this message translates to:
  /// **'Their prices will be saved from the next pull.'**
  String get adminMarketsAddedHint;

  /// No description provided for @adminMarketsNotAdded.
  ///
  /// In en, this message translates to:
  /// **'Not added'**
  String get adminMarketsNotAdded;

  /// No description provided for @adminMarketsSkipNotInFeed.
  ///
  /// In en, this message translates to:
  /// **'Not in the feed list for this state'**
  String get adminMarketsSkipNotInFeed;

  /// No description provided for @adminMarketsSkipAlreadyInCatalog.
  ///
  /// In en, this message translates to:
  /// **'Already in the catalog'**
  String get adminMarketsSkipAlreadyInCatalog;

  /// No description provided for @adminMarketsSkipCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'The name cannot be used as a code (it must start with a letter)'**
  String get adminMarketsSkipCodeInvalid;

  /// No description provided for @adminMarketsSkipDistrictUnknown.
  ///
  /// In en, this message translates to:
  /// **'The feed gave no district. Run a full pull again.'**
  String get adminMarketsSkipDistrictUnknown;

  /// No description provided for @adminMarketsSkipNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Refused by the catalog name rules'**
  String get adminMarketsSkipNameInvalid;

  /// No description provided for @adminProductsTitle.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get adminProductsTitle;

  /// No description provided for @adminProductsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search the catalog and edit product names'**
  String get adminProductsSubtitle;

  /// No description provided for @adminProductsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name or code'**
  String get adminProductsSearchHint;

  /// No description provided for @adminProductsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No products found.'**
  String get adminProductsEmpty;

  /// No description provided for @adminProductsHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a product to edit its names.'**
  String get adminProductsHint;

  /// No description provided for @adminProductEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit product'**
  String get adminProductEditTitle;

  /// No description provided for @adminProductNameEn.
  ///
  /// In en, this message translates to:
  /// **'Name in English'**
  String get adminProductNameEn;

  /// No description provided for @adminProductNameHi.
  ///
  /// In en, this message translates to:
  /// **'Name in Hindi'**
  String get adminProductNameHi;

  /// No description provided for @adminProductNameMr.
  ///
  /// In en, this message translates to:
  /// **'Name in Marathi'**
  String get adminProductNameMr;

  /// No description provided for @adminProductNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional. Users of that language see the English name when this is empty.'**
  String get adminProductNameOptional;

  /// No description provided for @adminProductErrEnglish.
  ///
  /// In en, this message translates to:
  /// **'Enter the English name.'**
  String get adminProductErrEnglish;

  /// No description provided for @adminProductActive.
  ///
  /// In en, this message translates to:
  /// **'Shown in the app'**
  String get adminProductActive;

  /// No description provided for @adminProductActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Off hides the product from users; its prices are kept.'**
  String get adminProductActiveHint;

  /// No description provided for @adminProductSave.
  ///
  /// In en, this message translates to:
  /// **'Save product'**
  String get adminProductSave;

  /// No description provided for @adminProductNew.
  ///
  /// In en, this message translates to:
  /// **'New product'**
  String get adminProductNew;

  /// No description provided for @adminVariantsButton.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Variants} =1{Variants (1)} other{Variants ({count})}}'**
  String adminVariantsButton(int count);

  /// No description provided for @adminVariantsTitle.
  ///
  /// In en, this message translates to:
  /// **'Variants'**
  String get adminVariantsTitle;

  /// No description provided for @adminVariantsIntro.
  ///
  /// In en, this message translates to:
  /// **'Grades or forms of this product, like Large or Dry. Tap one to rename it or switch it off.'**
  String get adminVariantsIntro;

  /// No description provided for @adminVariantsEmpty.
  ///
  /// In en, this message translates to:
  /// **'This product has no variants.'**
  String get adminVariantsEmpty;

  /// No description provided for @adminVariantNew.
  ///
  /// In en, this message translates to:
  /// **'New variant'**
  String get adminVariantNew;

  /// No description provided for @adminVariantEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit variant'**
  String get adminVariantEdit;

  /// No description provided for @adminProductCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get adminProductCode;

  /// No description provided for @adminProductCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Lowercase letters, digits and hyphens; starts with a letter. For a price feed commodity use its name, like red-onion. It cannot be changed later.'**
  String get adminProductCodeHint;

  /// No description provided for @adminProductErrCode.
  ///
  /// In en, this message translates to:
  /// **'Use lowercase letters, digits and hyphens, starting with a letter.'**
  String get adminProductErrCode;

  /// No description provided for @adminProductErrSubCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a sub-category.'**
  String get adminProductErrSubCategory;

  /// No description provided for @adminProductErrUnit.
  ///
  /// In en, this message translates to:
  /// **'Choose a unit.'**
  String get adminProductErrUnit;

  /// No description provided for @adminCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get adminCategoriesTitle;

  /// No description provided for @adminCategoriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add and rename categories and sub-categories'**
  String get adminCategoriesSubtitle;

  /// No description provided for @adminCategoriesIntro.
  ///
  /// In en, this message translates to:
  /// **'Tap a category or sub-category to rename it or switch it off. Products sit under a sub-category.'**
  String get adminCategoriesIntro;

  /// No description provided for @adminCategoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No categories yet.'**
  String get adminCategoriesEmpty;

  /// No description provided for @adminCategoryNew.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get adminCategoryNew;

  /// No description provided for @adminCategoryEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get adminCategoryEdit;

  /// No description provided for @adminSubCategoryNew.
  ///
  /// In en, this message translates to:
  /// **'New sub-category'**
  String get adminSubCategoryNew;

  /// No description provided for @adminSubCategoryEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit sub-category'**
  String get adminSubCategoryEdit;

  /// No description provided for @adminCategoryCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Lowercase letters, digits and hyphens; starts with a letter. It cannot be changed later.'**
  String get adminCategoryCodeHint;

  /// No description provided for @adminCategoryActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Off hides it from users; what is under it is kept.'**
  String get adminCategoryActiveHint;

  /// No description provided for @adminCategorySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get adminCategorySave;

  /// No description provided for @adminUnitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get adminUnitsTitle;

  /// No description provided for @adminUnitsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add and rename units of measure'**
  String get adminUnitsSubtitle;

  /// No description provided for @adminUnitsIntro.
  ///
  /// In en, this message translates to:
  /// **'Tap a unit to rename it or switch it off. Products are priced in a unit.'**
  String get adminUnitsIntro;

  /// No description provided for @adminUnitsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No units yet.'**
  String get adminUnitsEmpty;

  /// No description provided for @adminUnitNew.
  ///
  /// In en, this message translates to:
  /// **'New unit'**
  String get adminUnitNew;

  /// No description provided for @adminUnitEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit unit'**
  String get adminUnitEdit;

  /// No description provided for @adminUnitSymbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get adminUnitSymbol;

  /// No description provided for @adminUnitErrSymbol.
  ///
  /// In en, this message translates to:
  /// **'Enter a short symbol, up to 16 characters.'**
  String get adminUnitErrSymbol;

  /// No description provided for @adminUnitDimension.
  ///
  /// In en, this message translates to:
  /// **'What it measures'**
  String get adminUnitDimension;

  /// No description provided for @adminUnitChooseDimension.
  ///
  /// In en, this message translates to:
  /// **'Choose what it measures'**
  String get adminUnitChooseDimension;

  /// No description provided for @adminUnitErrDimension.
  ///
  /// In en, this message translates to:
  /// **'Choose what the unit measures.'**
  String get adminUnitErrDimension;

  /// No description provided for @adminUnitFactor.
  ///
  /// In en, this message translates to:
  /// **'How many base units'**
  String get adminUnitFactor;

  /// No description provided for @adminUnitFactorIn.
  ///
  /// In en, this message translates to:
  /// **'Amount in {unit}'**
  String adminUnitFactorIn(String unit);

  /// No description provided for @adminUnitFactorHint.
  ///
  /// In en, this message translates to:
  /// **'How much one of this unit is, for example 100 for a quintal in kg. It cannot be changed later.'**
  String get adminUnitFactorHint;

  /// No description provided for @adminUnitErrFactor.
  ///
  /// In en, this message translates to:
  /// **'Enter a number above zero, with up to 6 decimals.'**
  String get adminUnitErrFactor;

  /// No description provided for @adminUnitActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Off stops it being offered for new products; existing prices are kept.'**
  String get adminUnitActiveHint;

  /// No description provided for @adminUnitDimMass.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get adminUnitDimMass;

  /// No description provided for @adminUnitDimVolume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get adminUnitDimVolume;

  /// No description provided for @adminUnitDimCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get adminUnitDimCount;

  /// No description provided for @adminUnitDimLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get adminUnitDimLength;

  /// No description provided for @adminUnitDimArea.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get adminUnitDimArea;

  /// No description provided for @adminMandisTitle.
  ///
  /// In en, this message translates to:
  /// **'Mandis'**
  String get adminMandisTitle;

  /// No description provided for @adminMandisSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search, add, rename and move mandis'**
  String get adminMandisSubtitle;

  /// No description provided for @adminMandisEmpty.
  ///
  /// In en, this message translates to:
  /// **'No mandis found.'**
  String get adminMandisEmpty;

  /// No description provided for @adminMandiNew.
  ///
  /// In en, this message translates to:
  /// **'New mandi'**
  String get adminMandiNew;

  /// No description provided for @adminMandiEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit mandi'**
  String get adminMandiEdit;

  /// No description provided for @adminMandiName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get adminMandiName;

  /// No description provided for @adminMandiErrName.
  ///
  /// In en, this message translates to:
  /// **'Enter the mandi\'s name.'**
  String get adminMandiErrName;

  /// No description provided for @adminMandiDistrict.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get adminMandiDistrict;

  /// No description provided for @adminMandiChooseDistrict.
  ///
  /// In en, this message translates to:
  /// **'Choose a district'**
  String get adminMandiChooseDistrict;

  /// No description provided for @adminMandiErrDistrict.
  ///
  /// In en, this message translates to:
  /// **'Choose a district.'**
  String get adminMandiErrDistrict;

  /// No description provided for @adminMandiCodeHint.
  ///
  /// In en, this message translates to:
  /// **'Lowercase letters, digits and hyphens; starts with a letter. For a price feed market use its name, like rajkot. It cannot be changed later.'**
  String get adminMandiCodeHint;

  /// No description provided for @adminMandiActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Off hides it from users; its prices are kept.'**
  String get adminMandiActiveHint;

  /// No description provided for @adminStatesTitle.
  ///
  /// In en, this message translates to:
  /// **'States and districts'**
  String get adminStatesTitle;

  /// No description provided for @adminStatesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add and rename states and districts'**
  String get adminStatesSubtitle;

  /// No description provided for @adminStatesIntro.
  ///
  /// In en, this message translates to:
  /// **'Tap a state or district to rename it or switch it off. Mandis sit in a district.'**
  String get adminStatesIntro;

  /// No description provided for @adminStatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No states yet.'**
  String get adminStatesEmpty;

  /// No description provided for @adminStateNew.
  ///
  /// In en, this message translates to:
  /// **'New state'**
  String get adminStateNew;

  /// No description provided for @adminStateEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit state'**
  String get adminStateEdit;

  /// No description provided for @adminDistrictNew.
  ///
  /// In en, this message translates to:
  /// **'New district'**
  String get adminDistrictNew;

  /// No description provided for @adminDistrictEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit district'**
  String get adminDistrictEdit;

  /// No description provided for @adminPlaceErrName.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get adminPlaceErrName;

  /// No description provided for @adminStateCodeHint.
  ///
  /// In en, this message translates to:
  /// **'2 to 10 letters or digits, like MH. It cannot be changed later.'**
  String get adminStateCodeHint;

  /// No description provided for @adminStateErrCode.
  ///
  /// In en, this message translates to:
  /// **'Use 2 to 10 letters or digits.'**
  String get adminStateErrCode;

  /// No description provided for @adminPlaceActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Off hides it from users; what is under it is kept.'**
  String get adminPlaceActiveHint;

  /// No description provided for @adminSuppliersTitle.
  ///
  /// In en, this message translates to:
  /// **'Suppliers and hubs'**
  String get adminSuppliersTitle;

  /// No description provided for @adminSuppliersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search, add and edit suppliers and hubs'**
  String get adminSuppliersSubtitle;

  /// No description provided for @adminSuppliersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No suppliers found.'**
  String get adminSuppliersEmpty;

  /// No description provided for @adminSupplierNew.
  ///
  /// In en, this message translates to:
  /// **'New supplier'**
  String get adminSupplierNew;

  /// No description provided for @adminSupplierEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit supplier'**
  String get adminSupplierEdit;

  /// No description provided for @adminSupplierPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get adminSupplierPhone;

  /// No description provided for @adminSupplierPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Optional. Digits, with + for a country code.'**
  String get adminSupplierPhoneHint;

  /// No description provided for @adminSupplierErrPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number, or leave it empty.'**
  String get adminSupplierErrPhone;

  /// No description provided for @adminSupplierActiveHint.
  ///
  /// In en, this message translates to:
  /// **'Off hides it from users.'**
  String get adminSupplierActiveHint;

  /// No description provided for @adminCommoditiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Add commodities'**
  String get adminCommoditiesTitle;

  /// No description provided for @adminCommoditiesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add commodities from the price feed to the catalog'**
  String get adminCommoditiesSubtitle;

  /// No description provided for @adminCommoditiesIntro.
  ///
  /// In en, this message translates to:
  /// **'Pick the sub-category and unit, then the commodities from the last full pull. Each one is added as a product with its feed name in English, so its prices can be saved at the next pull. Add the Hindi and Marathi names later in the catalog.'**
  String get adminCommoditiesIntro;

  /// No description provided for @adminCommoditiesNoFeed.
  ///
  /// In en, this message translates to:
  /// **'The commodities in the price feed have not been recorded yet. Run a full pull (Run now with no filters) on a day the feed has data, then come back.'**
  String get adminCommoditiesNoFeed;

  /// No description provided for @adminCommoditiesSubCategory.
  ///
  /// In en, this message translates to:
  /// **'Sub-category'**
  String get adminCommoditiesSubCategory;

  /// No description provided for @adminCommoditiesChooseSubCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a sub-category'**
  String get adminCommoditiesChooseSubCategory;

  /// No description provided for @adminCommoditiesUnit.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get adminCommoditiesUnit;

  /// No description provided for @adminCommoditiesChooseUnit.
  ///
  /// In en, this message translates to:
  /// **'Choose a unit'**
  String get adminCommoditiesChooseUnit;

  /// No description provided for @adminCommoditiesCommodities.
  ///
  /// In en, this message translates to:
  /// **'Commodities'**
  String get adminCommoditiesCommodities;

  /// No description provided for @adminCommoditiesChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose commodities'**
  String get adminCommoditiesChoose;

  /// No description provided for @adminCommoditiesAdd.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Add commodities} =1{Add 1 commodity} other{Add {count} commodities}}'**
  String adminCommoditiesAdd(int count);

  /// No description provided for @adminCommoditiesAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No commodities were added} =1{Added 1 commodity} other{Added {count} commodities}}'**
  String adminCommoditiesAdded(int count);

  /// No description provided for @adminCommoditiesAddedHint.
  ///
  /// In en, this message translates to:
  /// **'Their prices will be saved from the next pull.'**
  String get adminCommoditiesAddedHint;

  /// No description provided for @adminCommoditiesSkipNotInFeed.
  ///
  /// In en, this message translates to:
  /// **'Not in the feed list'**
  String get adminCommoditiesSkipNotInFeed;

  /// No description provided for @appVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'Please update MolBhav'**
  String get appVersionTitle;

  /// No description provided for @appVersionBody.
  ///
  /// In en, this message translates to:
  /// **'This version of the app is no longer supported. Update to keep using MolBhav.'**
  String get appVersionBody;

  /// No description provided for @appVersionYours.
  ///
  /// In en, this message translates to:
  /// **'Your version {installed} · needed {minimum} or newer'**
  String appVersionYours(String installed, String minimum);

  /// No description provided for @appVersionUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get appVersionUpdate;

  /// No description provided for @adminVersionTitle.
  ///
  /// In en, this message translates to:
  /// **'Minimum app version'**
  String get adminVersionTitle;

  /// No description provided for @adminVersionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Make old builds update before they can be used'**
  String get adminVersionSubtitle;

  /// No description provided for @adminVersionIntro.
  ///
  /// In en, this message translates to:
  /// **'Builds older than this show an update page instead of the app. Leave the version empty to allow every build. Admins are never blocked, so a mistake can always be undone.'**
  String get adminVersionIntro;

  /// No description provided for @adminVersionThisApp.
  ///
  /// In en, this message translates to:
  /// **'This app is version {version}.'**
  String adminVersionThisApp(String version);

  /// No description provided for @adminVersionMinimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum version'**
  String get adminVersionMinimum;

  /// No description provided for @adminVersionLink.
  ///
  /// In en, this message translates to:
  /// **'Update link'**
  String get adminVersionLink;

  /// No description provided for @adminVersionInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use a version like 1.2.0.'**
  String get adminVersionInvalid;

  /// No description provided for @adminVersionLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use a web address starting with https://.'**
  String get adminVersionLinkInvalid;

  /// No description provided for @adminFeaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'Feature switches'**
  String get adminFeaturesTitle;

  /// No description provided for @adminFeaturesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn parts of the app on or off for everyone'**
  String get adminFeaturesSubtitle;

  /// No description provided for @adminFeaturesIntro.
  ///
  /// In en, this message translates to:
  /// **'Everything is on by default. A part you switch off disappears for all users within about ten minutes, or when they reopen the app.'**
  String get adminFeaturesIntro;

  /// No description provided for @adminFeatureAds.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get adminFeatureAds;

  /// No description provided for @adminFeatureAdsHint.
  ///
  /// In en, this message translates to:
  /// **'Sponsored cards and ad slots inside screens. Banner and reward ads are not affected.'**
  String get adminFeatureAdsHint;

  /// No description provided for @adminFeatureAdsBannerTop.
  ///
  /// In en, this message translates to:
  /// **'Banner ad: top'**
  String get adminFeatureAdsBannerTop;

  /// No description provided for @adminFeatureAdsBannerTopHint.
  ///
  /// In en, this message translates to:
  /// **'A banner across the top of Home, Alerts and Watchlist.'**
  String get adminFeatureAdsBannerTopHint;

  /// No description provided for @adminFeatureAdsBannerMiddle.
  ///
  /// In en, this message translates to:
  /// **'Banner ad: middle'**
  String get adminFeatureAdsBannerMiddle;

  /// No description provided for @adminFeatureAdsBannerMiddleHint.
  ///
  /// In en, this message translates to:
  /// **'A banner between sections on Home and Watchlist.'**
  String get adminFeatureAdsBannerMiddleHint;

  /// No description provided for @adminFeatureAdsBannerBottom.
  ///
  /// In en, this message translates to:
  /// **'Banner ad: bottom'**
  String get adminFeatureAdsBannerBottom;

  /// No description provided for @adminFeatureAdsBannerBottomHint.
  ///
  /// In en, this message translates to:
  /// **'A banner fixed to the bottom of Home, Alerts and Watchlist.'**
  String get adminFeatureAdsBannerBottomHint;

  /// No description provided for @adminFeatureReports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get adminFeatureReports;

  /// No description provided for @adminFeatureReportsHint.
  ///
  /// In en, this message translates to:
  /// **'The Reports screen and its shortcuts'**
  String get adminFeatureReportsHint;

  /// No description provided for @adminFeatureCostEstimator.
  ///
  /// In en, this message translates to:
  /// **'Cost estimator'**
  String get adminFeatureCostEstimator;

  /// No description provided for @adminFeatureCostEstimatorHint.
  ///
  /// In en, this message translates to:
  /// **'The cost estimator and its shortcuts'**
  String get adminFeatureCostEstimatorHint;

  /// No description provided for @appNoticeDismiss.
  ///
  /// In en, this message translates to:
  /// **'Close message'**
  String get appNoticeDismiss;

  /// No description provided for @appNoticeMaintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'We will be back soon'**
  String get appNoticeMaintenanceTitle;

  /// No description provided for @appNoticeCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get appNoticeCheckAgain;

  /// No description provided for @adminNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'App message'**
  String get adminNoticeTitle;

  /// No description provided for @adminNoticeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show a note or a maintenance page to all users'**
  String get adminNoticeSubtitle;

  /// No description provided for @adminNoticeIntro.
  ///
  /// In en, this message translates to:
  /// **'One message that every user of the app sees. Switch it off when it is no longer needed; the text is kept.'**
  String get adminNoticeIntro;

  /// No description provided for @adminNoticeShow.
  ///
  /// In en, this message translates to:
  /// **'Show to users'**
  String get adminNoticeShow;

  /// No description provided for @adminNoticeType.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get adminNoticeType;

  /// No description provided for @adminNoticeInfo.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get adminNoticeInfo;

  /// No description provided for @adminNoticeWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get adminNoticeWarning;

  /// No description provided for @adminNoticeMaintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get adminNoticeMaintenance;

  /// No description provided for @adminNoticeMaintenanceHint.
  ///
  /// In en, this message translates to:
  /// **'Maintenance replaces the app with a \"back soon\" page until you switch it off. The admin app keeps working.'**
  String get adminNoticeMaintenanceHint;

  /// No description provided for @adminNoticeMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get adminNoticeMessage;

  /// No description provided for @adminNoticeMessageHint.
  ///
  /// In en, this message translates to:
  /// **'What should users read?'**
  String get adminNoticeMessageHint;

  /// No description provided for @adminNoticePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get adminNoticePreview;

  /// No description provided for @adminNoticeSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get adminNoticeSave;

  /// No description provided for @adminNoticeSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get adminNoticeSaved;

  /// No description provided for @adminNoticeMessageRequired.
  ///
  /// In en, this message translates to:
  /// **'Write the message users should see, or switch it off.'**
  String get adminNoticeMessageRequired;

  /// No description provided for @bannerSponsored.
  ///
  /// In en, this message translates to:
  /// **'Sponsored'**
  String get bannerSponsored;

  /// No description provided for @bannerInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get bannerInfo;

  /// No description provided for @bannerSampleTitle.
  ///
  /// In en, this message translates to:
  /// **'Buy at the right price'**
  String get bannerSampleTitle;

  /// No description provided for @bannerSampleBody.
  ///
  /// In en, this message translates to:
  /// **'Compare mandi prices and find the cheapest market today.'**
  String get bannerSampleBody;

  /// No description provided for @adminBannersTitle.
  ///
  /// In en, this message translates to:
  /// **'Home banners'**
  String get adminBannersTitle;

  /// No description provided for @adminBannersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pictures that scroll at the top of Home: ads and information'**
  String get adminBannersSubtitle;

  /// No description provided for @adminBannersIntro.
  ///
  /// In en, this message translates to:
  /// **'Pictures shown at the top of Home. Each picture has its own shape; pictures with the same shape share a row and move on by themselves. A picture is fitted on a white background.'**
  String get adminBannersIntro;

  /// No description provided for @adminBannersShape.
  ///
  /// In en, this message translates to:
  /// **'Shape (width:height)'**
  String get adminBannersShape;

  /// No description provided for @adminBannersAdd.
  ///
  /// In en, this message translates to:
  /// **'Add banner'**
  String get adminBannersAdd;

  /// No description provided for @adminBannersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No banners yet. Users see nothing there until you add one.'**
  String get adminBannersEmpty;

  /// No description provided for @adminBannersPick.
  ///
  /// In en, this message translates to:
  /// **'Choose picture'**
  String get adminBannersPick;

  /// No description provided for @adminBannersPickHint.
  ///
  /// In en, this message translates to:
  /// **'JPG, PNG or WebP, up to 1 MB.'**
  String get adminBannersPickHint;

  /// No description provided for @adminBannersTooLarge.
  ///
  /// In en, this message translates to:
  /// **'That picture is over 1 MB. Choose a smaller one.'**
  String get adminBannersTooLarge;

  /// No description provided for @adminBannersKindAd.
  ///
  /// In en, this message translates to:
  /// **'Ad'**
  String get adminBannersKindAd;

  /// No description provided for @adminBannersKindInfo.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get adminBannersKindInfo;

  /// No description provided for @adminBannersTitleField.
  ///
  /// In en, this message translates to:
  /// **'Note for you (users do not see it)'**
  String get adminBannersTitleField;

  /// No description provided for @adminBannersLink.
  ///
  /// In en, this message translates to:
  /// **'Link when tapped (optional)'**
  String get adminBannersLink;

  /// No description provided for @adminBannersLinkHint.
  ///
  /// In en, this message translates to:
  /// **'https://… or /more/estimator'**
  String get adminBannersLinkHint;

  /// No description provided for @adminBannersVisible.
  ///
  /// In en, this message translates to:
  /// **'Visible to users'**
  String get adminBannersVisible;

  /// No description provided for @adminBannersMoveUp.
  ///
  /// In en, this message translates to:
  /// **'Move earlier'**
  String get adminBannersMoveUp;

  /// No description provided for @adminBannersMoveDown.
  ///
  /// In en, this message translates to:
  /// **'Move later'**
  String get adminBannersMoveDown;

  /// No description provided for @adminBannersDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get adminBannersDelete;

  /// No description provided for @adminBannersDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this banner?'**
  String get adminBannersDeleteTitle;

  /// No description provided for @adminBannersDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The picture is removed for good.'**
  String get adminBannersDeleteBody;

  /// No description provided for @adminBannersCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get adminBannersCancel;

  /// No description provided for @homeNumMovers.
  ///
  /// In en, this message translates to:
  /// **'Your watchlist today'**
  String get homeNumMovers;

  /// No description provided for @homeNumMoversValue.
  ///
  /// In en, this message translates to:
  /// **'{up} up · {down} down'**
  String homeNumMoversValue(int up, int down);

  /// No description provided for @homeNumMoversCaption.
  ///
  /// In en, this message translates to:
  /// **'Price moves since yesterday'**
  String get homeNumMoversCaption;

  /// No description provided for @homeNumSaving.
  ///
  /// In en, this message translates to:
  /// **'Best saving'**
  String get homeNumSaving;

  /// No description provided for @homeNumSavingValue.
  ///
  /// In en, this message translates to:
  /// **'{percent}% cheaper'**
  String homeNumSavingValue(String percent);

  /// No description provided for @homeNumUpdated.
  ///
  /// In en, this message translates to:
  /// **'Prices updated today'**
  String get homeNumUpdated;

  /// No description provided for @homeNumUpdatedToday.
  ///
  /// In en, this message translates to:
  /// **'Fresh today'**
  String get homeNumUpdatedToday;

  /// No description provided for @homeNumCheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest market'**
  String get homeNumCheapest;

  /// No description provided for @adminHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Pull history'**
  String get adminHistoryTitle;

  /// No description provided for @adminHistorySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Recent runs and the rows that failed'**
  String get adminHistorySubtitle;

  /// No description provided for @adminHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No runs yet.'**
  String get adminHistoryEmpty;

  /// No description provided for @adminTriggerScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get adminTriggerScheduled;

  /// No description provided for @adminTriggerManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get adminTriggerManual;

  /// No description provided for @adminTriggerUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get adminTriggerUpload;

  /// No description provided for @adminJobTitle.
  ///
  /// In en, this message translates to:
  /// **'Pull run'**
  String get adminJobTitle;

  /// No description provided for @adminJobErrorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Rows that failed'**
  String get adminJobErrorsTitle;

  /// No description provided for @adminJobErrorsFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the failed rows.'**
  String get adminJobErrorsFailed;

  /// No description provided for @adminJobShowMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get adminJobShowMore;

  /// No description provided for @adminTabUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminTabUsers;

  /// No description provided for @cancelAction.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// No description provided for @adminUsersSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search phone number or name'**
  String get adminUsersSearchHint;

  /// No description provided for @adminUsersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No users match.'**
  String get adminUsersEmpty;

  /// No description provided for @adminUserActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get adminUserActive;

  /// No description provided for @adminUserAdminBadge.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminUserAdminBadge;

  /// No description provided for @adminUserDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get adminUserDetailTitle;

  /// No description provided for @adminUserPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get adminUserPhone;

  /// No description provided for @adminUserLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get adminUserLocation;

  /// No description provided for @adminUserBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get adminUserBusiness;

  /// No description provided for @adminUserCategories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get adminUserCategories;

  /// No description provided for @adminUserJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get adminUserJoined;

  /// No description provided for @adminUserLastLogin.
  ///
  /// In en, this message translates to:
  /// **'Last login'**
  String get adminUserLastLogin;

  /// No description provided for @adminUserNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get adminUserNever;

  /// No description provided for @adminUserSubscription.
  ///
  /// In en, this message translates to:
  /// **'Latest subscription'**
  String get adminUserSubscription;

  /// No description provided for @adminUserSubscriptionNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get adminUserSubscriptionNone;

  /// No description provided for @adminUserSubscriptionValue.
  ///
  /// In en, this message translates to:
  /// **'{plan} · {status} until {date}'**
  String adminUserSubscriptionValue(String plan, String status, String date);

  /// No description provided for @adminUserTickets.
  ///
  /// In en, this message translates to:
  /// **'Support tickets'**
  String get adminUserTickets;

  /// No description provided for @adminUserTicketsValue.
  ///
  /// In en, this message translates to:
  /// **'{total} total · {open} open'**
  String adminUserTicketsValue(int total, int open);

  /// No description provided for @adminUserSuspendAction.
  ///
  /// In en, this message translates to:
  /// **'Suspend account'**
  String get adminUserSuspendAction;

  /// No description provided for @adminUserReinstateAction.
  ///
  /// In en, this message translates to:
  /// **'Reinstate account'**
  String get adminUserReinstateAction;

  /// No description provided for @adminUserSuspendTitle.
  ///
  /// In en, this message translates to:
  /// **'Suspend this account?'**
  String get adminUserSuspendTitle;

  /// No description provided for @adminUserSuspendBody.
  ///
  /// In en, this message translates to:
  /// **'They won\'t be able to sign in or renew their session until you reinstate them.'**
  String get adminUserSuspendBody;

  /// No description provided for @adminUserSuspendConfirm.
  ///
  /// In en, this message translates to:
  /// **'Suspend'**
  String get adminUserSuspendConfirm;

  /// No description provided for @adminRangeDays.
  ///
  /// In en, this message translates to:
  /// **'{days} days'**
  String adminRangeDays(int days);

  /// No description provided for @adminAdsTotalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get adminAdsTotalsTitle;

  /// No description provided for @adminAdsClicks.
  ///
  /// In en, this message translates to:
  /// **'Clicks'**
  String get adminAdsClicks;

  /// No description provided for @adminAdsImpressions.
  ///
  /// In en, this message translates to:
  /// **'Impressions'**
  String get adminAdsImpressions;

  /// No description provided for @adminAdsClickRateShort.
  ///
  /// In en, this message translates to:
  /// **'Click rate'**
  String get adminAdsClickRateShort;

  /// No description provided for @adminAdsDailyClicks.
  ///
  /// In en, this message translates to:
  /// **'Clicks per day'**
  String get adminAdsDailyClicks;

  /// No description provided for @adminAdsCampaignsTitle.
  ///
  /// In en, this message translates to:
  /// **'Campaigns'**
  String get adminAdsCampaignsTitle;

  /// No description provided for @adminAdsNoCampaigns.
  ///
  /// In en, this message translates to:
  /// **'No campaigns yet.'**
  String get adminAdsNoCampaigns;

  /// No description provided for @adminAdsChangeNote.
  ///
  /// In en, this message translates to:
  /// **'Change compared with the previous {days} days.'**
  String adminAdsChangeNote(int days);

  /// No description provided for @adminAdsPlacementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Placements'**
  String get adminAdsPlacementsTitle;

  /// No description provided for @adminAdsCampaignCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 campaign} other{{count} campaigns}}'**
  String adminAdsCampaignCount(int count);

  /// No description provided for @adminAdsChangeNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get adminAdsChangeNew;

  /// No description provided for @adminAdsChangePoints.
  ///
  /// In en, this message translates to:
  /// **'{value} pts'**
  String adminAdsChangePoints(String value);

  /// No description provided for @adminAdsDailyImpressions.
  ///
  /// In en, this message translates to:
  /// **'Impressions per day'**
  String get adminAdsDailyImpressions;

  /// No description provided for @adminAdsDailyClickRate.
  ///
  /// In en, this message translates to:
  /// **'Click rate per day'**
  String get adminAdsDailyClickRate;

  /// No description provided for @adminCampaignTitle.
  ///
  /// In en, this message translates to:
  /// **'Campaign'**
  String get adminCampaignTitle;

  /// No description provided for @adminCampaignNoDelivery.
  ///
  /// In en, this message translates to:
  /// **'No ads were shown for this campaign in this range.'**
  String get adminCampaignNoDelivery;

  /// No description provided for @campaignStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get campaignStatusDraft;

  /// No description provided for @campaignStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get campaignStatusActive;

  /// No description provided for @campaignStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get campaignStatusPaused;

  /// No description provided for @campaignStatusEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get campaignStatusEnded;

  /// No description provided for @adminSwitchToUserView.
  ///
  /// In en, this message translates to:
  /// **'View as user'**
  String get adminSwitchToUserView;

  /// No description provided for @adminSwitchToAdminView.
  ///
  /// In en, this message translates to:
  /// **'Admin view'**
  String get adminSwitchToAdminView;

  /// No description provided for @adminSwitchToAdminViewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Dashboard, ads, users and app management'**
  String get adminSwitchToAdminViewSubtitle;

  /// No description provided for @adminUsersTitle.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminUsersTitle;

  /// No description provided for @adminUsersTotal.
  ///
  /// In en, this message translates to:
  /// **'Total users'**
  String get adminUsersTotal;

  /// No description provided for @adminUsersNew.
  ///
  /// In en, this message translates to:
  /// **'New (7 days)'**
  String get adminUsersNew;

  /// No description provided for @adminUsersActive.
  ///
  /// In en, this message translates to:
  /// **'Active (7 days)'**
  String get adminUsersActive;

  /// No description provided for @adminUsersPro.
  ///
  /// In en, this message translates to:
  /// **'Pro'**
  String get adminUsersPro;

  /// No description provided for @adminUsersFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get adminUsersFree;

  /// No description provided for @adminUsersSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get adminUsersSuspended;

  /// No description provided for @adminAdsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ads'**
  String get adminAdsTitle;

  /// No description provided for @adminAdsClicksToday.
  ///
  /// In en, this message translates to:
  /// **'Clicks today'**
  String get adminAdsClicksToday;

  /// No description provided for @adminAdsImpressionsToday.
  ///
  /// In en, this message translates to:
  /// **'Impressions today'**
  String get adminAdsImpressionsToday;

  /// No description provided for @adminAdsClickRate.
  ///
  /// In en, this message translates to:
  /// **'Click rate (7 days)'**
  String get adminAdsClickRate;

  /// No description provided for @adminAdsCampaigns.
  ///
  /// In en, this message translates to:
  /// **'Active campaigns'**
  String get adminAdsCampaigns;

  /// No description provided for @adminAdsRewarded.
  ///
  /// In en, this message translates to:
  /// **'Rewarded views (7 days)'**
  String get adminAdsRewarded;

  /// No description provided for @adminAdsNote.
  ///
  /// In en, this message translates to:
  /// **'Sponsored ads we serve and rewarded views. AdMob banner clicks show in AdMob.'**
  String get adminAdsNote;

  /// No description provided for @adminFeedsTitle.
  ///
  /// In en, this message translates to:
  /// **'Price data'**
  String get adminFeedsTitle;

  /// No description provided for @adminFeedsOk.
  ///
  /// In en, this message translates to:
  /// **'Up to date'**
  String get adminFeedsOk;

  /// No description provided for @adminFeedsDelayed.
  ///
  /// In en, this message translates to:
  /// **'Delayed'**
  String get adminFeedsDelayed;

  /// No description provided for @adminFeedsLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated'**
  String get adminFeedsLastUpdated;

  /// No description provided for @adminFeedsLastAttempt.
  ///
  /// In en, this message translates to:
  /// **'Last pull'**
  String get adminFeedsLastAttempt;

  /// No description provided for @adminSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get adminSupportTitle;

  /// No description provided for @adminSupportOpen.
  ///
  /// In en, this message translates to:
  /// **'Open tickets'**
  String get adminSupportOpen;

  /// No description provided for @adminSchedulesHint.
  ///
  /// In en, this message translates to:
  /// **'Times are India Standard Time. A source without a schedule is pulled only when you tap Run now.'**
  String get adminSchedulesHint;

  /// No description provided for @adminNoSources.
  ///
  /// In en, this message translates to:
  /// **'No price sources yet.'**
  String get adminNoSources;

  /// No description provided for @scheduleDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily at {time} IST'**
  String scheduleDaily(String time);

  /// No description provided for @scheduleWeekly.
  ///
  /// In en, this message translates to:
  /// **'Every {day} at {time} IST'**
  String scheduleWeekly(String day, String time);

  /// No description provided for @scheduleEveryNHours.
  ///
  /// In en, this message translates to:
  /// **'Every {hours} h from {time} IST'**
  String scheduleEveryNHours(String hours, String time);

  /// No description provided for @scheduleNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Not scheduled'**
  String get scheduleNotConfigured;

  /// No description provided for @scheduleStatusOn.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get scheduleStatusOn;

  /// No description provided for @scheduleStatusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get scheduleStatusPaused;

  /// No description provided for @scheduleStatusNone.
  ///
  /// In en, this message translates to:
  /// **'Not scheduled'**
  String get scheduleStatusNone;

  /// No description provided for @sourceInactive.
  ///
  /// In en, this message translates to:
  /// **'Source inactive'**
  String get sourceInactive;

  /// No description provided for @scheduleNextRun.
  ///
  /// In en, this message translates to:
  /// **'Next run: {when}'**
  String scheduleNextRun(String when);

  /// No description provided for @scheduleLastRun.
  ///
  /// In en, this message translates to:
  /// **'Last run: {when} · {status}'**
  String scheduleLastRun(String when, String status);

  /// No description provided for @jobStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get jobStatusRunning;

  /// No description provided for @jobStatusSucceeded.
  ///
  /// In en, this message translates to:
  /// **'Succeeded'**
  String get jobStatusSucceeded;

  /// No description provided for @jobStatusPartial.
  ///
  /// In en, this message translates to:
  /// **'Partly saved'**
  String get jobStatusPartial;

  /// No description provided for @jobStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get jobStatusFailed;

  /// No description provided for @jobCounts.
  ///
  /// In en, this message translates to:
  /// **'{saved} saved, {failed} failed'**
  String jobCounts(String saved, String failed);

  /// No description provided for @runNowAction.
  ///
  /// In en, this message translates to:
  /// **'Run now'**
  String get runNowAction;

  /// No description provided for @editScheduleAction.
  ///
  /// In en, this message translates to:
  /// **'Edit schedule'**
  String get editScheduleAction;

  /// No description provided for @saveScheduleAction.
  ///
  /// In en, this message translates to:
  /// **'Save schedule'**
  String get saveScheduleAction;

  /// No description provided for @scheduleFrequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get scheduleFrequencyLabel;

  /// No description provided for @frequencyDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get frequencyDaily;

  /// No description provided for @frequencyWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get frequencyWeekly;

  /// No description provided for @frequencyEveryNHours.
  ///
  /// In en, this message translates to:
  /// **'Every few hours'**
  String get frequencyEveryNHours;

  /// No description provided for @scheduleTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time (IST)'**
  String get scheduleTimeLabel;

  /// No description provided for @scheduleDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get scheduleDayLabel;

  /// No description provided for @scheduleIntervalLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeat every'**
  String get scheduleIntervalLabel;

  /// No description provided for @intervalHoursOption.
  ///
  /// In en, this message translates to:
  /// **'{hours} hours'**
  String intervalHoursOption(String hours);

  /// No description provided for @scheduleEnabledLabel.
  ///
  /// In en, this message translates to:
  /// **'Run automatically'**
  String get scheduleEnabledLabel;

  /// No description provided for @scheduleFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'What to pull'**
  String get scheduleFilterTitle;

  /// No description provided for @scheduleFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Pick what to pull. Leave a field on All to pull everything.'**
  String get scheduleFilterHint;

  /// No description provided for @filterStatesLabel.
  ///
  /// In en, this message translates to:
  /// **'States'**
  String get filterStatesLabel;

  /// No description provided for @filterCommoditiesLabel.
  ///
  /// In en, this message translates to:
  /// **'Commodities'**
  String get filterCommoditiesLabel;

  /// No description provided for @filterMarketsLabel.
  ///
  /// In en, this message translates to:
  /// **'Markets'**
  String get filterMarketsLabel;

  /// No description provided for @filterAllOption.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAllOption;

  /// No description provided for @filterSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String filterSelectedCount(int count);

  /// No description provided for @filterSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get filterSearchHint;

  /// No description provided for @filterOptionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'The lists fill after the first full pull. Run now with everything on All to do that.'**
  String get filterOptionsEmpty;

  /// No description provided for @filterOptionsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the choices. Close this and try again.'**
  String get filterOptionsError;

  /// No description provided for @runFilterNote.
  ///
  /// In en, this message translates to:
  /// **'Only this run is filtered. Scheduled runs always pull everything.'**
  String get runFilterNote;

  /// No description provided for @scheduleSaved.
  ///
  /// In en, this message translates to:
  /// **'Schedule saved.'**
  String get scheduleSaved;

  /// No description provided for @runCompleted.
  ///
  /// In en, this message translates to:
  /// **'Run finished. See the last run on the card.'**
  String get runCompleted;

  /// No description provided for @backfillAction.
  ///
  /// In en, this message translates to:
  /// **'Pull past days'**
  String get backfillAction;

  /// No description provided for @backfillPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Market days to pull'**
  String get backfillPickerTitle;

  /// No description provided for @backfillTooLong.
  ///
  /// In en, this message translates to:
  /// **'Pick at most {max} days at a time.'**
  String backfillTooLong(String max);

  /// No description provided for @backfillQueued.
  ///
  /// In en, this message translates to:
  /// **'{days} day(s) queued. Pull down to refresh as they finish.'**
  String backfillQueued(String days);

  /// No description provided for @jobMarketDay.
  ///
  /// In en, this message translates to:
  /// **'Market day: {date}'**
  String jobMarketDay(String date);

  /// No description provided for @jobUnchanged.
  ///
  /// In en, this message translates to:
  /// **'{count} unchanged'**
  String jobUnchanged(String count);

  /// No description provided for @uploadCsvAction.
  ///
  /// In en, this message translates to:
  /// **'Upload CSV'**
  String get uploadCsvAction;

  /// No description provided for @uploadCompleted.
  ///
  /// In en, this message translates to:
  /// **'CSV imported. See the last run on the card.'**
  String get uploadCompleted;

  /// No description provided for @uploadTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 10 MB. Split it by date or state.'**
  String get uploadTooLarge;

  /// No description provided for @jobFromUpload.
  ///
  /// In en, this message translates to:
  /// **'from CSV upload'**
  String get jobFromUpload;

  /// No description provided for @adminAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get adminAllCategories;

  /// No description provided for @runAllAction.
  ///
  /// In en, this message translates to:
  /// **'Run all'**
  String get runAllAction;

  /// No description provided for @categoryRunQueued.
  ///
  /// In en, this message translates to:
  /// **'{count} source(s) queued. Pull down to refresh as they finish.'**
  String categoryRunQueued(String count);

  /// No description provided for @addSourceAction.
  ///
  /// In en, this message translates to:
  /// **'Add source'**
  String get addSourceAction;

  /// No description provided for @editSourceAction.
  ///
  /// In en, this message translates to:
  /// **'Edit source'**
  String get editSourceAction;

  /// No description provided for @sourceCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get sourceCodeLabel;

  /// No description provided for @sourceCodeHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. cpwd-dsr. Cannot be changed later.'**
  String get sourceCodeHint;

  /// No description provided for @sourceCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use lowercase letters, digits and hyphens, starting with a letter.'**
  String get sourceCodeInvalid;

  /// No description provided for @sourceNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sourceNameLabel;

  /// No description provided for @sourceNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get sourceNameRequired;

  /// No description provided for @sourceCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get sourceCategoryLabel;

  /// No description provided for @sourceActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get sourceActiveLabel;

  /// No description provided for @saveSourceAction.
  ///
  /// In en, this message translates to:
  /// **'Save source'**
  String get saveSourceAction;

  /// No description provided for @sourceCreated.
  ///
  /// In en, this message translates to:
  /// **'Source added.'**
  String get sourceCreated;

  /// No description provided for @sourceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Source updated.'**
  String get sourceUpdated;

  /// No description provided for @categoryNoSources.
  ///
  /// In en, this message translates to:
  /// **'No sources in this category yet.'**
  String get categoryNoSources;

  /// No description provided for @csvTemplateAction.
  ///
  /// In en, this message translates to:
  /// **'CSV format'**
  String get csvTemplateAction;

  /// No description provided for @csvTemplateTitle.
  ///
  /// In en, this message translates to:
  /// **'CSV template'**
  String get csvTemplateTitle;

  /// No description provided for @csvTemplateBody.
  ///
  /// In en, this message translates to:
  /// **'Every source accepts a CSV whose first line is this header. Use MolBhav product codes and mandi or supplier codes; location_kind is mandi or supplier; dates as yyyy-MM-dd. Rows for products outside the source\'s category are rejected. Agmarknet also accepts the data.gov.in and portal exports.'**
  String get csvTemplateBody;

  /// No description provided for @csvTemplateCopied.
  ///
  /// In en, this message translates to:
  /// **'Header copied.'**
  String get csvTemplateCopied;

  /// No description provided for @weatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get weatherTitle;

  /// No description provided for @weatherToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get weatherToday;

  /// No description provided for @weatherTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get weatherTomorrow;

  /// No description provided for @weatherSevenDay.
  ///
  /// In en, this message translates to:
  /// **'7-day forecast'**
  String get weatherSevenDay;

  /// No description provided for @weatherSelectDay.
  ///
  /// In en, this message translates to:
  /// **'Select day'**
  String get weatherSelectDay;

  /// No description provided for @weatherStation.
  ///
  /// In en, this message translates to:
  /// **'IMD · {station}'**
  String weatherStation(String station);

  /// No description provided for @weatherRainChance.
  ///
  /// In en, this message translates to:
  /// **'{percent}% rain'**
  String weatherRainChance(String percent);

  /// No description provided for @weatherHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get weatherHumidity;

  /// No description provided for @weatherWind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get weatherWind;

  /// No description provided for @weatherWindValue.
  ///
  /// In en, this message translates to:
  /// **'{speed} km/h'**
  String weatherWindValue(String speed);

  /// No description provided for @weatherTempRange.
  ///
  /// In en, this message translates to:
  /// **'{min}° / {max}°'**
  String weatherTempRange(String min, String max);

  /// No description provided for @weatherTempDegrees.
  ///
  /// In en, this message translates to:
  /// **'{temp}°'**
  String weatherTempDegrees(String temp);

  /// No description provided for @weatherUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String weatherUpdated(String time);

  /// No description provided for @weatherClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get weatherClear;

  /// No description provided for @weatherPartlyCloudy.
  ///
  /// In en, this message translates to:
  /// **'Partly cloudy'**
  String get weatherPartlyCloudy;

  /// No description provided for @weatherCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get weatherCloudy;

  /// No description provided for @weatherRain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get weatherRain;

  /// No description provided for @weatherThunderstorm.
  ///
  /// In en, this message translates to:
  /// **'Thunderstorm'**
  String get weatherThunderstorm;

  /// No description provided for @weatherPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Show weather for your area?'**
  String get weatherPermissionTitle;

  /// No description provided for @weatherPermissionBody.
  ///
  /// In en, this message translates to:
  /// **'MolBhav uses your approximate location once to find the nearest IMD weather station. It stays on this device.'**
  String get weatherPermissionBody;

  /// No description provided for @weatherAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get weatherAllow;

  /// No description provided for @weatherNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get weatherNotNow;

  /// No description provided for @weatherEnableLocation.
  ///
  /// In en, this message translates to:
  /// **'Enable location'**
  String get weatherEnableLocation;

  /// No description provided for @weatherOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get weatherOpenSettings;

  /// No description provided for @weatherNoForecast.
  ///
  /// In en, this message translates to:
  /// **'No forecast'**
  String get weatherNoForecast;

  /// No description provided for @weatherNoForecastBody.
  ///
  /// In en, this message translates to:
  /// **'Allow location to see the weather for your area.'**
  String get weatherNoForecastBody;

  /// No description provided for @weatherServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off. Turn it on to see the weather for your area.'**
  String get weatherServiceOff;

  /// No description provided for @weatherDeniedForever.
  ///
  /// In en, this message translates to:
  /// **'Location permission is blocked. Allow it in settings to see the weather.'**
  String get weatherDeniedForever;

  /// No description provided for @weatherOutOfCoverage.
  ///
  /// In en, this message translates to:
  /// **'No IMD weather station near you.'**
  String get weatherOutOfCoverage;

  /// No description provided for @weatherUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Could not find your location.'**
  String get weatherUnavailable;

  /// No description provided for @alertRuleConditionChange.
  ///
  /// In en, this message translates to:
  /// **'Changes by {percent}% (up or down)'**
  String alertRuleConditionChange(String percent);

  /// No description provided for @savePasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get savePasswordLabel;

  /// No description provided for @savePasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Stored securely on this phone. Turn off on shared phones.'**
  String get savePasswordHint;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @orDivider.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orDivider;

  /// No description provided for @googlePhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'One more step'**
  String get googlePhoneTitle;

  /// No description provided for @googlePhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number. We use it for WhatsApp price alerts and support.'**
  String get googlePhoneSubtitle;

  /// No description provided for @googlePhoneContinue.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get googlePhoneContinue;

  /// No description provided for @googleAccountExists.
  ///
  /// In en, this message translates to:
  /// **'This mobile number already has an account. Log in with your password, then link Google from More.'**
  String get googleAccountExists;

  /// No description provided for @googleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in did not work. Please try again.'**
  String get googleSignInFailed;

  /// No description provided for @googleSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in'**
  String get googleSignInTitle;

  /// No description provided for @googleLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get googleLinked;

  /// No description provided for @googleLinkedAs.
  ///
  /// In en, this message translates to:
  /// **'Linked: {email}'**
  String googleLinkedAs(String email);

  /// No description provided for @googleUnlinkAction.
  ///
  /// In en, this message translates to:
  /// **'Unlink'**
  String get googleUnlinkAction;

  /// No description provided for @googleLinkAction.
  ///
  /// In en, this message translates to:
  /// **'Link Google account'**
  String get googleLinkAction;

  /// No description provided for @googleLinkHint.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google next time instead of your password.'**
  String get googleLinkHint;

  /// No description provided for @googleLinkedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'This Google account is already linked to another MolBhav account.'**
  String get googleLinkedElsewhere;

  /// No description provided for @googleLastSignInMethod.
  ///
  /// In en, this message translates to:
  /// **'Set a password before unlinking Google — it is your only way to sign in.'**
  String get googleLastSignInMethod;

  /// No description provided for @weatherHomePrompt.
  ///
  /// In en, this message translates to:
  /// **'Tap to see the forecast for your area'**
  String get weatherHomePrompt;

  /// No description provided for @weatherHomeLoading.
  ///
  /// In en, this message translates to:
  /// **'Getting the forecast…'**
  String get weatherHomeLoading;

  /// No description provided for @notificationPrefsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your notification settings. Please try again.'**
  String get notificationPrefsSaveFailed;

  /// No description provided for @opportunityTitle.
  ///
  /// In en, this message translates to:
  /// **'{product} is {percent}% cheaper in {market}'**
  String opportunityTitle(String product, String percent, String market);

  /// No description provided for @opportunityHomePrice.
  ///
  /// In en, this message translates to:
  /// **'{market}: {price}'**
  String opportunityHomePrice(String market, String price);

  /// No description provided for @alertLastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last price update: {date} at {price}'**
  String alertLastUpdate(String date, String price);

  /// No description provided for @opportunityLandedPrice.
  ///
  /// In en, this message translates to:
  /// **'Landed price: {price}'**
  String opportunityLandedPrice(String price);

  /// No description provided for @opportunityMeta.
  ///
  /// In en, this message translates to:
  /// **'{percent}% cheaper than {market} after costs'**
  String opportunityMeta(String percent, String market);

  /// No description provided for @adminFindOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Find opportunities now'**
  String get adminFindOpportunities;

  /// No description provided for @adminOpportunitiesResult.
  ///
  /// In en, this message translates to:
  /// **'{found} new opportunities ({compared} watchlist items compared)'**
  String adminOpportunitiesResult(int found, int compared);

  /// No description provided for @adminOpportunitiesFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t run the opportunity scan.'**
  String get adminOpportunitiesFailed;

  /// No description provided for @alertRuleDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete this alert. Please try again.'**
  String get alertRuleDeleteFailed;

  /// No description provided for @homeOpportunityPosition.
  ///
  /// In en, this message translates to:
  /// **'Opportunity {index} of {count}'**
  String homeOpportunityPosition(int index, int count);

  /// No description provided for @comparisonMarketsSelected.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} markets'**
  String comparisonMarketsSelected(int count, int total);

  /// No description provided for @comparisonChooseMarkets.
  ///
  /// In en, this message translates to:
  /// **'Choose markets'**
  String get comparisonChooseMarkets;

  /// No description provided for @searchMarketsHint.
  ///
  /// In en, this message translates to:
  /// **'Search markets'**
  String get searchMarketsHint;

  /// No description provided for @selectAllAction.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAllAction;

  /// No description provided for @clearSelectionAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearSelectionAction;

  /// No description provided for @applyAction.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyAction;

  /// No description provided for @comparisonShowAll.
  ///
  /// In en, this message translates to:
  /// **'Show all {count} markets'**
  String comparisonShowAll(int count);

  /// No description provided for @comparisonShowFewer.
  ///
  /// In en, this message translates to:
  /// **'Show fewer'**
  String get comparisonShowFewer;

  /// No description provided for @opportunitiesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No buying opportunities yet. One appears when a product on your watchlist is at least 10% cheaper in another market after costs.'**
  String get opportunitiesEmpty;

  /// No description provided for @opportunityShareText.
  ///
  /// In en, this message translates to:
  /// **'{product}: {price}/{unit} at {market} — {saving} cheaper on {quantity} than {reference} (after costs). Found on MolBhav.'**
  String opportunityShareText(
    String product,
    String price,
    String unit,
    String market,
    String saving,
    String quantity,
    String reference,
  );

  /// No description provided for @editQuantityTitle.
  ///
  /// In en, this message translates to:
  /// **'Required quantity'**
  String get editQuantityTitle;

  /// No description provided for @editQuantityHelper.
  ///
  /// In en, this message translates to:
  /// **'Recalculates the saving for this quantity.'**
  String get editQuantityHelper;

  /// No description provided for @dataSourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Data sources & disclaimer'**
  String get dataSourcesTitle;

  /// No description provided for @dataSourcesDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'MolBhav is an independent app. It does not represent any government body, and it is not run by, affiliated with or endorsed by one.'**
  String get dataSourcesDisclaimer;

  /// No description provided for @dataSourcesNote.
  ///
  /// In en, this message translates to:
  /// **'Mandi prices shown in this app come from public data published by the Government of India (Agmarknet). Check the official sources below.'**
  String get dataSourcesNote;

  /// No description provided for @dataSourcesOfficial.
  ///
  /// In en, this message translates to:
  /// **'Official sources'**
  String get dataSourcesOfficial;

  /// No description provided for @allDistricts.
  ///
  /// In en, this message translates to:
  /// **'All districts'**
  String get allDistricts;

  /// No description provided for @homeStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Start your watchlist'**
  String get homeStartTitle;

  /// No description provided for @homeStartBody.
  ///
  /// In en, this message translates to:
  /// **'Add the products you buy to see their prices and the best markets here.'**
  String get homeStartBody;

  /// No description provided for @sortWatchlistFirst.
  ///
  /// In en, this message translates to:
  /// **'My watchlist first'**
  String get sortWatchlistFirst;

  /// No description provided for @alertsStateEmpty.
  ///
  /// In en, this message translates to:
  /// **'No alerts for this state yet.'**
  String get alertsStateEmpty;

  /// No description provided for @alertsShowAllStates.
  ///
  /// In en, this message translates to:
  /// **'Show all states'**
  String get alertsShowAllStates;

  /// No description provided for @allStatesLabel.
  ///
  /// In en, this message translates to:
  /// **'All states'**
  String get allStatesLabel;

  /// No description provided for @whatsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNewTitle;

  /// No description provided for @whatsNewWatchlist.
  ///
  /// In en, this message translates to:
  /// **'Watchlist products now show first'**
  String get whatsNewWatchlist;

  /// No description provided for @whatsNewLocation.
  ///
  /// In en, this message translates to:
  /// **'Markets and alerts open on your location'**
  String get whatsNewLocation;

  /// No description provided for @whatsNewHome.
  ///
  /// In en, this message translates to:
  /// **'A simpler start on the home screen'**
  String get whatsNewHome;

  /// No description provided for @whatsNewEstimator.
  ///
  /// In en, this message translates to:
  /// **'Easier to read cost estimator'**
  String get whatsNewEstimator;

  /// No description provided for @whatsNewAds.
  ///
  /// In en, this message translates to:
  /// **'Watch an ad to unlock more'**
  String get whatsNewAds;

  /// No description provided for @unlockWatchlistBodyAdsOnly.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to add {slots} more items.'**
  String unlockWatchlistBodyAdsOnly(int slots);

  /// No description provided for @unlockAlertsBodyAdsOnly.
  ///
  /// In en, this message translates to:
  /// **'Watch a short ad to add {slots} more alerts.'**
  String unlockAlertsBodyAdsOnly(int slots);

  /// No description provided for @unlockReportBodyAdsOnly.
  ///
  /// In en, this message translates to:
  /// **'Watch short ads to get this report free.'**
  String get unlockReportBodyAdsOnly;

  /// No description provided for @unlockLimitUsedAdsOnly.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the free limit for now. Please try again later.'**
  String get unlockLimitUsedAdsOnly;

  /// No description provided for @reportFreeUnlockHintAdsOnly.
  ///
  /// In en, this message translates to:
  /// **'Free plan: unlock price history by watching short ads, a few times a day.'**
  String get reportFreeUnlockHintAdsOnly;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'en',
    'gu',
    'hi',
    'kn',
    'mr',
    'ta',
    'te',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'mr':
      return AppLocalizationsMr();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
