// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'मोलभाव';

  @override
  String get homeBannerTagline => 'सही दाम जानिए।';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get back => 'वापस';

  @override
  String get loading => 'लोड हो रहा है';

  @override
  String get errorNetwork =>
      'इंटरनेट कनेक्शन नहीं है। अपना नेटवर्क जाँचें और फिर से कोशिश करें।';

  @override
  String get errorServer =>
      'हमारी ओर से कुछ गड़बड़ हुई। कृपया फिर से कोशिश करें।';

  @override
  String get errorSession =>
      'आपका सत्र समाप्त हो गया है। कृपया फिर से लॉग इन करें।';

  @override
  String get errorUnexpected => 'कुछ गड़बड़ हो गई। कृपया फिर से कोशिश करें।';

  @override
  String get errorNotFound =>
      'यह जानकारी नहीं मिली। हो सकता है इसे हटा दिया गया हो।';

  @override
  String get errorTooManyRequests =>
      'बहुत ज़्यादा अनुरोध हो गए। कृपया थोड़ी देर बाद फिर से कोशिश करें।';

  @override
  String get errorUnavailable =>
      'सेवा अभी उपलब्ध नहीं है। कृपया थोड़ी देर बाद फिर से कोशिश करें।';

  @override
  String get pageNotFoundTitle => 'पेज नहीं मिला';

  @override
  String get pageNotFoundBody => 'यह पेज मौजूद नहीं है या हटा दिया गया है।';

  @override
  String get goHome => 'होम पर जाएँ';

  @override
  String get taglineTranslation => 'मूल्य समझें। भाव परखें। बेहतर खरीदें।';

  @override
  String get loginTitle => 'अपने मोबाइल से लॉग इन करें';

  @override
  String get loginSubtitle =>
      'आपका नंबर सत्यापित करने के लिए हम 6 अंकों का OTP भेजेंगे।';

  @override
  String get mobileNumberLabel => 'मोबाइल नंबर';

  @override
  String get mobileNumberHint => '98765 43210';

  @override
  String get mobileNumberInvalid => '10 अंकों का सही मोबाइल नंबर डालें।';

  @override
  String get sendOtp => 'OTP भेजें';

  @override
  String get appLanguage => 'ऐप की भाषा';

  @override
  String get loginPrivacyNote =>
      'आपका नंबर सिर्फ़ लॉग इन के लिए इस्तेमाल होता है।';

  @override
  String get otpTitle => 'OTP डालें';

  @override
  String otpSentTo(String phone) {
    return '$phone पर भेजा गया';
  }

  @override
  String get otpChangeNumber => 'बदलें';

  @override
  String otpResendIn(String time) {
    return '$time में OTP दोबारा भेजें';
  }

  @override
  String get otpResend => 'OTP दोबारा भेजें';

  @override
  String get otpResent => 'नया OTP भेज दिया गया है।';

  @override
  String get otpVerify => 'सत्यापित करें और आगे बढ़ें';

  @override
  String get otpInvalid => 'OTP गलत है या उसकी समय-सीमा खत्म हो गई है।';

  @override
  String get otpFieldLabel => 'वन-टाइम पासवर्ड';

  @override
  String get profileTitle => 'आपका व्यवसाय';

  @override
  String get profileStep =>
      'चरण 1 / 2 · इससे हम आपको उन बाज़ारों के भाव दिखा पाते हैं जहाँ से आप खरीदते हैं।';

  @override
  String get businessTypeLabel => 'व्यवसाय का प्रकार';

  @override
  String get stateLabel => 'राज्य';

  @override
  String get districtLabel => 'ज़िला';

  @override
  String get selectPlaceholder => 'चुनें';

  @override
  String get selectStateFirst => 'पहले राज्य चुनें';

  @override
  String get preferredLanguageLabel => 'पसंदीदा भाषा';

  @override
  String get preferredLanguageHelper =>
      'अलर्ट, WhatsApp संदेश और रिपोर्ट इसी भाषा में होंगे।';

  @override
  String get districtsLoadError => 'ज़िले लोड नहीं हो सके।';

  @override
  String get continueAction => 'आगे बढ़ें';

  @override
  String get selectCategoryTitle => 'श्रेणी चुनें';

  @override
  String get selectCategorySubtitle =>
      'शुरू करने के लिए अपनी खरीद श्रेणियाँ चुनें। आप बाद में और जोड़ सकते हैं।';

  @override
  String continueSelected(int count) {
    return 'आगे बढ़ें ($count चुनी गईं)';
  }

  @override
  String get categoryComingSoon => 'जल्द आ रहा है';

  @override
  String get categoriesEmpty => 'अभी कोई श्रेणी उपलब्ध नहीं है।';

  @override
  String get navHome => 'होम';

  @override
  String get navMarkets => 'बाज़ार';

  @override
  String get navWatchlist => 'वॉचलिस्ट';

  @override
  String get navOpportunities => 'अवसर';

  @override
  String get navAlerts => 'अलर्ट';

  @override
  String get navMore => 'और';

  @override
  String get priceUp => 'भाव बढ़ा';

  @override
  String get priceDown => 'भाव घटा';

  @override
  String get priceFlat => 'कोई बदलाव नहीं';

  @override
  String timeToday(String time) {
    return 'आज, $time';
  }

  @override
  String timeYesterday(String time) {
    return 'कल, $time';
  }

  @override
  String timeOnDate(String date, String time) {
    return '$date, $time';
  }

  @override
  String updatedAt(String when) {
    return 'अपडेट: $when';
  }

  @override
  String get priceDataDelayed =>
      'बाज़ार भाव आने में देरी हो सकती है — हमारे डेटा स्रोत में समस्या है।';

  @override
  String get priceDataDismiss => 'बंद करें';

  @override
  String get greetingMorning => 'सुप्रभात,';

  @override
  String get greetingAfternoon => 'नमस्ते,';

  @override
  String get greetingEvening => 'शुभ संध्या,';

  @override
  String get homeSubtitle =>
      'आज अपने व्यवसाय के लिए खरीद का सबसे अच्छा अवसर खोजें।';

  @override
  String get homeBuyingToday => 'आज आप क्या खरीद रहे हैं?';

  @override
  String get homeTopOpportunities => 'आज के प्रमुख अवसर';

  @override
  String get viewAll => 'सभी देखें';

  @override
  String get homeMyWatchlist => 'मेरी वॉचलिस्ट';

  @override
  String get compareMarkets => 'बाज़ारों की तुलना करें';

  @override
  String get alertsLabel => 'अलर्ट';

  @override
  String bestPriceIn(String market) {
    return '$market में सबसे अच्छा भाव';
  }

  @override
  String get homeNoOpportunity => 'अभी कोई नया अवसर नहीं है।';

  @override
  String get watchlistPriceNote =>
      'आपके राज्य के बाज़ारों का बीच का भाव (राज्य में भाव न होने पर सभी बाज़ारों का)।';

  @override
  String get watchlistEmpty => 'आपकी वॉचलिस्ट खाली है।';

  @override
  String get marketComparisonTitle => 'बाज़ार तुलना';

  @override
  String get share => 'शेयर करें';

  @override
  String get commodityLabel => 'वस्तु';

  @override
  String get marketsLabel => 'बाज़ार';

  @override
  String get columnMarket => 'बाज़ार';

  @override
  String columnPricePer(String unit) {
    return 'भाव (₹/$unit)';
  }

  @override
  String get columnChange => 'बदलाव';

  @override
  String arrivals(String quantity) {
    return 'आवक $quantity';
  }

  @override
  String bestMarket(String market) {
    return 'सबसे अच्छा बाज़ार · $market';
  }

  @override
  String lowerThanYourMarket(String amount, String market) {
    return '$market (आपका बाज़ार) से $amount कम';
  }

  @override
  String get comparisonAllStates => 'सभी राज्य: 100 सबसे सस्ते';

  @override
  String get comparisonEmpty => 'इन बाज़ारों के भाव अभी उपलब्ध नहीं हैं।';

  @override
  String get browseByMandi => 'मंडी के अनुसार देखें';

  @override
  String get browseByCommodity => 'वस्तु के अनुसार देखें';

  @override
  String get mandiLabel => 'मंडी';

  @override
  String get mandiPricesHint =>
      'ताज़ा भाव देखने के लिए राज्य, ज़िला और मंडी चुनें।';

  @override
  String get mandiPricesEmpty => 'इस मंडी के हाल के भाव उपलब्ध नहीं हैं।';

  @override
  String get mandisEmpty => 'इस ज़िले में अभी कोई मंडी नहीं है।';

  @override
  String priceDate(String date) {
    return 'भाव दिनांक: $date';
  }

  @override
  String get priceTrendsTitle => 'भाव का रुझान';

  @override
  String get createAlertAction => 'अलर्ट बनाएँ';

  @override
  String trendTitle(String commodity, String market, String unit) {
    return '$commodity — $market (₹/$unit)';
  }

  @override
  String get statMin => 'न्यूनतम';

  @override
  String get statModal => 'मॉडल';

  @override
  String get statMax => 'अधिकतम';

  @override
  String get relatedMarkets => 'संबंधित बाज़ार';

  @override
  String get trendCompareToday => 'आज दूसरे बाज़ारों से तुलना';

  @override
  String get trendSummaryTitle => 'आज का भाव';

  @override
  String get trendVsYesterday => 'कल से';

  @override
  String get trendVsWeek => 'पिछले हफ़्ते से';

  @override
  String get trendVsMonth => 'पिछले महीने से';

  @override
  String get trendLowest => 'सबसे कम';

  @override
  String get trendAverage => 'औसत';

  @override
  String get trendHighest => 'सबसे ज़्यादा';

  @override
  String get trendBuyTitle => 'खरीदने का सही समय';

  @override
  String trendBuyLow(String percent) {
    return 'खरीदने का अच्छा समय: हाल के औसत से $percent% कम।';
  }

  @override
  String trendBuyHigh(String percent) {
    return 'अभी भाव ऊँचा है: हाल के औसत से $percent% ज़्यादा। जितना ज़रूरी हो उतना ही खरीदें।';
  }

  @override
  String get trendBuyFair => 'ठीक भाव, हाल के औसत के करीब।';

  @override
  String get trendBuyUnknown => 'अभी भाव इतिहास कम है, इसलिए कुछ कह नहीं सकते।';

  @override
  String trendBuyWeekday(String day) {
    return '$day आमतौर पर सबसे सस्ता दिन होता है।';
  }

  @override
  String get trendTableTitle => 'रोज़ का भाव';

  @override
  String get columnDate => 'तारीख';

  @override
  String get trendRelatedProducts => 'संबंधित उत्पाद';

  @override
  String get trendAlertTitle => 'भाव गिरने पर सूचना पाएँ';

  @override
  String trendAlertBody(String product, String market) {
    return '$market में $product का अलर्ट लगाएँ, हम आपको बताएँगे।';
  }

  @override
  String get trendEstimateTitle => 'झटपट लागत अनुमान';

  @override
  String trendEstimateResult(String total, String rate) {
    return '$rate पर लगभग $total';
  }

  @override
  String get trendEstimateOpen => 'लागत अनुमान खोलें';

  @override
  String trendStaleNote(String date, String price) {
    return 'इस बाज़ार से हाल में भाव नहीं आया। आखिरी भाव: $date को $price।';
  }

  @override
  String get trendsEmpty =>
      'इस अवधि का भाव इतिहास उपलब्ध नहीं है। दूसरा बाज़ार, उत्पाद या अवधि चुनें।';

  @override
  String get trendProductLabel => 'उत्पाद';

  @override
  String get trendMarketLabel => 'बाज़ार';

  @override
  String get trendUnlockTitle => '90 दिन और 1 साल के ट्रेंड खोलें';

  @override
  String get trendUnlockBody =>
      'अगले 24 घंटे के लिए 90 दिन और 1 साल का भाव इतिहास देखने हेतु एक छोटा विज्ञापन देखें।';

  @override
  String get trendUnlockWatch => 'विज्ञापन देखें';

  @override
  String get trendUnlockFailed =>
      'विज्ञापन पूरा नहीं हुआ, इसलिए लंबी अवधियाँ बंद रहेंगी।';

  @override
  String get buyingOpportunityTitle => 'खरीद का अवसर';

  @override
  String get editRequirement => 'ज़रूरत बदलें';

  @override
  String requirementLine(String quantity, String place) {
    return 'आवश्यक मात्रा · $quantity · $place में डिलीवरी';
  }

  @override
  String get bestPriceBadge => 'सबसे अच्छा भाव';

  @override
  String get potentialDifference => 'संभावित अंतर';

  @override
  String differenceCaption(String quantity, String market) {
    return '$quantity पर, $market में खरीदने की तुलना में';
  }

  @override
  String get howCalculated => 'हमने यह कैसे निकाला';

  @override
  String calculationLine(
    String reference,
    String best,
    String quantity,
    String total,
  ) {
    return '($reference − $best) × $quantity = $total। दूसरे जिलों के भाव में भाड़ा और हैंडलिंग शामिल है।';
  }

  @override
  String viewMarketPrices(String market) {
    return '$market के भाव देखें';
  }

  @override
  String get watchlistTitle => 'मेरी वॉचलिस्ट';

  @override
  String get search => 'खोजें';

  @override
  String get addItem => 'आइटम जोड़ें';

  @override
  String get sortLabel => 'क्रम';

  @override
  String get sortPriceLow => 'भाव: कम से ज़्यादा';

  @override
  String get sortPriceHigh => 'भाव: ज़्यादा से कम';

  @override
  String get sortName => 'नाम: क्रम से';

  @override
  String get sortNewest => 'नए पहले';

  @override
  String get sortOldest => 'पुराने पहले';

  @override
  String get sortAdded => 'हाल में जोड़े';

  @override
  String get sortRise => 'सबसे ज़्यादा बढ़त';

  @override
  String get sortFall => 'सबसे ज़्यादा गिरावट';

  @override
  String get filterLatestDay => 'सिर्फ़ ताज़ा दिन';

  @override
  String get filterBelowMiddle => 'बीच के भाव से कम';

  @override
  String get filterPerKg => 'प्रति किलो';

  @override
  String get filterPerQuintal => 'प्रति क्विंटल';

  @override
  String get searchItemsHint => 'खोजें';

  @override
  String get sortNameReverse => 'नाम: उल्टे क्रम से';

  @override
  String get filterAll => 'सभी';

  @override
  String alertBelow(String price) {
    return '$price से नीचे अलर्ट';
  }

  @override
  String alertAbove(String price) {
    return '$price से ऊपर अलर्ट';
  }

  @override
  String get alertsTitle => 'अलर्ट';

  @override
  String get alertSettings => 'अलर्ट सेटिंग';

  @override
  String get filterPriceSignals => 'भाव संकेत';

  @override
  String get filterOpportunities => 'अवसर';

  @override
  String get kindSignal => 'भाव संकेत';

  @override
  String get kindOpportunity => 'अवसर';

  @override
  String get kindSpike => 'भाव में उछाल';

  @override
  String get sentOnWhatsApp => 'WhatsApp पर भेजा गया';

  @override
  String get sentAsPush => 'पुश सूचना';

  @override
  String get viewOpportunity => 'अवसर देखें';

  @override
  String get viewDetails => 'विवरण देखें';

  @override
  String get alertsEmpty => 'अभी कोई अलर्ट नहीं है।';

  @override
  String get createAlertTitle => 'अलर्ट बनाएँ';

  @override
  String get productLabel => 'उत्पाद';

  @override
  String get marketLabel => 'बाज़ार';

  @override
  String get reportDownloadedNotice => 'रिपोर्ट डाउनलोड हो गई';

  @override
  String get estimateMarketLabel => 'बाज़ार का भाव';

  @override
  String get estimateCheapestMarket => 'सबसे सस्ता बाज़ार';

  @override
  String get notifyWhen => 'मुझे सूचित करें जब भाव';

  @override
  String get conditionBelow => 'इससे नीचे जाए';

  @override
  String get conditionAbove => 'इससे ऊपर जाए';

  @override
  String get conditionPercent => '% में बदले';

  @override
  String get priceLabel => 'भाव';

  @override
  String get changeLabel => 'बदलाव';

  @override
  String currentPriceIn(String market, String price) {
    return '$market में मौजूदा भाव: $price';
  }

  @override
  String get sendVia => 'अलर्ट भेजें';

  @override
  String get pushNotification => 'पुश सूचना';

  @override
  String get whatsapp => 'WhatsApp';

  @override
  String whatsappTarget(String phone, String language) {
    return '$phone · $language में';
  }

  @override
  String get saveAlert => 'अलर्ट सहेजें';

  @override
  String get alertSaved => 'अलर्ट सहेजा गया।';

  @override
  String get costEstimatorTitle => 'लागत अनुमान';

  @override
  String get materialLabel => 'सामग्री';

  @override
  String get quantityLabel => 'मात्रा';

  @override
  String get unitLabel => 'इकाई';

  @override
  String get deliverToLabel => 'डिलीवरी स्थान';

  @override
  String get estimatedCost => 'अनुमानित लागत';

  @override
  String estimateCaption(
    String quantity,
    String unit,
    String price,
    String source,
  ) {
    return '$quantity $unit × $price (सबसे कम बेंचमार्क, $source)';
  }

  @override
  String estimateSavings(String amount, String average) {
    return 'ज़िले के औसत $average की तुलना में $amount की बचत। भाड़ा, हैंडलिंग और GST शामिल नहीं हैं।';
  }

  @override
  String get columnSource => 'स्रोत';

  @override
  String columnRupeePer(String unit) {
    return '₹/$unit';
  }

  @override
  String get saveEstimate => 'अनुमान सहेजें';

  @override
  String get estimateSaved => 'अनुमान सहेजा गया।';

  @override
  String get estimatePrompt => 'अनुमानित लागत देखने के लिए मात्रा डालें।';

  @override
  String get reportsTitle => 'रिपोर्ट';

  @override
  String thisWeek(String range) {
    return 'इस सप्ताह · $range';
  }

  @override
  String potentialSavingsFound(String amount) {
    return '$amount की संभावित बचत मिली';
  }

  @override
  String weekStats(String items, String alerts, String opportunities) {
    return '$items वॉचलिस्ट आइटम · $alerts अलर्ट · $opportunities अवसर';
  }

  @override
  String downloadPdf(String language) {
    return 'PDF डाउनलोड करें ($language)';
  }

  @override
  String get weeklySummaries => 'साप्ताहिक सारांश';

  @override
  String summaryTitle(String range) {
    return '$range सारांश';
  }

  @override
  String summaryMeta(String language, String pages) {
    return 'PDF · $language · $pages पेज';
  }

  @override
  String get exportsTitle => 'एक्सपोर्ट';

  @override
  String get proBadge => 'Pro';

  @override
  String get download => 'डाउनलोड';

  @override
  String get reportsEmpty => 'अभी कोई रिपोर्ट नहीं है।';

  @override
  String get moreTitle => 'और';

  @override
  String get molbhavPro => 'मोलभाव Pro';

  @override
  String get proSubtitle => 'उन्नत अलर्ट, एक्सपोर्ट, 1 साल का इतिहास';

  @override
  String pricePerMonth(String price) {
    return '$price/माह';
  }

  @override
  String get myCategories => 'मेरी श्रेणियाँ';

  @override
  String get languageLabel => 'भाषा';

  @override
  String get pushNotifications => 'पुश सूचनाएँ';

  @override
  String get whatsappAlerts => 'WhatsApp अलर्ट';

  @override
  String get helpSupport => 'सहायता';

  @override
  String get logOut => 'लॉग आउट';

  @override
  String placeLine(String district, String state) {
    return '$district, $state';
  }

  @override
  String get choosePlanTitle => 'अपना प्लान चुनें';

  @override
  String get currentPlan => 'मौजूदा प्लान';

  @override
  String get perMonth => '/ माह';

  @override
  String get perYear => '/ वर्ष';

  @override
  String upgradeTo(String plan) {
    return '$plan में अपग्रेड करें';
  }

  @override
  String get cancelAnytime => 'कभी भी रद्द करें। कीमतों में GST शामिल है।';

  @override
  String freightLabel(String unit) {
    return 'भाड़ा (₹ प्रति $unit)';
  }

  @override
  String get handlingLabel => 'लोडिंग और हैंडलिंग (₹, कुल)';

  @override
  String get landedOptionalHelper =>
      'वैकल्पिक। यह इसी फ़ोन पर निकाला जाता है और अनुमान के साथ सहेजा नहीं जाता।';

  @override
  String get landedCostTitle => 'डिलीवरी सहित कुल लागत';

  @override
  String landedBreakdown(String goods, String freight, String handling) {
    return 'माल $goods + भाड़ा $freight + हैंडलिंग $handling';
  }

  @override
  String get suppliersTitle => 'सप्लायर';

  @override
  String get suppliersSubtitle => 'क्षेत्रीय सप्लायर और हब, कॉल बटन के साथ';

  @override
  String get suppliersSearchHint => 'नाम से सप्लायर खोजें';

  @override
  String get suppliersEmpty => 'कोई सप्लायर नहीं मिला।';

  @override
  String get supplierCall => 'कॉल करें';

  @override
  String get supplierCallFailed => 'फ़ोन ऐप नहीं खुल सका।';

  @override
  String get permissionsTitle => 'कुछ अनुमतियाँ दें';

  @override
  String get permissionsIntro =>
      'इन दो अनुमतियों के साथ मोलभाव सबसे अच्छा काम करता है। आपका फ़ोन हर एक के लिए पूछेगा।';

  @override
  String get permissionsIntroNotifications =>
      'सूचनाएँ चालू होने पर मोलभाव सबसे अच्छा काम करता है। आपका फ़ोन आपसे पूछेगा।';

  @override
  String get permissionsNotificationsTitle => 'सूचनाएँ';

  @override
  String get permissionsNotificationsBody =>
      'भाव अलर्ट और खरीदारी के मौके, जैसे ही वे आएँ।';

  @override
  String get permissionsLocationTitle => 'स्थान';

  @override
  String get permissionsLocationBody =>
      'आपके इलाके का मौसम दिखाने के लिए। सिर्फ़ अनुमानित स्थान इस्तेमाल होता है।';

  @override
  String get permissionsAllow => 'अनुमति दें';

  @override
  String get permissionsNotNow => 'अभी नहीं';

  @override
  String get permissionsChangeLater =>
      'आप इसे कभी भी फ़ोन की सेटिंग में बदल सकते हैं।';

  @override
  String get adminMarketsAddAll => 'फ़ीड के सभी बाज़ार जोड़ें';

  @override
  String get adminMarketsAddAllHint =>
      'या सभी राज्य और बाज़ार एक साथ जोड़ें। जो राज्य कैटलॉग में नहीं हैं, वे बना दिए जाते हैं।';

  @override
  String get adminMarketsAddAllTitle => 'सभी बाज़ार जोड़ें?';

  @override
  String get adminMarketsAddAllBody =>
      'पिछले पूरे डेटा अपडेट के हर राज्य और बाज़ार को कैटलॉग में जोड़ा जाएगा, जो हज़ार से ज़्यादा बाज़ार हो सकते हैं। जो पहले से हैं उन्हें छुआ नहीं जाएगा। इसमें थोड़ा समय लगता है।';

  @override
  String get adminMarketsAddAllConfirm => 'सभी जोड़ें';

  @override
  String adminMarketsAllDone(int markets, int states) {
    return '$markets बाज़ार और $states राज्य जोड़े गए';
  }

  @override
  String adminMarketsAllDetail(int already, int other) {
    return '$already पहले से थे, $other नहीं जोड़े जा सके (ज़िला नहीं या अमान्य नाम)।';
  }

  @override
  String get forgotPasswordAction => 'पासवर्ड भूल गए?';

  @override
  String get forgotPasswordTitle => 'पासवर्ड भूल गए';

  @override
  String get forgotPasswordIntro =>
      'अपना मोबाइल नंबर डालें। हम उस पर एक कोड भेजेंगे।';

  @override
  String forgotPasswordSent(String number) {
    return '$number पर भेजा गया कोड डालें और नया पासवर्ड चुनें।';
  }

  @override
  String get forgotPasswordSendCode => 'कोड भेजें';

  @override
  String get forgotPasswordCode => 'कोड';

  @override
  String get forgotPasswordCodeRequired => 'कोड डालें।';

  @override
  String get forgotPasswordReset => 'नया पासवर्ड सेट करें';

  @override
  String get forgotPasswordResend => 'कोड दोबारा भेजें';

  @override
  String get forgotPasswordChangeNumber => 'दूसरा नंबर डालें';

  @override
  String get copyAction => 'कॉपी करें';

  @override
  String get doneAction => 'हो गया';

  @override
  String get adminUserResetPasswordAction => 'पासवर्ड रीसेट करें';

  @override
  String get adminUserResetPasswordTitle =>
      'इस उपयोगकर्ता का पासवर्ड रीसेट करें?';

  @override
  String get adminUserResetPasswordBody =>
      'एक नया रैंडम पासवर्ड बनेगा और पुराना बंद हो जाएगा। आपको यह सिर्फ़ एक बार दिखेगा। इसे उपयोगकर्ता को दें और उनसे इसे बदलने को कहें।';

  @override
  String get adminUserResetPasswordConfirm => 'रीसेट करें';

  @override
  String get adminUserResetPasswordDone => 'नया पासवर्ड';

  @override
  String get adminUserResetPasswordShownOnce =>
      'सिर्फ़ एक बार दिखेगा। इसे उपयोगकर्ता को सामने या फ़ोन पर बताएँ।';

  @override
  String get deleteAccountTitle => 'खाता हटाएँ';

  @override
  String get deleteAccountSubtitle => 'अपना खाता और जानकारी हमेशा के लिए हटाएँ';

  @override
  String get deleteAccountWarning =>
      'इससे आपका खाता, प्रोफ़ाइल, वॉचलिस्ट, अलर्ट, रिपोर्ट और सहायता संदेश हमेशा के लिए हट जाएँगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String get deleteAccountConfirmTitle => 'क्या खाता हटाना है?';

  @override
  String get deleteAccountConfirmBody =>
      'आपकी जानकारी हमेशा के लिए हट जाएगी। इसे वापस नहीं लाया जा सकता।';

  @override
  String get deleteAccountAction => 'मेरा खाता हटाएँ';

  @override
  String get deleteAccountDone => 'आपका खाता हटा दिया गया है।';

  @override
  String get adminFeatureSubscriptions => 'सशुल्क प्लान';

  @override
  String get adminFeatureSubscriptionsHint =>
      'सदस्यता और प्लान स्क्रीन, और भुगतान';

  @override
  String get notificationView => 'देखें';

  @override
  String get changePasswordTitle => 'पासवर्ड बदलें';

  @override
  String get changePasswordSubtitle => 'लॉग इन के लिए नया पासवर्ड चुनें';

  @override
  String get currentPasswordLabel => 'मौजूदा पासवर्ड';

  @override
  String get currentPasswordRequired => 'अपना मौजूदा पासवर्ड दर्ज करें।';

  @override
  String get newPasswordLabel => 'नया पासवर्ड';

  @override
  String get passwordsDontMatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get passwordSameAsCurrent => 'मौजूदा पासवर्ड से अलग पासवर्ड चुनें।';

  @override
  String get changePasswordAction => 'पासवर्ड बदलें';

  @override
  String get passwordChanged =>
      'पासवर्ड बदल दिया गया। कृपया दोबारा लॉग इन करें।';

  @override
  String landedPerUnit(String amount, String unit) {
    return 'डिलीवरी सहित $amount प्रति $unit';
  }

  @override
  String get yourNameLabel => 'आपका नाम';

  @override
  String get yourNameHint => 'जैसे रमेश पाटिल';

  @override
  String get nameErrorLength => '2–60 अक्षर लिखें।';

  @override
  String get nameErrorCharacters =>
      'केवल अक्षर, स्पेस और . \' - का उपयोग करें।';

  @override
  String get addYourName => 'अपना नाम जोड़ें';

  @override
  String get addToWatchlist => 'वॉचलिस्ट में जोड़ें';

  @override
  String get addToWatchlistTitle => 'वॉचलिस्ट में जोड़ें';

  @override
  String get removeFromWatchlist => 'वॉचलिस्ट से हटाएं';

  @override
  String get addedToWatchlist => 'वॉचलिस्ट में जोड़ा गया।';

  @override
  String get alreadyInWatchlist => 'पहले से वॉचलिस्ट में है।';

  @override
  String removedFromWatchlist(String name) {
    return '$name वॉचलिस्ट से हटाया गया।';
  }

  @override
  String get undo => 'वापस लें';

  @override
  String get searchWatchlistHint => 'अपनी वॉचलिस्ट खोजें';

  @override
  String get searchProductsHint => 'उत्पाद खोजें';

  @override
  String get noMatches => 'आपकी खोज से कुछ नहीं मिला।';

  @override
  String get categoryLabel => 'श्रेणी';

  @override
  String get allVarieties => 'सभी किस्में';

  @override
  String get quickCostEstimate => 'लागत अनुमान';

  @override
  String get estimateSavedLabel => 'सहेजा गया';

  @override
  String get unitLockedHelper => 'कीमतें इसी इकाई में हैं।';

  @override
  String get anyDistrict => 'कोई भी ज़िला';

  @override
  String get estimateNoPrices =>
      'यहाँ इस सामग्री की हाल की कीमतें नहीं हैं। दूसरा ज़िला या सामग्री चुनें।';

  @override
  String estimateSavingsVsAverage(String amount, String average) {
    return 'तुलना किए गए स्थानों के औसत ($average) से $amount की बचत। लागू शुल्क शामिल।';
  }

  @override
  String get savedEstimates => 'सहेजे गए अनुमान';

  @override
  String get savedEstimatesEmpty => 'अभी कोई सहेजा गया अनुमान नहीं।';

  @override
  String get deleteEstimate => 'अनुमान हटाएं';

  @override
  String get generateReport => 'रिपोर्ट बनाएं';

  @override
  String get reportTypeLabel => 'रिपोर्ट का प्रकार';

  @override
  String get reportWeeklySummaryPdf => 'साप्ताहिक सारांश (PDF)';

  @override
  String get reportPriceHistoryCsv => 'कीमत इतिहास (CSV)';

  @override
  String get reportWeeklySummary => 'साप्ताहिक सारांश';

  @override
  String get reportPriceHistory => 'कीमत इतिहास';

  @override
  String get reportPeriodLabel => 'अवधि';

  @override
  String lastDays(int days) {
    return 'पिछले $days दिन';
  }

  @override
  String get customRange => 'अपनी तारीखें';

  @override
  String get reportLanguageLabel => 'रिपोर्ट की भाषा';

  @override
  String get generate => 'बनाएं';

  @override
  String get reportGenerating => 'बन रही है…';

  @override
  String get reportFailed => 'विफल';

  @override
  String get reportReady => 'आपकी रिपोर्ट तैयार है। डाउनलोड के लिए टैप करें।';

  @override
  String get reportNeedsPro => 'कीमत इतिहास एक्सपोर्ट के लिए मोलभाव Pro चाहिए।';

  @override
  String get yourReports => 'आपकी रिपोर्ट';

  @override
  String get optionalAllMandis => 'सभी मंडियां (वैकल्पिक)';

  @override
  String get allMandis => 'सभी मंडियां';

  @override
  String get csvProNote => 'एक उत्पाद की रोज़ की कीमतें, Excel के लिए तैयार।';

  @override
  String fileSavedNoViewer(String name) {
    return '$name सहेजी गई, पर इसे खोलने वाला कोई ऐप नहीं है।';
  }

  @override
  String alertRose(String product, String percent) {
    return '$product: $percent% बढ़त';
  }

  @override
  String alertDropped(String product, String percent) {
    return '$product: $percent% गिरावट';
  }

  @override
  String alertRoseIn(String product, String percent, String market) {
    return '$market में $product: $percent% बढ़त';
  }

  @override
  String alertDroppedIn(String product, String percent, String market) {
    return '$market में $product: $percent% गिरावट';
  }

  @override
  String alertPreviousPrice(String price) {
    return 'पिछला: $price';
  }

  @override
  String alertCurrentPrice(String price) {
    return 'मौजूदा: $price';
  }

  @override
  String get showAllStates => 'सभी राज्यों की मंडियाँ दिखाएँ';

  @override
  String reportRequestedAt(String dateTime) {
    return 'अनुरोध: $dateTime';
  }

  @override
  String reportGeneratedAt(String dateTime) {
    return 'तैयार हुई: $dateTime';
  }

  @override
  String get reportNotDownloadedYet => 'अभी तक डाउनलोड नहीं हुई';

  @override
  String reportDownloadedAt(String dateTime) {
    return 'डाउनलोड: $dateTime';
  }

  @override
  String get reportReadyLabel => 'तैयार';

  @override
  String get contactUs => 'हमसे संपर्क करें';

  @override
  String get contactWhatsApp => 'WhatsApp पर संदेश भेजें';

  @override
  String get contactCall => 'हमें कॉल करें';

  @override
  String get contactEmail => 'हमें ईमेल करें';

  @override
  String get cannotOpenLink => 'इस डिवाइस पर इसे खोलने वाला कोई ऐप नहीं है।';

  @override
  String get supportWhatsAppPrefill => 'नमस्ते मोलभाव, मुझे इसमें मदद चाहिए:';

  @override
  String get supportEmailSubject => 'मोलभाव सहायता अनुरोध';

  @override
  String get supportEmailIntro => 'कृपया बताएँ कि आपको किस बारे में मदद चाहिए:';

  @override
  String get appVersionLabel => 'ऐप संस्करण';

  @override
  String get accountLabel => 'खाता';

  @override
  String get faqTitle => 'आम सवाल';

  @override
  String get faqEmpty => 'अभी कोई सवाल उपलब्ध नहीं है।';

  @override
  String get raiseTicket => 'टिकट बनाएँ';

  @override
  String get myTickets => 'मेरे टिकट';

  @override
  String get ticketsEmpty => 'आपने अभी तक कोई टिकट नहीं बनाया है।';

  @override
  String get ticketTitle => 'टिकट';

  @override
  String get ticketRaised => 'टिकट बन गया। हम यहीं जवाब देंगे।';

  @override
  String get submitTicket => 'टिकट जमा करें';

  @override
  String get ticketCategoryLabel => 'यह किस बारे में है?';

  @override
  String get ticketCategoryAccount => 'खाता';

  @override
  String get ticketCategoryPayment => 'भुगतान';

  @override
  String get ticketCategoryData => 'भाव और डेटा';

  @override
  String get ticketCategoryOther => 'कुछ और';

  @override
  String get ticketCategorySuggestion => 'सुझाव';

  @override
  String get suggestionBox => 'सुझाव पेटी';

  @override
  String get suggestionBoxSubtitle => 'बताएँ कि MolBhav कैसे बेहतर हो सकता है';

  @override
  String get suggestionIntro =>
      'कोई विचार या छूटी हुई सुविधा बताएँ। हम हर सुझाव पढ़ते हैं, और जवाब आपके टिकट में दिखेगा।';

  @override
  String get suggestionSubjectHint => 'मेरे बाज़ार के प्याज़ के भाव जोड़ें';

  @override
  String get suggestionMessageHint =>
      'अपना विचार और उससे होने वाला फ़ायदा लिखें।';

  @override
  String get sendSuggestion => 'सुझाव भेजें';

  @override
  String get suggestionSent => 'धन्यवाद! आपका सुझाव भेज दिया गया।';

  @override
  String get mySuggestions => 'मेरे सुझाव';

  @override
  String get ticketSubjectLabel => 'विषय';

  @override
  String get ticketSubjectHint => 'APMC पुणे में प्याज़ का भाव गलत दिख रहा है';

  @override
  String ticketSubjectHelper(int count) {
    return 'कम से कम $count अक्षर।';
  }

  @override
  String get ticketMessageLabel => 'संदेश';

  @override
  String get ticketMessageHint => 'बताएँ क्या हुआ और आप क्या उम्मीद कर रहे थे।';

  @override
  String get ticketStatusOpen => 'खुला';

  @override
  String get ticketStatusInProgress => 'प्रक्रिया में';

  @override
  String get ticketStatusResolved => 'हल हो गया';

  @override
  String get ticketStatusClosed => 'बंद';

  @override
  String ticketUpdatedAt(String dateTime) {
    return 'अपडेट: $dateTime';
  }

  @override
  String get ticketAuthorYou => 'आप';

  @override
  String get ticketAuthorSupport => 'सहायता टीम';

  @override
  String get ticketReplyHint => 'जवाब लिखें';

  @override
  String get sendReply => 'जवाब भेजें';

  @override
  String get ticketClosedNotice =>
      'यह टिकट बंद है। मदद चाहिए तो नया टिकट बनाएँ।';

  @override
  String get sharePrice => 'भाव शेयर करें';

  @override
  String get shareModalLabel => 'मॉडल भाव';

  @override
  String shareModalLine(String price) {
    return 'मॉडल: $price';
  }

  @override
  String sharePriceHeadline(String product, String market) {
    return '$market में $product';
  }

  @override
  String shareRange(String min, String max) {
    return 'रेंज: $min – $max';
  }

  @override
  String sourceLine(String source) {
    return 'स्रोत: $source';
  }

  @override
  String get shareImageSaved => 'भाव कार्ड आपके डाउनलोड में सेव हो गया।';

  @override
  String get fromLink => 'शेयर किया गया';

  @override
  String get inviteFriend => 'दोस्त को आमंत्रित करें';

  @override
  String get inviteFriendSubtitle =>
      'मोलभाव को दूसरे खरीदारों के साथ शेयर करें';

  @override
  String get inviteMessage =>
      'मैं खरीदारी से पहले रोज़ मंडी और सामग्री के भाव देखने के लिए मोलभाव इस्तेमाल करता हूँ। आप भी आज़माएँ:';

  @override
  String get myRulesAction => 'मेरे नियम';

  @override
  String get alertRulesTitle => 'मेरे अलर्ट नियम';

  @override
  String get alertRulesEmpty =>
      'अभी कोई अलर्ट नियम नहीं है। नया जोड़ने के लिए “अलर्ट बनाएँ” दबाएँ।';

  @override
  String get alertRuleDeleted => 'अलर्ट नियम हटा दिया गया।';

  @override
  String get alertRuleActiveLabel => 'चालू';

  @override
  String get alertRuleInactiveLabel => 'रुका हुआ';

  @override
  String alertRuleConditionBelow(String price) {
    return 'भाव $price से नीचे';
  }

  @override
  String alertRuleConditionAbove(String price) {
    return 'भाव $price से ऊपर';
  }

  @override
  String alertRuleConditionDrop(String percent) {
    return '$percent% गिरावट';
  }

  @override
  String alertRuleConditionSpike(String percent) {
    return '$percent% उछाल';
  }

  @override
  String get alertRulesEditTitle => 'अलर्ट नियम बदलें';

  @override
  String get alertRulesThresholdPercentLabel => 'सीमा (%)';

  @override
  String alertRulesThresholdPriceLabel(String unit) {
    return 'सीमा (₹/$unit)';
  }

  @override
  String get alertRulesActiveLabel => 'चालू';

  @override
  String get alertRulesCancel => 'रद्द करें';

  @override
  String get alertRulesSave => 'सेव करें';

  @override
  String get changeNumberAction => 'नंबर बदलें';

  @override
  String resendOtpIn(int seconds) {
    return '$seconds सेकंड में OTP दोबारा भेजें';
  }

  @override
  String get resendOtpAction => 'OTP दोबारा भेजें';

  @override
  String otpAutoFillHint(String phone) {
    return '$phone पर भेजा गया OTP डालें';
  }

  @override
  String get notificationSettingsTitle => 'नोटिफिकेशन सेटिंग';

  @override
  String get pushNotificationsLabel => 'पुश नोटिफिकेशन';

  @override
  String get alertPushLabel => 'भाव अलर्ट पुश';

  @override
  String get priceUpdatePushLabel => 'रोज़ाना भाव अपडेट पुश';

  @override
  String get whatsappNotificationsLabel => 'WhatsApp नोटिफिकेशन';

  @override
  String get alertWhatsappLabel => 'WhatsApp पर भाव अलर्ट';

  @override
  String get notificationSettingsAction => 'नोटिफिकेशन सेटिंग';

  @override
  String get monthlyBilling => 'मासिक';

  @override
  String get yearlyBillingPlain => 'वार्षिक';

  @override
  String yearlyBilling(int percent) {
    return 'वार्षिक ($percent% बचाएँ)';
  }

  @override
  String get upgradeToPro => 'Pro में अपग्रेड करें';

  @override
  String get renewPro => 'Pro रिन्यू करें';

  @override
  String get mySubscription => 'मेरी सदस्यता';

  @override
  String subscriptionActive(String date) {
    return 'चालू — $date को रिन्यू होगी';
  }

  @override
  String get subscriptionExpired => 'समाप्त';

  @override
  String get subscriptionCancelled => 'रद्द';

  @override
  String get subscriptionPending => 'भुगतान बाकी';

  @override
  String get subscriptionFree => 'फ़्री प्लान';

  @override
  String get cancelSubscription => 'सदस्यता रद्द करें';

  @override
  String get cancelSubscriptionConfirm =>
      'क्या Pro सदस्यता रद्द करें? Pro सुविधाएँ तुरंत बंद हो जाएँगी और बचे हुए समय का पैसा वापस नहीं होगा।';

  @override
  String get keepSubscription => 'Pro रखें';

  @override
  String get checkoutTitle => 'चेकआउट';

  @override
  String get summaryPlan => 'प्लान';

  @override
  String get summaryDiscount => 'कूपन छूट';

  @override
  String get summaryTotal => 'कुल';

  @override
  String get couponCode => 'कूपन कोड';

  @override
  String couponApplied(String amount) {
    return 'कूपन लग गया! आप $amount बचाएँगे';
  }

  @override
  String get couponInvalid => 'कूपन अमान्य या समाप्त है';

  @override
  String proceedToPay(String amount) {
    return '$amount चुकाएँ';
  }

  @override
  String get confirmingPayment => 'भुगतान की पुष्टि हो रही है…';

  @override
  String get paymentSuccess => 'भुगतान सफल रहा!';

  @override
  String get paymentSuccessMessage =>
      'अब आप Pro सदस्य हैं। सभी प्रीमियम सुविधाओं का आनंद लें।';

  @override
  String get exploreProFeatures => 'Pro सुविधाएँ देखें';

  @override
  String get paymentFailed => 'भुगतान विफल रहा';

  @override
  String get paymentsMobileOnly => 'भुगतान मोबाइल ऐप में उपलब्ध है';

  @override
  String get paymentActivationPending =>
      'भुगतान मिल गया — सक्रियण बाकी है। एक मिनट बाद रिफ्रेश करें।';

  @override
  String get externalWalletUnsupported =>
      'बाहरी वॉलेट समर्थित नहीं हैं। कोई दूसरा भुगतान तरीका चुनें।';

  @override
  String get upgradeToUnlock => 'यह सुविधा खोलने के लिए Pro में अपग्रेड करें';

  @override
  String get seePlans => 'प्लान देखें';

  @override
  String get proFeatureReports => 'भाव इतिहास एक्सपोर्ट (CSV)';

  @override
  String get proFeatureAlerts => 'भाव अलर्ट नियम';

  @override
  String get proFeatureProcurement => 'खरीद लागत अनुमान';

  @override
  String get proFeatureComparison => 'मंडी भाव तुलना';

  @override
  String get freeFeatureBasicPrices => 'रोज़ाना के बुनियादी भाव';

  @override
  String get freeFeatureWatchlist => 'निजी वॉचलिस्ट';

  @override
  String get proFeatureEverythingInFree => 'फ़्री की सभी सुविधाएँ';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get confirmPasswordLabel => 'पासवर्ड दोबारा डालें';

  @override
  String get passwordLoginSubtitle => 'अपना मोबाइल नंबर और पासवर्ड डालें।';

  @override
  String get registerTitle => 'अपना खाता बनाएँ';

  @override
  String get registerSubtitle =>
      'मोबाइल नंबर से लॉग इन करने के लिए पासवर्ड चुनें।';

  @override
  String get loginAction => 'लॉग इन करें';

  @override
  String get createAccountAction => 'खाता बनाएँ';

  @override
  String get switchToRegister => 'मोलभाव पर नए हैं? खाता बनाएँ';

  @override
  String get switchToLogin => 'पहले से खाता है? लॉग इन करें';

  @override
  String get passwordRequired => 'अपना पासवर्ड डालें।';

  @override
  String get passwordTooWeak =>
      'कम से कम 8 अक्षर रखें, जिनमें एक अक्षर और एक अंक हो।';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get invalidCredentials => 'मोबाइल नंबर या पासवर्ड गलत है।';

  @override
  String get accountExists => 'इस नंबर का खाता पहले से है। कृपया लॉग इन करें।';

  @override
  String get useOtpInstead => 'OTP से लॉग इन करें';

  @override
  String get usePasswordInstead => 'पासवर्ड से लॉग इन करें';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get hidePassword => 'पासवर्ड छिपाएँ';

  @override
  String get unlockWatchlistTitle => 'आपकी मुफ़्त वॉचलिस्ट भर गई है';

  @override
  String get unlockAlertsTitle => 'आपने अपने मुफ़्त अलर्ट इस्तेमाल कर लिए हैं';

  @override
  String get unlockReportTitle => 'यह रिपोर्ट अनलॉक करें';

  @override
  String unlockWatchlistBody(int slots) {
    return '$slots और आइटम जोड़ने के लिए एक छोटा विज्ञापन देखें, या असीमित वॉचलिस्ट के लिए Pro लें।';
  }

  @override
  String unlockAlertsBody(int slots) {
    return '$slots और अलर्ट जोड़ने के लिए एक छोटा विज्ञापन देखें, या असीमित अलर्ट के लिए Pro लें।';
  }

  @override
  String get unlockReportBody =>
      'यह रिपोर्ट मुफ़्त पाने के लिए छोटे विज्ञापन देखें, या असीमित रिपोर्ट के लिए Pro लें।';

  @override
  String get unlockLimitUsed =>
      'अभी के लिए मुफ़्त सीमा पूरी हो गई है। असीमित उपयोग के लिए Pro लें।';

  @override
  String get unlockProOnly =>
      'यहाँ विज्ञापन उपलब्ध नहीं हैं। असीमित उपयोग के लिए Pro लें।';

  @override
  String watchAdsButton(num count) {
    final intl.NumberFormat countNumberFormat = intl.NumberFormat.compact(
      locale: localeName,
    );
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString विज्ञापन देखें',
      one: '1 विज्ञापन देखें',
    );
    return '$_temp0';
  }

  @override
  String get goProNoAds => 'Pro लें – कोई विज्ञापन नहीं';

  @override
  String unlockAdProgress(int current, int total) {
    return 'विज्ञापन $current / $total';
  }

  @override
  String get unlockVerifying => 'पुष्टि हो रही है…';

  @override
  String get unlockGranted => 'अनलॉक हो गया! फिर से कोशिश कर रहे हैं…';

  @override
  String get unlockFailed =>
      'हम विज्ञापन की पुष्टि नहीं कर सके। कृपया फिर से कोशिश करें।';

  @override
  String get reportFreeUnlockHint =>
      'मुफ़्त प्लान: छोटे विज्ञापन देखकर दिन में कुछ बार मूल्य इतिहास अनलॉक करें। Pro: असीमित।';

  @override
  String get adsPersonalisedTitle => 'व्यक्तिगत विज्ञापन';

  @override
  String get adsPersonalisedSubtitle =>
      'मोलभाव के आपके उपयोग के आधार पर विज्ञापन दिखाएँ। बंद होने पर भी विज्ञापन दिखेंगे, पर आपके आधार पर नहीं।';

  @override
  String get homeWeatherAnimationTitle => 'होम मौसम एनिमेशन';

  @override
  String get homeWeatherAnimationSubtitle =>
      'होम हेडर के पीछे चलते बादल, बारिश और धूप। बंद होने पर भी मौसम आइकन पर दिखेगा।';

  @override
  String get promotionSponsored => 'प्रायोजित';

  @override
  String get adminSchedulesTitle => 'डेटा अपडेट शेड्यूल';

  @override
  String get adminSchedulesSubtitle => 'सरकारी भाव अपने आप कब लाए जाएँ';

  @override
  String get adminDashboardTitle => 'एडमिन डैशबोर्ड';

  @override
  String get adminAppTitle => 'ऐप प्रबंधन';

  @override
  String get adminTabDashboard => 'डैशबोर्ड';

  @override
  String get adminTabApp => 'ऐप';

  @override
  String get adminTabAds => 'विज्ञापन';

  @override
  String get adminTicketsTitle => 'सपोर्ट टिकट';

  @override
  String get adminSupportSubtitle => 'उपयोगकर्ताओं के टिकट पढ़ें और जवाब दें';

  @override
  String get adminSupportEmpty => 'यहाँ कोई टिकट नहीं है।';

  @override
  String get adminSupportTicketTitle => 'टिकट';

  @override
  String get adminSupportStatus => 'स्थिति';

  @override
  String get adminSupportAuthorUser => 'उपयोगकर्ता';

  @override
  String get adminSupportClosedNotice =>
      'यह टिकट बंद है। इस पर जवाब नहीं दिया जा सकता और इसे दोबारा खोला नहीं जा सकता।';

  @override
  String get adminSupportCloseTitle => 'यह टिकट बंद करें?';

  @override
  String get adminSupportCloseBody =>
      'बंद टिकट अंतिम होता है: कोई उस पर जवाब नहीं दे सकता और उसे दोबारा नहीं खोल सकता। अगर उपयोगकर्ता फिर लिख सकता है तो उसे सुलझा हुआ चिह्नित करें।';

  @override
  String get adminSupportCloseConfirm => 'टिकट बंद करें';

  @override
  String get adminCampaignsTitle => 'कैंपेन';

  @override
  String get adminCampaignsManage => 'कैंपेन प्रबंधित करें';

  @override
  String get adminCampaignsNew => 'नया कैंपेन';

  @override
  String get adminCampaignsEmpty => 'यहाँ कोई कैंपेन नहीं है।';

  @override
  String get adminCampaignEditTitle => 'कैंपेन बदलें';

  @override
  String get adminPlacementHomeFeed => 'होम फ़ीड';

  @override
  String get adminPlacementMandiPrices => 'मंडी भाव';

  @override
  String get adminPlacementMarketComparison => 'बाज़ार तुलना';

  @override
  String get adminCampaignAdvertiser => 'विज्ञापनदाता';

  @override
  String get adminCampaignChooseAdvertiser => 'विज्ञापनदाता चुनें';

  @override
  String get adminCampaignAddAdvertiser => 'विज्ञापनदाता जोड़ें';

  @override
  String get adminCampaignName => 'कैंपेन का नाम';

  @override
  String get adminCampaignPlacement => 'कहाँ दिखेगा';

  @override
  String get adminCampaignAdTitle => 'विज्ञापन';

  @override
  String get adminCampaignHeadline => 'शीर्षक';

  @override
  String get adminCampaignText => 'टेक्स्ट';

  @override
  String get adminCampaignButton => 'बटन का नाम';

  @override
  String get adminCampaignLink => 'बटन का लिंक';

  @override
  String get adminCampaignImage => 'इमेज लिंक (वैकल्पिक)';

  @override
  String get adminCampaignWhenTitle => 'कब चलेगा';

  @override
  String get adminCampaignStarts => 'शुरू';

  @override
  String get adminCampaignEnds => 'खत्म';

  @override
  String get adminCampaignPickDate => 'तारीख चुनें';

  @override
  String get adminCampaignPriority => 'प्राथमिकता';

  @override
  String get adminCampaignPriorityHint =>
      '0 से 100। दो कैंपेन फ़िट हों तो बड़ी संख्या वाला पहले दिखता है।';

  @override
  String get adminCampaignCap => 'रोज़ की दिखने की सीमा (वैकल्पिक)';

  @override
  String get adminCampaignCapHint =>
      'एक दिन में, सभी उपयोगकर्ताओं में मिलाकर, अधिकतम कितनी बार दिखेगा। सीमा न हो तो खाली छोड़ें।';

  @override
  String get adminCampaignAudienceTitle => 'किसे दिखेगा';

  @override
  String get adminCampaignCategories => 'श्रेणियाँ';

  @override
  String get adminCampaignChooseCategories => 'श्रेणियाँ चुनें';

  @override
  String get adminCampaignStates => 'राज्य (कोई न चुनें तो सभी राज्य)';

  @override
  String get adminCampaignPreview => 'पूर्वावलोकन';

  @override
  String adminCampaignStatusTitle(String status) {
    return 'स्थिति: $status';
  }

  @override
  String get adminCampaignActivate => 'चालू करें';

  @override
  String get adminCampaignPause => 'रोकें';

  @override
  String get adminCampaignEnd => 'कैंपेन खत्म करें';

  @override
  String get adminCampaignEndTitle => 'यह कैंपेन खत्म करें?';

  @override
  String get adminCampaignEndBody =>
      'खत्म हुआ कैंपेन हमेशा के लिए दिखना बंद हो जाता है और उसे बदला या दोबारा शुरू नहीं किया जा सकता।';

  @override
  String get adminCampaignEndConfirm => 'कैंपेन खत्म करें';

  @override
  String get adminCampaignEndedNote =>
      'यह कैंपेन खत्म हो चुका है। अब इसे बदला नहीं जा सकता।';

  @override
  String get adminCampaignTargetsReset =>
      'इस कैंपेन का लक्ष्य इस फ़ॉर्म से ज़्यादा बारीक है। सहेजने पर इसके दर्शक यहाँ चुनी श्रेणियों और राज्यों के हो जाएँगे।';

  @override
  String get adminCampaignSave => 'कैंपेन सहेजें';

  @override
  String get adminCampaignCreated =>
      'कैंपेन ड्राफ़्ट के रूप में बना। दिखाना शुरू करने के लिए इसे चालू करें।';

  @override
  String get adminCampaignErrRequired => 'ज़रूरी';

  @override
  String get adminCampaignErrLink => 'https:// से शुरू होने वाला वेब पता लिखें';

  @override
  String get adminCampaignErrDates => 'अंत तारीख शुरुआत से पहले नहीं हो सकती';

  @override
  String get adminCampaignErrPriority => '0 से 100 के बीच पूरी संख्या लिखें';

  @override
  String get adminCampaignErrCap => '1 या उससे अधिक पूरी संख्या लिखें';

  @override
  String get adminCampaignErrCategories => 'कम से कम एक श्रेणी चुनें';

  @override
  String get adminAdvertiserTitle => 'विज्ञापनदाता जोड़ें';

  @override
  String get adminAdvertiserName => 'व्यवसाय का नाम';

  @override
  String get adminAdvertiserContact => 'संपर्क का नाम (वैकल्पिक)';

  @override
  String get adminAdvertiserPhone => 'संपर्क फ़ोन (वैकल्पिक)';

  @override
  String get adminAdvertiserGst => 'GST नंबर (वैकल्पिक, 15 अक्षर)';

  @override
  String get adminAdvertiserSave => 'जोड़ें';

  @override
  String get adminPlansTitle => 'प्लान';

  @override
  String get adminPlansSubtitle => 'सब्सक्रिप्शन प्लान की कीमत और चालू/बंद';

  @override
  String get adminPlansIntro =>
      'कीमत बदलने से नए ग्राहकों से लिया जाने वाला शुल्क बदल जाता है।';

  @override
  String get adminPlansNew => 'नया प्लान';

  @override
  String get adminPlansEmpty => 'अभी कोई प्लान नहीं है।';

  @override
  String get adminPlanEditTitle => 'प्लान बदलें';

  @override
  String get adminPlanCode => 'प्लान कोड';

  @override
  String get adminPlanCodeHint => 'प्लान बनने के बाद बदला नहीं जा सकता।';

  @override
  String get adminPlanName => 'नाम';

  @override
  String get adminPlanPrice => 'कीमत (₹)';

  @override
  String get adminPlanPeriod => 'बिलिंग';

  @override
  String get adminPlanMonthly => 'मासिक';

  @override
  String get adminPlanYearly => 'वार्षिक';

  @override
  String adminPlanPerMonth(String price) {
    return '$price / माह';
  }

  @override
  String adminPlanPerYear(String price) {
    return '$price / वर्ष';
  }

  @override
  String get adminPlanActive => 'खरीदने के लिए उपलब्ध';

  @override
  String get adminPlanOff => 'बंद';

  @override
  String get adminPlanSave => 'प्लान सहेजें';

  @override
  String get adminPlanErrCode => 'अक्षर, अंक, - या _ का उपयोग करें (32 तक)';

  @override
  String get adminPlanErrName => 'ज़रूरी (100 अक्षर तक)';

  @override
  String get adminPlanErrPrice => '149 या 149.50 जैसी कीमत लिखें';

  @override
  String get adminCouponsTitle => 'कूपन';

  @override
  String get adminCouponsSubtitle => 'सब्सक्रिप्शन के लिए छूट कोड';

  @override
  String get adminCouponsNew => 'नया कूपन';

  @override
  String get adminCouponsEmpty => 'अभी कोई कूपन नहीं है।';

  @override
  String get adminCouponCode => 'कूपन कोड';

  @override
  String get adminCouponPercent => 'प्रतिशत छूट';

  @override
  String get adminCouponFixed => 'रकम छूट';

  @override
  String get adminCouponValuePercent => 'प्रतिशत छूट (1 से 100)';

  @override
  String get adminCouponValueFixed => 'छूट की रकम (₹)';

  @override
  String get adminCouponPlan => 'किस पर चलेगा';

  @override
  String get adminCouponAnyPlan => 'कोई भी प्लान';

  @override
  String get adminCouponMin => 'न्यूनतम कीमत (₹, वैकल्पिक)';

  @override
  String get adminCouponMaxUses => 'उपयोग सीमा (वैकल्पिक)';

  @override
  String adminCouponMaxUsesNote(int used) {
    return 'अब तक $used बार उपयोग हुआ। सीमा न हो तो खाली छोड़ें।';
  }

  @override
  String get adminCouponStarts => 'शुरू';

  @override
  String get adminCouponEnds => 'खत्म (वैकल्पिक)';

  @override
  String get adminCouponNoEnd => 'कोई अंतिम तारीख नहीं';

  @override
  String get adminCouponClearEnd => 'अंतिम तारीख हटाएँ';

  @override
  String get adminCouponActive => 'चालू है';

  @override
  String get adminCouponSave => 'कूपन सहेजें';

  @override
  String get adminCouponOff => 'बंद';

  @override
  String get adminCouponExpired => 'समाप्त';

  @override
  String get adminCouponUsedUp => 'पूरा उपयोग हो गया';

  @override
  String adminCouponPercentOff(int percent) {
    return '$percent% छूट';
  }

  @override
  String adminCouponAmountOff(String amount) {
    return '$amount छूट';
  }

  @override
  String adminCouponMinNote(String amount) {
    return '$amount से';
  }

  @override
  String adminCouponFrom(String date) {
    return '$date से';
  }

  @override
  String adminCouponUsed(int used) {
    return '$used बार उपयोग';
  }

  @override
  String adminCouponUsedOf(int used, int max) {
    return '$max में से $used उपयोग';
  }

  @override
  String get adminCouponErrCode => 'अक्षर, अंक, - या _ का उपयोग करें (50 तक)';

  @override
  String get adminCouponErrPercent => '1 से 100 के बीच पूरी संख्या लिखें';

  @override
  String get adminCouponErrAmount => '50 या 49.50 जैसी रकम लिखें';

  @override
  String get adminCouponErrMaxUses => '1 या उससे अधिक पूरी संख्या लिखें';

  @override
  String adminCouponErrMaxUsesBelow(int used) {
    return 'पूरी संख्या लिखें, अब तक हुए $used उपयोग से कम नहीं';
  }

  @override
  String get adminCouponErrDates => 'अंत तारीख शुरुआत से पहले नहीं हो सकती';

  @override
  String get adminCouponErrMin => '100 या 99.50 जैसी रकम लिखें';

  @override
  String get adminSubsTitle => 'सब्सक्रिप्शन';

  @override
  String get adminSubsSubtitle =>
      'देखें किसके पास प्लान है, और ज़रूरत हो तो किसी का प्लान समय से पहले बंद करें';

  @override
  String get adminSubsEmpty => 'यहाँ कोई सब्सक्रिप्शन नहीं है।';

  @override
  String get adminSubPending => 'भुगतान की प्रतीक्षा';

  @override
  String get adminSubCancelled => 'रद्द';

  @override
  String get adminSubExpired => 'समाप्त';

  @override
  String get adminSubUnknownUser => 'अज्ञात उपयोगकर्ता';

  @override
  String adminSubStarted(String date) {
    return '$date को शुरू';
  }

  @override
  String adminSubEnds(String date) {
    return '$date को खत्म';
  }

  @override
  String adminSubCancelledOn(String date) {
    return '$date को रद्द';
  }

  @override
  String adminSubEndedOn(String date) {
    return '$date को खत्म हुआ';
  }

  @override
  String get adminSubAutoRenew => 'अपने आप नवीनीकरण';

  @override
  String get adminSubWaiting => 'भुगतान की पुष्टि का इंतज़ार';

  @override
  String get adminSubEndNow => 'अभी खत्म करें';

  @override
  String get adminSubEndTitle => 'यह सब्सक्रिप्शन खत्म करें?';

  @override
  String get adminSubEndBody =>
      'उनका प्लान तुरंत बंद हो जाएगा और वे मुफ़्त प्लान पर लौट जाएँगे। इसे वापस नहीं किया जा सकता।';

  @override
  String get adminSubEndConfirm => 'सब्सक्रिप्शन खत्म करें';

  @override
  String get adminSubEnded => 'सब्सक्रिप्शन खत्म हुआ।';

  @override
  String get adminAuditTitle => 'गतिविधि लॉग';

  @override
  String get adminAuditSubtitle => 'एडमिन ऐप में किसने क्या और कब बदला';

  @override
  String get adminAuditEmpty =>
      'अभी कुछ दर्ज नहीं हुआ है। एडमिन के बदलाव यहाँ दिखेंगे।';

  @override
  String adminAuditBy(String actor) {
    return '$actor द्वारा';
  }

  @override
  String get adminAuditUnknownActor => 'ऐसा खाता जो अब मौजूद नहीं';

  @override
  String get adminMarketsTitle => 'बाज़ार जोड़ें';

  @override
  String get adminMarketsSubtitle => 'प्राइस फ़ीड के बाज़ार कैटलॉग में जोड़ें';

  @override
  String get adminMarketsIntro =>
      'पिछले पूरे डेटा अपडेट से एक राज्य और उसके बाज़ार चुनें। हर बाज़ार अपने ज़िले के साथ कैटलॉग में जुड़ता है, ताकि अगले डेटा अपडेट में उसके भाव सहेजे जा सकें। भाव केवल कैटलॉग में पहले से मौजूद उत्पादों के दिखते हैं।';

  @override
  String get adminMarketsNoFeed =>
      'प्राइस फ़ीड के बाज़ार अभी दर्ज नहीं हुए हैं। जिस दिन फ़ीड में डेटा हो उस दिन पूरा डेटा अपडेट (बिना फ़िल्टर के अभी चलाएँ) चलाएँ, फिर लौटें।';

  @override
  String get adminMarketsOpenSchedules => 'डेटा अपडेट खोलें';

  @override
  String get adminMarketsState => 'राज्य';

  @override
  String get adminMarketsMarkets => 'बाज़ार';

  @override
  String get adminMarketsChoose => 'बाज़ार चुनें';

  @override
  String get adminMarketsChooseState => 'राज्य चुनें';

  @override
  String adminMarketsAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बाज़ार जोड़ें',
      one: '1 बाज़ार जोड़ें',
      zero: 'बाज़ार जोड़ें',
    );
    return '$_temp0';
  }

  @override
  String adminMarketsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बाज़ार जुड़े',
      one: '1 बाज़ार जुड़ा',
      zero: 'कोई बाज़ार नहीं जुड़ा',
    );
    return '$_temp0';
  }

  @override
  String get adminMarketsAddedHint =>
      'उनके भाव अगले डेटा अपडेट से सहेजे जाएँगे।';

  @override
  String get adminMarketsNotAdded => 'नहीं जुड़े';

  @override
  String get adminMarketsSkipNotInFeed => 'इस राज्य की फ़ीड सूची में नहीं है';

  @override
  String get adminMarketsSkipAlreadyInCatalog => 'कैटलॉग में पहले से है';

  @override
  String get adminMarketsSkipCodeInvalid =>
      'नाम कोड के रूप में उपयोग नहीं हो सकता (अक्षर से शुरू होना चाहिए)';

  @override
  String get adminMarketsSkipDistrictUnknown =>
      'फ़ीड ने ज़िला नहीं दिया। पूरा डेटा अपडेट दोबारा चलाएँ।';

  @override
  String get adminMarketsSkipNameInvalid => 'कैटलॉग के नाम नियमों से अस्वीकृत';

  @override
  String get adminProductsTitle => 'उत्पाद';

  @override
  String get adminProductsSubtitle =>
      'कैटलॉग में खोजें और उत्पादों के नाम बदलें';

  @override
  String get adminProductsSearchHint => 'नाम या कोड से खोजें';

  @override
  String get adminProductsEmpty => 'कोई उत्पाद नहीं मिला।';

  @override
  String get adminProductsHint => 'नाम बदलने के लिए उत्पाद पर टैप करें।';

  @override
  String get adminProductEditTitle => 'उत्पाद बदलें';

  @override
  String get adminProductNameEn => 'अंग्रेज़ी में नाम';

  @override
  String get adminProductNameHi => 'हिंदी में नाम';

  @override
  String get adminProductNameMr => 'मराठी में नाम';

  @override
  String get adminProductNameOptional =>
      'वैकल्पिक। खाली होने पर उस भाषा के उपयोगकर्ता अंग्रेज़ी नाम देखते हैं।';

  @override
  String get adminProductErrEnglish => 'अंग्रेज़ी नाम लिखें।';

  @override
  String get adminProductActive => 'ऐप में दिखे';

  @override
  String get adminProductActiveHint =>
      'बंद करने पर उत्पाद उपयोगकर्ताओं से छिप जाता है; उसके भाव बने रहते हैं।';

  @override
  String get adminProductSave => 'उत्पाद सहेजें';

  @override
  String get adminProductNew => 'नया उत्पाद';

  @override
  String adminVariantsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'प्रकार ($count)',
      one: 'प्रकार (1)',
      zero: 'प्रकार',
    );
    return '$_temp0';
  }

  @override
  String get adminVariantsTitle => 'प्रकार';

  @override
  String get adminVariantsIntro =>
      'इस उत्पाद के ग्रेड या रूप, जैसे बड़ा या सूखा। नाम बदलने या बंद करने के लिए टैप करें।';

  @override
  String get adminVariantsEmpty => 'इस उत्पाद का कोई प्रकार नहीं है।';

  @override
  String get adminVariantNew => 'नया प्रकार';

  @override
  String get adminVariantEdit => 'प्रकार बदलें';

  @override
  String get adminProductCode => 'कोड';

  @override
  String get adminProductCodeHint =>
      'छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न; अक्षर से शुरू हो। प्राइस फ़ीड की वस्तु के लिए उसका नाम रखें, जैसे red-onion। इसे बाद में बदला नहीं जा सकता।';

  @override
  String get adminProductErrCode =>
      'छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न रखें, अक्षर से शुरू करें।';

  @override
  String get adminProductErrSubCategory => 'उप-श्रेणी चुनें।';

  @override
  String get adminProductErrUnit => 'इकाई चुनें।';

  @override
  String get adminCategoriesTitle => 'श्रेणियाँ';

  @override
  String get adminCategoriesSubtitle =>
      'श्रेणियाँ और उप-श्रेणियाँ जोड़ें और नाम बदलें';

  @override
  String get adminCategoriesIntro =>
      'नाम बदलने या बंद करने के लिए श्रेणी या उप-श्रेणी पर टैप करें। उत्पाद उप-श्रेणी के अंदर होते हैं।';

  @override
  String get adminCategoriesEmpty => 'अभी कोई श्रेणी नहीं है।';

  @override
  String get adminCategoryNew => 'नई श्रेणी';

  @override
  String get adminCategoryEdit => 'श्रेणी बदलें';

  @override
  String get adminSubCategoryNew => 'नई उप-श्रेणी';

  @override
  String get adminSubCategoryEdit => 'उप-श्रेणी बदलें';

  @override
  String get adminCategoryCodeHint =>
      'छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न; अक्षर से शुरू हो। इसे बाद में बदला नहीं जा सकता।';

  @override
  String get adminCategoryActiveHint =>
      'बंद करने पर यह उपयोगकर्ताओं से छिप जाती है; इसके अंदर का सब बना रहता है।';

  @override
  String get adminCategorySave => 'सहेजें';

  @override
  String get adminUnitsTitle => 'इकाइयाँ';

  @override
  String get adminUnitsSubtitle => 'माप की इकाइयाँ जोड़ें और नाम बदलें';

  @override
  String get adminUnitsIntro =>
      'नाम बदलने या बंद करने के लिए इकाई पर टैप करें। उत्पादों के भाव किसी इकाई में होते हैं।';

  @override
  String get adminUnitsEmpty => 'अभी कोई इकाई नहीं है।';

  @override
  String get adminUnitNew => 'नई इकाई';

  @override
  String get adminUnitEdit => 'इकाई बदलें';

  @override
  String get adminUnitSymbol => 'चिह्न';

  @override
  String get adminUnitErrSymbol => 'छोटा चिह्न लिखें, अधिकतम 16 अक्षर।';

  @override
  String get adminUnitDimension => 'यह क्या मापती है';

  @override
  String get adminUnitChooseDimension => 'चुनें कि यह क्या मापती है';

  @override
  String get adminUnitErrDimension => 'चुनें कि इकाई क्या मापती है।';

  @override
  String get adminUnitFactor => 'कितनी मूल इकाइयाँ';

  @override
  String adminUnitFactorIn(String unit) {
    return '$unit में मात्रा';
  }

  @override
  String get adminUnitFactorHint =>
      'इस इकाई का एक कितना होता है, जैसे क्विंटल के लिए किलो में 100। इसे बाद में बदला नहीं जा सकता।';

  @override
  String get adminUnitErrFactor =>
      'शून्य से बड़ी संख्या लिखें, अधिकतम 6 दशमलव।';

  @override
  String get adminUnitActiveHint =>
      'बंद करने पर नए उत्पादों के लिए नहीं दिखती; मौजूदा भाव बने रहते हैं।';

  @override
  String get adminUnitDimMass => 'वज़न';

  @override
  String get adminUnitDimVolume => 'आयतन';

  @override
  String get adminUnitDimCount => 'गिनती';

  @override
  String get adminUnitDimLength => 'लंबाई';

  @override
  String get adminUnitDimArea => 'क्षेत्रफल';

  @override
  String get adminMandisTitle => 'मंडियाँ';

  @override
  String get adminMandisSubtitle =>
      'मंडियाँ खोजें, जोड़ें, नाम बदलें और ज़िला बदलें';

  @override
  String get adminMandisEmpty => 'कोई मंडी नहीं मिली।';

  @override
  String get adminMandiNew => 'नई मंडी';

  @override
  String get adminMandiEdit => 'मंडी बदलें';

  @override
  String get adminMandiName => 'नाम';

  @override
  String get adminMandiErrName => 'मंडी का नाम लिखें।';

  @override
  String get adminMandiDistrict => 'ज़िला';

  @override
  String get adminMandiChooseDistrict => 'ज़िला चुनें';

  @override
  String get adminMandiErrDistrict => 'ज़िला चुनें।';

  @override
  String get adminMandiCodeHint =>
      'छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न; अक्षर से शुरू हो। प्राइस फ़ीड के बाज़ार के लिए उसका नाम रखें, जैसे rajkot। इसे बाद में बदला नहीं जा सकता।';

  @override
  String get adminMandiActiveHint =>
      'बंद करने पर यह उपयोगकर्ताओं से छिप जाती है; इसके भाव बने रहते हैं।';

  @override
  String get adminStatesTitle => 'राज्य और ज़िले';

  @override
  String get adminStatesSubtitle => 'राज्य और ज़िले जोड़ें और नाम बदलें';

  @override
  String get adminStatesIntro =>
      'नाम बदलने या बंद करने के लिए राज्य या ज़िले पर टैप करें। मंडियाँ ज़िले में होती हैं।';

  @override
  String get adminStatesEmpty => 'अभी कोई राज्य नहीं है।';

  @override
  String get adminStateNew => 'नया राज्य';

  @override
  String get adminStateEdit => 'राज्य बदलें';

  @override
  String get adminDistrictNew => 'नया ज़िला';

  @override
  String get adminDistrictEdit => 'ज़िला बदलें';

  @override
  String get adminPlaceErrName => 'नाम लिखें।';

  @override
  String get adminStateCodeHint =>
      '2 से 10 अक्षर या अंक, जैसे MH। इसे बाद में बदला नहीं जा सकता।';

  @override
  String get adminStateErrCode => '2 से 10 अक्षर या अंक रखें।';

  @override
  String get adminPlaceActiveHint =>
      'बंद करने पर यह उपयोगकर्ताओं से छिप जाता है; इसके अंदर का सब बना रहता है।';

  @override
  String get adminSuppliersTitle => 'सप्लायर और हब';

  @override
  String get adminSuppliersSubtitle => 'सप्लायर और हब खोजें, जोड़ें और बदलें';

  @override
  String get adminSuppliersEmpty => 'कोई सप्लायर नहीं मिला।';

  @override
  String get adminSupplierNew => 'नया सप्लायर';

  @override
  String get adminSupplierEdit => 'सप्लायर बदलें';

  @override
  String get adminSupplierPhone => 'संपर्क फ़ोन';

  @override
  String get adminSupplierPhoneHint =>
      'वैकल्पिक। अंक, देश कोड के लिए + के साथ।';

  @override
  String get adminSupplierErrPhone => 'सही फ़ोन नंबर लिखें, या खाली छोड़ें।';

  @override
  String get adminSupplierActiveHint =>
      'बंद करने पर यह उपयोगकर्ताओं से छिप जाता है।';

  @override
  String get adminCommoditiesTitle => 'वस्तुएँ जोड़ें';

  @override
  String get adminCommoditiesSubtitle =>
      'प्राइस फ़ीड की वस्तुएँ कैटलॉग में जोड़ें';

  @override
  String get adminCommoditiesIntro =>
      'उप-श्रेणी और इकाई चुनें, फिर पिछले पूरे डेटा अपडेट से वस्तुएँ चुनें। हर वस्तु फ़ीड के अंग्रेज़ी नाम के साथ उत्पाद बनकर जुड़ती है, ताकि अगले डेटा अपडेट में उसके भाव सहेजे जा सकें। हिंदी और मराठी नाम बाद में कैटलॉग में जोड़ें।';

  @override
  String get adminCommoditiesNoFeed =>
      'प्राइस फ़ीड की वस्तुएँ अभी दर्ज नहीं हुई हैं। फ़ीड में डेटा वाले दिन पूरा डेटा अपडेट (बिना फ़िल्टर के अभी चलाएँ) चलाएँ, फिर लौटें।';

  @override
  String get adminCommoditiesSubCategory => 'उप-श्रेणी';

  @override
  String get adminCommoditiesChooseSubCategory => 'उप-श्रेणी चुनें';

  @override
  String get adminCommoditiesUnit => 'इकाई';

  @override
  String get adminCommoditiesChooseUnit => 'इकाई चुनें';

  @override
  String get adminCommoditiesCommodities => 'वस्तुएँ';

  @override
  String get adminCommoditiesChoose => 'वस्तुएँ चुनें';

  @override
  String adminCommoditiesAdd(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वस्तुएँ जोड़ें',
      one: '1 वस्तु जोड़ें',
      zero: 'वस्तुएँ जोड़ें',
    );
    return '$_temp0';
  }

  @override
  String adminCommoditiesAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वस्तुएँ जुड़ीं',
      one: '1 वस्तु जुड़ी',
      zero: 'कोई वस्तु नहीं जुड़ी',
    );
    return '$_temp0';
  }

  @override
  String get adminCommoditiesAddedHint =>
      'उनके भाव अगले डेटा अपडेट से सहेजे जाएँगे।';

  @override
  String get adminCommoditiesSkipNotInFeed => 'फ़ीड सूची में नहीं है';

  @override
  String get appVersionTitle => 'कृपया मोलभाव अपडेट करें';

  @override
  String get appVersionBody =>
      'ऐप का यह संस्करण अब समर्थित नहीं है। मोलभाव का उपयोग जारी रखने के लिए अपडेट करें।';

  @override
  String appVersionYours(String installed, String minimum) {
    return 'आपका संस्करण $installed · ज़रूरी $minimum या नया';
  }

  @override
  String get appVersionUpdate => 'अभी अपडेट करें';

  @override
  String get adminVersionTitle => 'न्यूनतम ऐप संस्करण';

  @override
  String get adminVersionSubtitle =>
      'पुराने बिल्ड को उपयोग से पहले अपडेट कराएँ';

  @override
  String get adminVersionIntro =>
      'इससे पुराने बिल्ड में ऐप की जगह अपडेट पेज दिखता है। हर बिल्ड की अनुमति के लिए संस्करण खाली छोड़ें। एडमिन कभी ब्लॉक नहीं होते, इसलिए गलती हमेशा सुधारी जा सकती है।';

  @override
  String adminVersionThisApp(String version) {
    return 'यह ऐप संस्करण $version है।';
  }

  @override
  String get adminVersionMinimum => 'न्यूनतम संस्करण';

  @override
  String get adminVersionLink => 'अपडेट लिंक';

  @override
  String get adminVersionInvalid => '1.2.0 जैसा संस्करण लिखें।';

  @override
  String get adminVersionLinkInvalid =>
      'https:// से शुरू होने वाला वेब पता लिखें।';

  @override
  String get adminFeaturesTitle => 'फ़ीचर स्विच';

  @override
  String get adminFeaturesSubtitle =>
      'सभी के लिए ऐप के हिस्से चालू या बंद करें';

  @override
  String get adminFeaturesIntro =>
      'सब कुछ डिफ़ॉल्ट रूप से चालू है। जो हिस्सा आप बंद करेंगे वह लगभग दस मिनट में, या ऐप दोबारा खोलने पर, सभी उपयोगकर्ताओं के लिए गायब हो जाएगा।';

  @override
  String get adminFeatureAds => 'विज्ञापन';

  @override
  String get adminFeatureAdsHint =>
      'स्क्रीन के अंदर स्पॉन्सर्ड कार्ड और विज्ञापन स्लॉट। बैनर और रिवॉर्ड विज्ञापन प्रभावित नहीं होते।';

  @override
  String get adminFeatureAdsBannerTop => 'बैनर विज्ञापन: ऊपर';

  @override
  String get adminFeatureAdsBannerTopHint =>
      'होम, अलर्ट और वॉचलिस्ट के ऊपर एक बैनर।';

  @override
  String get adminFeatureAdsBannerMiddle => 'बैनर विज्ञापन: बीच में';

  @override
  String get adminFeatureAdsBannerMiddleHint =>
      'होम और वॉचलिस्ट में सेक्शनों के बीच एक बैनर।';

  @override
  String get adminFeatureAdsBannerBottom => 'बैनर विज्ञापन: नीचे';

  @override
  String get adminFeatureAdsBannerBottomHint =>
      'होम, अलर्ट और वॉचलिस्ट के नीचे जुड़ा एक बैनर।';

  @override
  String get adminFeatureReports => 'रिपोर्ट';

  @override
  String get adminFeatureReportsHint => 'रिपोर्ट स्क्रीन और उसके शॉर्टकट';

  @override
  String get adminFeatureCostEstimator => 'लागत अनुमानक';

  @override
  String get adminFeatureCostEstimatorHint => 'लागत अनुमानक और उसके शॉर्टकट';

  @override
  String get appNoticeDismiss => 'संदेश बंद करें';

  @override
  String get appNoticeMaintenanceTitle => 'हम जल्द ही वापस आएँगे';

  @override
  String get appNoticeCheckAgain => 'फिर जाँचें';

  @override
  String get adminNoticeTitle => 'ऐप संदेश';

  @override
  String get adminNoticeSubtitle =>
      'सभी उपयोगकर्ताओं को नोट या रखरखाव पेज दिखाएँ';

  @override
  String get adminNoticeIntro =>
      'एक संदेश जो ऐप के हर उपयोगकर्ता को दिखता है। ज़रूरत न रहे तो इसे बंद कर दें; टेक्स्ट सुरक्षित रहता है।';

  @override
  String get adminNoticeShow => 'उपयोगकर्ताओं को दिखाएँ';

  @override
  String get adminNoticeType => 'प्रकार';

  @override
  String get adminNoticeInfo => 'नोट';

  @override
  String get adminNoticeWarning => 'चेतावनी';

  @override
  String get adminNoticeMaintenance => 'रखरखाव';

  @override
  String get adminNoticeMaintenanceHint =>
      'रखरखाव चालू होने पर ऐप की जगह \"जल्द वापसी\" पेज दिखता है, जब तक आप इसे बंद न करें। एडमिन ऐप चलता रहता है।';

  @override
  String get adminNoticeMessage => 'संदेश';

  @override
  String get adminNoticeMessageHint => 'उपयोगकर्ता क्या पढ़ें?';

  @override
  String get adminNoticePreview => 'पूर्वावलोकन';

  @override
  String get adminNoticeSave => 'सहेजें';

  @override
  String get adminNoticeSaved => 'सहेजा गया';

  @override
  String get adminNoticeMessageRequired =>
      'उपयोगकर्ताओं के लिए संदेश लिखें, या इसे बंद करें।';

  @override
  String get bannerSponsored => 'प्रायोजित';

  @override
  String get bannerInfo => 'जानकारी';

  @override
  String get bannerSampleTitle => 'सही भाव पर खरीदें';

  @override
  String get bannerSampleBody =>
      'मंडी भावों की तुलना करें और आज का सबसे सस्ता बाज़ार पाएँ।';

  @override
  String get adminBannersTitle => 'होम बैनर';

  @override
  String get adminBannersSubtitle =>
      'होम के ऊपर घूमने वाली तस्वीरें: विज्ञापन और जानकारी';

  @override
  String get adminBannersIntro =>
      'होम के ऊपर दिखने वाली तस्वीरें। हर तस्वीर का अपना आकार होता है; एक ही आकार की तस्वीरें एक पंक्ति में रहती हैं और अपने-आप आगे बढ़ती हैं। तस्वीर सफ़ेद पृष्ठभूमि पर फ़िट होती है।';

  @override
  String get adminBannersShape => 'बैनर का आकार (चौड़ाई:ऊँचाई)';

  @override
  String get adminBannersAdd => 'बैनर जोड़ें';

  @override
  String get adminBannersEmpty =>
      'अभी कोई बैनर नहीं है। जोड़ने तक उपयोगकर्ताओं को वहाँ कुछ नहीं दिखेगा।';

  @override
  String get adminBannersPick => 'तस्वीर चुनें';

  @override
  String get adminBannersPickHint => 'JPG, PNG या WebP, अधिकतम 1 MB।';

  @override
  String get adminBannersTooLarge =>
      'यह तस्वीर 1 MB से बड़ी है। छोटी तस्वीर चुनें।';

  @override
  String get adminBannersKindAd => 'विज्ञापन';

  @override
  String get adminBannersKindInfo => 'जानकारी';

  @override
  String get adminBannersTitleField => 'आपके लिए नोट (उपयोगकर्ता नहीं देखते)';

  @override
  String get adminBannersLink => 'टैप करने पर लिंक (वैकल्पिक)';

  @override
  String get adminBannersLinkHint => 'https://… या /more/estimator';

  @override
  String get adminBannersVisible => 'उपयोगकर्ताओं को दिखे';

  @override
  String get adminBannersMoveUp => 'पहले करें';

  @override
  String get adminBannersMoveDown => 'बाद में करें';

  @override
  String get adminBannersDelete => 'हटाएँ';

  @override
  String get adminBannersDeleteTitle => 'यह बैनर हटाएँ?';

  @override
  String get adminBannersDeleteBody => 'तस्वीर हमेशा के लिए हट जाएगी।';

  @override
  String get adminBannersCancel => 'रद्द करें';

  @override
  String get homeNumMovers => 'आज आपकी वॉचलिस्ट';

  @override
  String homeNumMoversValue(int up, int down) {
    return '$up ऊपर · $down नीचे';
  }

  @override
  String get homeNumMoversCaption => 'कल से भाव में बदलाव';

  @override
  String get homeNumSaving => 'सबसे बड़ी बचत';

  @override
  String homeNumSavingValue(String percent) {
    return '$percent% सस्ता';
  }

  @override
  String get homeNumUpdated => 'आज अपडेट हुए भाव';

  @override
  String get homeNumUpdatedToday => 'आज ताज़ा';

  @override
  String get homeNumCheapest => 'सबसे सस्ता बाज़ार';

  @override
  String get adminHistoryTitle => 'डेटा अपडेट इतिहास';

  @override
  String get adminHistorySubtitle => 'हाल के रन और जो पंक्तियाँ विफल रहीं';

  @override
  String get adminHistoryEmpty => 'अभी कोई रन नहीं है।';

  @override
  String get adminTriggerScheduled => 'शेड्यूल';

  @override
  String get adminTriggerManual => 'मैन्युअल';

  @override
  String get adminTriggerUpload => 'अपलोड';

  @override
  String get adminJobTitle => 'डेटा अपडेट रन';

  @override
  String get adminJobErrorsTitle => 'विफल पंक्तियाँ';

  @override
  String get adminJobErrorsFailed => 'विफल पंक्तियाँ लोड नहीं हो सकीं।';

  @override
  String get adminJobShowMore => 'और दिखाएँ';

  @override
  String get adminTabUsers => 'यूज़र';

  @override
  String get cancelAction => 'रद्द करें';

  @override
  String get adminUsersSearchHint => 'फ़ोन नंबर या नाम खोजें';

  @override
  String get adminUsersEmpty => 'कोई यूज़र नहीं मिला।';

  @override
  String get adminUserActive => 'सक्रिय';

  @override
  String get adminUserAdminBadge => 'एडमिन';

  @override
  String get adminUserDetailTitle => 'यूज़र';

  @override
  String get adminUserPhone => 'फ़ोन';

  @override
  String get adminUserLocation => 'स्थान';

  @override
  String get adminUserBusiness => 'व्यवसाय';

  @override
  String get adminUserCategories => 'श्रेणियाँ';

  @override
  String get adminUserJoined => 'जुड़े';

  @override
  String get adminUserLastLogin => 'आख़िरी लॉगिन';

  @override
  String get adminUserNever => 'कभी नहीं';

  @override
  String get adminUserSubscription => 'आख़िरी सदस्यता';

  @override
  String get adminUserSubscriptionNone => 'कोई नहीं';

  @override
  String adminUserSubscriptionValue(String plan, String status, String date) {
    return '$plan · $status · $date तक';
  }

  @override
  String get adminUserTickets => 'सहायता टिकट';

  @override
  String adminUserTicketsValue(int total, int open) {
    return 'कुल $total · खुले $open';
  }

  @override
  String get adminUserSuspendAction => 'खाता निलंबित करें';

  @override
  String get adminUserReinstateAction => 'खाता बहाल करें';

  @override
  String get adminUserSuspendTitle => 'यह खाता निलंबित करें?';

  @override
  String get adminUserSuspendBody =>
      'आपके बहाल करने तक वे साइन इन नहीं कर पाएँगे और सत्र नवीनीकृत नहीं कर पाएँगे।';

  @override
  String get adminUserSuspendConfirm => 'निलंबित करें';

  @override
  String adminRangeDays(int days) {
    return '$days दिन';
  }

  @override
  String get adminAdsTotalsTitle => 'डिलीवरी';

  @override
  String get adminAdsClicks => 'क्लिक';

  @override
  String get adminAdsImpressions => 'इम्प्रेशन';

  @override
  String get adminAdsClickRateShort => 'क्लिक दर';

  @override
  String get adminAdsDailyClicks => 'रोज़ के क्लिक';

  @override
  String get adminAdsCampaignsTitle => 'कैंपेन';

  @override
  String get adminAdsNoCampaigns => 'अभी कोई कैंपेन नहीं है।';

  @override
  String adminAdsChangeNote(int days) {
    return 'पिछले $days दिनों से तुलना में बदलाव।';
  }

  @override
  String get adminAdsPlacementsTitle => 'प्लेसमेंट';

  @override
  String adminAdsCampaignCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कैंपेन',
      one: '1 कैंपेन',
    );
    return '$_temp0';
  }

  @override
  String get adminAdsChangeNew => 'नया';

  @override
  String adminAdsChangePoints(String value) {
    return '$value अंक';
  }

  @override
  String get adminAdsDailyImpressions => 'रोज़ के इंप्रेशन';

  @override
  String get adminAdsDailyClickRate => 'रोज़ की क्लिक दर';

  @override
  String get adminCampaignTitle => 'कैंपेन';

  @override
  String get adminCampaignNoDelivery =>
      'इस अवधि में इस कैंपेन का कोई विज्ञापन नहीं दिखाया गया।';

  @override
  String get campaignStatusDraft => 'ड्राफ़्ट';

  @override
  String get campaignStatusActive => 'चालू';

  @override
  String get campaignStatusPaused => 'रुका हुआ';

  @override
  String get campaignStatusEnded => 'समाप्त';

  @override
  String get adminSwitchToUserView => 'यूज़र की तरह देखें';

  @override
  String get adminSwitchToAdminView => 'एडमिन व्यू';

  @override
  String get adminSwitchToAdminViewSubtitle =>
      'डैशबोर्ड, विज्ञापन, यूज़र और ऐप प्रबंधन';

  @override
  String get adminUsersTitle => 'यूज़र';

  @override
  String get adminUsersTotal => 'कुल यूज़र';

  @override
  String get adminUsersNew => 'नए (7 दिन)';

  @override
  String get adminUsersActive => 'सक्रिय (7 दिन)';

  @override
  String get adminUsersPro => 'प्रो';

  @override
  String get adminUsersFree => 'फ़्री';

  @override
  String get adminUsersSuspended => 'निलंबित';

  @override
  String get adminAdsTitle => 'विज्ञापन';

  @override
  String get adminAdsClicksToday => 'आज के क्लिक';

  @override
  String get adminAdsImpressionsToday => 'आज के इम्प्रेशन';

  @override
  String get adminAdsClickRate => 'क्लिक दर (7 दिन)';

  @override
  String get adminAdsCampaigns => 'चालू कैंपेन';

  @override
  String get adminAdsRewarded => 'रिवॉर्ड व्यू (7 दिन)';

  @override
  String get adminAdsNote =>
      'हमारे दिखाए स्पॉन्सर्ड विज्ञापन और रिवॉर्ड व्यू। AdMob बैनर के क्लिक AdMob में दिखते हैं।';

  @override
  String get adminFeedsTitle => 'भाव डेटा';

  @override
  String get adminFeedsOk => 'अद्यतन';

  @override
  String get adminFeedsDelayed => 'देरी';

  @override
  String get adminFeedsLastUpdated => 'आख़िरी अपडेट';

  @override
  String get adminFeedsLastAttempt => 'आख़िरी डेटा अपडेट';

  @override
  String get adminSupportTitle => 'सहायता';

  @override
  String get adminSupportOpen => 'खुले टिकट';

  @override
  String get adminSchedulesHint =>
      'समय भारतीय मानक समय में है। बिना शेड्यूल वाला स्रोत सिर्फ़ \'अभी चलाएँ\' दबाने पर लाया जाता है।';

  @override
  String get adminNoSources => 'अभी कोई भाव स्रोत नहीं है।';

  @override
  String scheduleDaily(String time) {
    return 'रोज़ $time IST पर';
  }

  @override
  String scheduleWeekly(String day, String time) {
    return 'हर $day $time IST पर';
  }

  @override
  String scheduleEveryNHours(String hours, String time) {
    return '$time IST से हर $hours घंटे';
  }

  @override
  String get scheduleNotConfigured => 'शेड्यूल नहीं है';

  @override
  String get scheduleStatusOn => 'चालू';

  @override
  String get scheduleStatusPaused => 'रुका हुआ';

  @override
  String get scheduleStatusNone => 'शेड्यूल नहीं';

  @override
  String get sourceInactive => 'स्रोत बंद है';

  @override
  String scheduleNextRun(String when) {
    return 'अगली बार: $when';
  }

  @override
  String scheduleLastRun(String when, String status) {
    return 'पिछली बार: $when · $status';
  }

  @override
  String get jobStatusRunning => 'चल रहा है';

  @override
  String get jobStatusSucceeded => 'सफल';

  @override
  String get jobStatusPartial => 'आंशिक रूप से सेव';

  @override
  String get jobStatusFailed => 'विफल';

  @override
  String jobCounts(String saved, String failed) {
    return '$saved सेव, $failed विफल';
  }

  @override
  String get runNowAction => 'अभी चलाएँ';

  @override
  String get editScheduleAction => 'शेड्यूल बदलें';

  @override
  String get saveScheduleAction => 'शेड्यूल सेव करें';

  @override
  String get scheduleFrequencyLabel => 'कितनी बार';

  @override
  String get frequencyDaily => 'रोज़';

  @override
  String get frequencyWeekly => 'हर हफ़्ते';

  @override
  String get frequencyEveryNHours => 'कुछ घंटों में';

  @override
  String get scheduleTimeLabel => 'समय (IST)';

  @override
  String get scheduleDayLabel => 'दिन';

  @override
  String get scheduleIntervalLabel => 'हर इतने समय में';

  @override
  String intervalHoursOption(String hours) {
    return '$hours घंटे';
  }

  @override
  String get scheduleEnabledLabel => 'अपने आप चलाएँ';

  @override
  String get scheduleFilterTitle => 'क्या लाना है';

  @override
  String get scheduleFilterHint =>
      'चुनें कि क्या लाना है। सब कुछ लाने के लिए खाने को \"सभी\" पर रहने दें।';

  @override
  String get filterStatesLabel => 'राज्य';

  @override
  String get filterCommoditiesLabel => 'जिंस';

  @override
  String get filterMarketsLabel => 'मंडियाँ';

  @override
  String get filterAllOption => 'सभी';

  @override
  String filterSelectedCount(int count) {
    return '$count चुने गए';
  }

  @override
  String get filterSearchHint => 'खोजें';

  @override
  String get filterOptionsEmpty =>
      'पहले पूरे डेटा अपडेट के बाद सूचियाँ भर जाती हैं। इसके लिए सब कुछ \"सभी\" रखकर अभी चलाएँ।';

  @override
  String get filterOptionsError =>
      'विकल्प लोड नहीं हो सके। इसे बंद करके फिर कोशिश करें।';

  @override
  String get runFilterNote =>
      'फ़िल्टर सिर्फ़ इसी बार के लिए है। शेड्यूल वाले रन हमेशा सब कुछ लाते हैं।';

  @override
  String get scheduleSaved => 'शेड्यूल सेव हो गया।';

  @override
  String get runCompleted => 'चलना पूरा हुआ। कार्ड पर पिछली बार देखें।';

  @override
  String get backfillAction => 'पिछले दिनों का डेटा लाएँ';

  @override
  String get backfillPickerTitle => 'कौन से बाज़ार दिन लाने हैं';

  @override
  String backfillTooLong(String max) {
    return 'एक बार में ज़्यादा से ज़्यादा $max दिन चुनें।';
  }

  @override
  String backfillQueued(String days) {
    return '$days दिन कतार में हैं। पूरे होने पर नीचे खींचकर रीफ़्रेश करें।';
  }

  @override
  String jobMarketDay(String date) {
    return 'बाज़ार दिन: $date';
  }

  @override
  String jobUnchanged(String count) {
    return '$count बिना बदलाव';
  }

  @override
  String get uploadCsvAction => 'CSV अपलोड करें';

  @override
  String get uploadCompleted => 'CSV आयात हो गया। कार्ड पर पिछली बार देखें।';

  @override
  String get uploadTooLarge =>
      'फ़ाइल 10 MB से बड़ी है। इसे तारीख या राज्य के हिसाब से बाँटें।';

  @override
  String get jobFromUpload => 'CSV अपलोड से';

  @override
  String get adminAllCategories => 'सभी';

  @override
  String get runAllAction => 'सभी चलाएँ';

  @override
  String categoryRunQueued(String count) {
    return '$count स्रोत कतार में। पूरा होने पर देखने के लिए नीचे खींचें।';
  }

  @override
  String get addSourceAction => 'स्रोत जोड़ें';

  @override
  String get editSourceAction => 'स्रोत बदलें';

  @override
  String get sourceCodeLabel => 'कोड';

  @override
  String get sourceCodeHint => 'जैसे cpwd-dsr. बाद में बदला नहीं जा सकता।';

  @override
  String get sourceCodeInvalid =>
      'छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न लिखें, शुरुआत अक्षर से।';

  @override
  String get sourceNameLabel => 'नाम';

  @override
  String get sourceNameRequired => 'नाम दर्ज करें।';

  @override
  String get sourceCategoryLabel => 'श्रेणी';

  @override
  String get sourceActiveLabel => 'सक्रिय';

  @override
  String get saveSourceAction => 'स्रोत सहेजें';

  @override
  String get sourceCreated => 'स्रोत जोड़ा गया।';

  @override
  String get sourceUpdated => 'स्रोत अपडेट हुआ।';

  @override
  String get categoryNoSources => 'इस श्रेणी में अभी कोई स्रोत नहीं है।';

  @override
  String get csvTemplateAction => 'CSV प्रारूप';

  @override
  String get csvTemplateTitle => 'CSV टेम्पलेट';

  @override
  String get csvTemplateBody =>
      'हर स्रोत ऐसी CSV लेता है जिसकी पहली पंक्ति यह हेडर हो। मोलभाव उत्पाद कोड और मंडी या सप्लायर कोड लिखें; location_kind में mandi या supplier; तारीख yyyy-MM-dd में। स्रोत की श्रेणी से बाहर के उत्पादों की पंक्तियाँ अस्वीकार होती हैं। Agmarknet, data.gov.in और पोर्टल की फ़ाइलें भी लेता है।';

  @override
  String get csvTemplateCopied => 'हेडर कॉपी हुआ।';

  @override
  String get weatherTitle => 'मौसम';

  @override
  String get weatherToday => 'आज';

  @override
  String get weatherTomorrow => 'कल';

  @override
  String get weatherSevenDay => '7 दिन का पूर्वानुमान';

  @override
  String get weatherSelectDay => 'दिन चुनें';

  @override
  String weatherStation(String station) {
    return 'IMD · $station';
  }

  @override
  String weatherRainChance(String percent) {
    return '$percent% बारिश';
  }

  @override
  String get weatherHumidity => 'नमी';

  @override
  String get weatherWind => 'हवा';

  @override
  String weatherWindValue(String speed) {
    return '$speed किमी/घं';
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
    return 'अपडेट: $time';
  }

  @override
  String get weatherClear => 'साफ़';

  @override
  String get weatherPartlyCloudy => 'आंशिक बादल';

  @override
  String get weatherCloudy => 'बादल';

  @override
  String get weatherRain => 'बारिश';

  @override
  String get weatherThunderstorm => 'आंधी-तूफ़ान';

  @override
  String get weatherPermissionTitle => 'अपने इलाके का मौसम दिखाएँ?';

  @override
  String get weatherPermissionBody =>
      'मोलभाव सबसे नज़दीकी IMD मौसम केंद्र खोजने के लिए एक बार आपकी अनुमानित लोकेशन का उपयोग करता है। वह इसी डिवाइस पर रहती है।';

  @override
  String get weatherAllow => 'अनुमति दें';

  @override
  String get weatherNotNow => 'अभी नहीं';

  @override
  String get weatherEnableLocation => 'लोकेशन चालू करें';

  @override
  String get weatherOpenSettings => 'सेटिंग खोलें';

  @override
  String get weatherNoForecast => 'पूर्वानुमान नहीं';

  @override
  String get weatherNoForecastBody =>
      'अपने इलाके का मौसम देखने के लिए लोकेशन की अनुमति दें।';

  @override
  String get weatherServiceOff =>
      'लोकेशन बंद है। अपने इलाके का मौसम देखने के लिए इसे चालू करें।';

  @override
  String get weatherDeniedForever =>
      'लोकेशन की अनुमति बंद है। मौसम देखने के लिए सेटिंग में अनुमति दें।';

  @override
  String get weatherOutOfCoverage => 'आपके पास कोई IMD मौसम केंद्र नहीं है।';

  @override
  String get weatherUnavailable => 'आपकी लोकेशन नहीं मिल सकी।';

  @override
  String alertRuleConditionChange(String percent) {
    return '$percent% बदलाव (ऊपर या नीचे)';
  }

  @override
  String get savePasswordLabel => 'पासवर्ड सेव करें';

  @override
  String get savePasswordHint =>
      'इस फ़ोन पर सुरक्षित रूप से रखा जाता है। साझा फ़ोन पर बंद करें।';

  @override
  String get continueWithGoogle => 'Google से जारी रखें';

  @override
  String get orDivider => 'या';

  @override
  String get googlePhoneTitle => 'बस एक कदम और';

  @override
  String get googlePhoneSubtitle =>
      'अपना मोबाइल नंबर दर्ज करें। इसका उपयोग WhatsApp भाव अलर्ट और सहायता के लिए होता है।';

  @override
  String get googlePhoneContinue => 'खाता बनाएँ';

  @override
  String get googleAccountExists =>
      'इस मोबाइल नंबर का खाता पहले से है। पासवर्ड से लॉग इन करें, फिर और में Google जोड़ें।';

  @override
  String get googleSignInFailed =>
      'Google से साइन-इन नहीं हुआ। फिर से कोशिश करें।';

  @override
  String get googleSignInTitle => 'Google साइन-इन';

  @override
  String get googleLinked => 'जुड़ा हुआ';

  @override
  String googleLinkedAs(String email) {
    return 'जुड़ा: $email';
  }

  @override
  String get googleUnlinkAction => 'हटाएँ';

  @override
  String get googleLinkAction => 'Google खाता जोड़ें';

  @override
  String get googleLinkHint =>
      'अगली बार पासवर्ड की जगह Google से साइन-इन करें।';

  @override
  String get googleLinkedElsewhere =>
      'यह Google खाता किसी दूसरे मोलभाव खाते से जुड़ा है।';

  @override
  String get googleLastSignInMethod =>
      'Google हटाने से पहले पासवर्ड सेट करें — साइन-इन का यही एक तरीका है।';

  @override
  String get weatherHomePrompt => 'अपने क्षेत्र का मौसम देखने के लिए टैप करें';

  @override
  String get weatherHomeLoading => 'मौसम की जानकारी ला रहे हैं…';

  @override
  String get notificationPrefsSaveFailed =>
      'आपकी नोटिफ़िकेशन सेटिंग सेव नहीं हो सकी। कृपया फिर से कोशिश करें।';

  @override
  String opportunityTitle(String product, String percent, String market) {
    return '$product $market में $percent% सस्ता है';
  }

  @override
  String opportunityHomePrice(String market, String price) {
    return '$market: $price';
  }

  @override
  String alertLastUpdate(String date, String price) {
    return 'भाव का अंतिम अपडेट: $date को $price';
  }

  @override
  String opportunityLandedPrice(String price) {
    return 'खर्च सहित भाव: $price';
  }

  @override
  String opportunityMeta(String percent, String market) {
    return 'खर्च के बाद $market से $percent% सस्ता';
  }

  @override
  String get adminFindOpportunities => 'अभी अवसर खोजें';

  @override
  String adminOpportunitiesResult(int found, int compared) {
    return '$found नए अवसर ($compared वॉचलिस्ट आइटम की तुलना हुई)';
  }

  @override
  String get adminOpportunitiesFailed => 'अवसर खोज नहीं चल सकी।';

  @override
  String get alertRuleDeleteFailed =>
      'यह अलर्ट हटाया नहीं जा सका। कृपया फिर से कोशिश करें।';

  @override
  String homeOpportunityPosition(int index, int count) {
    return 'अवसर $index / $count';
  }

  @override
  String comparisonMarketsSelected(int count, int total) {
    return '$total में से $count बाज़ार';
  }

  @override
  String get comparisonChooseMarkets => 'बाज़ार चुनें';

  @override
  String get searchMarketsHint => 'बाज़ार खोजें';

  @override
  String get selectAllAction => 'सभी चुनें';

  @override
  String get clearSelectionAction => 'चयन हटाएँ';

  @override
  String get applyAction => 'लागू करें';

  @override
  String comparisonShowAll(int count) {
    return 'सभी $count बाज़ार दिखाएँ';
  }

  @override
  String get comparisonShowFewer => 'कम दिखाएँ';

  @override
  String get opportunitiesEmpty =>
      'अभी कोई ख़रीद अवसर नहीं। जब आपकी वॉचलिस्ट का कोई उत्पाद खर्च के बाद किसी दूसरे बाज़ार में कम से कम 10% सस्ता हो, तब यहाँ दिखेगा।';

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
    return '$product: $market में $price/$unit — $quantity पर $reference से $saving सस्ता (खर्च के बाद)। मोलभाव पर मिला।';
  }

  @override
  String get editQuantityTitle => 'आवश्यक मात्रा';

  @override
  String get editQuantityHelper => 'इस मात्रा के लिए बचत फिर से गिनता है।';

  @override
  String get dataSourcesTitle => 'डेटा स्रोत और अस्वीकरण';

  @override
  String get dataSourcesDisclaimer =>
      'MolBhav एक स्वतंत्र ऐप है। यह किसी सरकारी संस्था का प्रतिनिधित्व नहीं करता, और न ही किसी सरकारी संस्था द्वारा चलाया जाता, उससे जुड़ा या उसके द्वारा समर्थित है।';

  @override
  String get dataSourcesNote =>
      'इस ऐप में दिखाए गए मंडी भाव भारत सरकार (Agmarknet) द्वारा प्रकाशित सार्वजनिक आँकड़ों से लिए जाते हैं। नीचे दिए आधिकारिक स्रोत देखें।';

  @override
  String get dataSourcesOfficial => 'आधिकारिक स्रोत';

  @override
  String get allDistricts => 'सभी ज़िले';

  @override
  String get homeStartTitle => 'अपनी वॉचलिस्ट शुरू करें';

  @override
  String get homeStartBody =>
      'आप जो सामान खरीदते हैं उन्हें जोड़ें, उनके भाव और सबसे अच्छी मंडियाँ यहाँ दिखेंगी।';

  @override
  String get sortWatchlistFirst => 'मेरी वॉचलिस्ट पहले';

  @override
  String get alertsStateEmpty => 'इस राज्य के लिए अभी कोई अलर्ट नहीं है।';

  @override
  String get alertsShowAllStates => 'सभी राज्य दिखाएँ';

  @override
  String get allStatesLabel => 'सभी राज्य';

  @override
  String get whatsNewTitle => 'नया क्या है';

  @override
  String get whatsNewWatchlist => 'वॉचलिस्ट के सामान अब पहले दिखते हैं';

  @override
  String get whatsNewLocation => 'मंडी और अलर्ट आपके इलाके पर खुलते हैं';

  @override
  String get whatsNewHome => 'होम स्क्रीन पर आसान शुरुआत';

  @override
  String get whatsNewEstimator => 'लागत अनुमान अब पढ़ने में आसान';

  @override
  String get whatsNewAds => 'विज्ञापन देखकर और सुविधाएँ खोलें';

  @override
  String unlockWatchlistBodyAdsOnly(int slots) {
    return '$slots और आइटम जोड़ने के लिए एक छोटा विज्ञापन देखें।';
  }

  @override
  String unlockAlertsBodyAdsOnly(int slots) {
    return '$slots और अलर्ट जोड़ने के लिए एक छोटा विज्ञापन देखें।';
  }

  @override
  String get unlockReportBodyAdsOnly =>
      'यह रिपोर्ट मुफ़्त पाने के लिए छोटे विज्ञापन देखें।';

  @override
  String get unlockLimitUsedAdsOnly =>
      'अभी मुफ़्त सीमा पूरी हो गई है। कृपया बाद में फिर कोशिश करें।';

  @override
  String get reportFreeUnlockHintAdsOnly =>
      'फ़्री प्लान: छोटे विज्ञापन देखकर दिन में कुछ बार प्राइस हिस्ट्री अनलॉक करें।';
}
