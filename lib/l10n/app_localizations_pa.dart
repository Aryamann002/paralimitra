// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get appTitle => 'ਪਰਾਲੀਮਿੱਤਰ';

  @override
  String get navAirQuality => 'ਹਵਾ ਗੁਣਵੱਤਾ';

  @override
  String get navStrawMarket => 'ਪਰਾਲੀ ਮਾਰਕੀਟ';

  @override
  String get navRentMachine => 'ਮਸ਼ੀਨ ਕਿਰਾਇਆ';

  @override
  String get navProfile => 'ਪਰੋਫ਼ਾਈਲ';

  @override
  String get startupFailed => 'ਐਪ ਸ਼ੁਰੂ ਨਹੀਂ ਹੋ ਸਕੀ';

  @override
  String get phoneWelcome => 'ਪਰਾਲੀਮਿੱਤਰ ਵਿੱਚ\nਤੁਹਾਡਾ ਸਵਾਗਤ ਹੈ';

  @override
  String get enterMobileToContinue => 'ਅੱਗੇ ਵਧਣ ਲਈ ਆਪਣਾ ਮੋਬਾਈਲ ਨੰਬਰ ਭਰੋ।';

  @override
  String get mobileNumber => 'ਮੋਬਾਈਲ ਨੰਬਰ';

  @override
  String get sendOtp => 'ਓਟੀਪੀ ਭੇਜੋ';

  @override
  String get otpAgreement => 'ਜਾਰੀ ਰੱਖਣ ਨਾਲ ਇਸ ਨੰਬਰ ਤੇ ਓਟੀਪੀ ਪ੍ਰਾਪਤ ਕਰਨ ਲਈ ਸਹਿਮਤੀ ਮੰਨੀ ਜਾਵੇਗੀ। SMS ਚਾਰਜ ਲਾਗੂ ਹੋ ਸਕਦੇ ਹਨ।';

  @override
  String get verifyOtpTitle => 'ਓਟੀਪੀ ਤਸਦੀਕ ਕਰੋ';

  @override
  String get enter6DigitCode => '6 ਅੰਕਾਂ ਵਾਲਾ ਕੋਡ ਦਰਜ ਕਰੋ';

  @override
  String sentToPhone(Object phone) {
    return '$phone ਤੇ ਭੇਜਿਆ ਗਿਆ';
  }

  @override
  String get otpVerifiedOpening => 'ਓਟੀਪੀ ਤਸਦੀਕ ਹੋ ਗਿਆ। ਡੈਸ਼ਬੋਰਡ ਖੁੱਲ ਰਿਹਾ ਹੈ...';

  @override
  String get otpVerifiedSuccess => 'ਓਟੀਪੀ ਸਫਲਤਾਪੂਰਵਕ ਤਸਦੀਕ ਹੋ ਗਿਆ।';

  @override
  String get verifyContinue => 'ਤਸਦੀਕ ਕਰੋ ਅਤੇ ਅੱਗੇ ਵਧੋ';

  @override
  String get sending => 'ਭੇਜਿਆ ਜਾ ਰਿਹਾ ਹੈ...';

  @override
  String resendOtpIn(Object seconds) {
    return '$seconds ਸਕਿੰਟ ਵਿੱਚ ਓਟੀਪੀ ਮੁੜ ਭੇਜੋ';
  }

  @override
  String get resendOtp => 'ਓਟੀਪੀ ਮੁੜ ਭੇਜੋ';

  @override
  String get wrongNumberGoBack => 'ਗਲਤ ਨੰਬਰ? ਵਾਪਸ ਜਾਓ';

  @override
  String get airQualityTitle => 'ਹਵਾ ਗੁਣਵੱਤਾ';

  @override
  String get currentPm25 => 'ਮੌਜੂਦਾ PM2.5';

  @override
  String get noAqData => 'ਇਸ ਵੇਲੇ ਹਵਾ ਗੁਣਵੱਤਾ ਡਾਟਾ ਉਪਲਬਧ ਨਹੀਂ ਹੈ।';

  @override
  String locationLabel(Object location) {
    return 'ਸਥਾਨ: $location';
  }

  @override
  String get farmWeather => 'ਖੇਤੀ ਮੌਸਮ';

  @override
  String get tempLabel => 'ਤਾਪਮਾਨ';

  @override
  String get humidityLabel => 'ਨਮੀ';

  @override
  String get windLabel => 'ਹਵਾ';

  @override
  String get rainChanceLabel => 'ਮੀਂਹ ਸੰਭਾਵਨਾ';

  @override
  String get rainLabel => 'ਮੀਂਹ';

  @override
  String get farmerAdvisories => 'ਕਿਸਾਨ ਸਲਾਹਾਂ';

  @override
  String get refresh => 'ਰਿਫ੍ਰੈਸ਼';

  @override
  String get aqCategoryGood => 'ਚੰਗਾ';

  @override
  String get aqCategoryModerate => 'ਦਰਮਿਆਨਾ';

  @override
  String get aqCategoryUnhealthySensitive => 'ਸੰਵੇਦਨਸ਼ੀਲ ਲੋਕਾਂ ਲਈ ਗੈਰ-ਸਿਹਤਮੰਦ';

  @override
  String get aqCategoryUnhealthy => 'ਗੈਰ-ਸਿਹਤਮੰਦ';

  @override
  String get aqCategoryVeryUnhealthy => 'ਬਹੁਤ ਗੈਰ-ਸਿਹਤਮੰਦ';

  @override
  String get tipRainLikely => 'ਜਲਦੀ ਮੀਂਹ ਦੀ ਸੰਭਾਵਨਾ ਹੈ। ਛਿੜਕਾਅ ਟਾਲੋ ਅਤੇ ਕੱਟੀ ਪਰਾਲੀ ਨੂੰ ਢੱਕ ਕੇ ਰੱਖੋ।';

  @override
  String get tipStrongWind => 'ਤੇਜ਼ ਹਵਾ ਦੀ ਸੰਭਾਵਨਾ ਹੈ। ਦਵਾਈ ਛਿੜਕਾਅ ਟਾਲੋ ਅਤੇ ਢਿੱਲੀਆਂ ਚੀਜ਼ਾਂ ਨੂੰ ਸੁਰੱਖਿਅਤ ਕਰੋ।';

  @override
  String get tipHighHeat => 'ਜ਼ਿਆਦਾ ਗਰਮੀ ਦਾ ਖਤਰਾ ਹੈ। ਸਿੰਚਾਈ ਸਵੇਰੇ ਜਲਦੀ ਜਾਂ ਸ਼ਾਮ ਨੂੰ ਕਰੋ।';

  @override
  String get tipHighHumidity => 'ਨਮੀ ਵੱਧ ਹੈ। ਫੰਗਸ ਬਿਮਾਰੀ ਦੇ ਲੱਛਣਾਂ ਤੇ ਨਜ਼ਰ ਰੱਖੋ।';

  @override
  String get tipStableWeather => 'ਮੌਸਮ ਇਸ ਵੇਲੇ ਠੀਕ ਹੈ। ਰੁਟੀਨ ਖੇਤੀ ਕੰਮ ਲਈ ਵਧੀਆ ਸਮਾਂ ਹੈ।';

  @override
  String get myProfile => 'ਮੇਰੀ ਪਰੋਫ਼ਾਈਲ';

  @override
  String get signOut => 'ਸਾਈਨ ਆਉਟ';

  @override
  String get signOutConfirmTitle => 'ਸਾਈਨ ਆਉਟ ਕਰਨਾ ਹੈ?';

  @override
  String get signOutConfirmMessage => 'ਤੁਹਾਨੂੰ ਆਪਣੇ ਫ਼ੋਨ ਨੰਬਰ ਨਾਲ ਦੁਬਾਰਾ ਲੌਗਇਨ ਕਰਨਾ ਪਵੇਗਾ।';

  @override
  String get cancel => 'ਰੱਦ ਕਰੋ';

  @override
  String get appearance => 'ਦਿੱਖ';

  @override
  String get darkMode => 'ਡਾਰਕ ਮੋਡ';

  @override
  String get darkModeSubtitle => 'ਐਪ ਵਿੱਚ ਗੂੜ੍ਹੇ ਰੰਗ ਵਰਤੋ';

  @override
  String get language => 'ਭਾਸ਼ਾ';

  @override
  String get languageSubtitle => 'ਐਪ ਦੀ ਭਾਸ਼ਾ ਚੁਣੋ';

  @override
  String get displayName => 'ਡਿਸਪਲੇ ਨਾਮ';

  @override
  String get nameUpdated => 'ਨਾਮ ਅਪਡੇਟ ਹੋ ਗਿਆ!';

  @override
  String get addYourName => 'ਆਪਣਾ ਨਾਮ ਸ਼ਾਮਲ ਕਰੋ';

  @override
  String get save => 'ਸੇਵ ਕਰੋ';

  @override
  String get myStrawListings => 'ਮੇਰੀ ਪਰਾਲੀ ਲਿਸਟਿੰਗ';

  @override
  String get myMachineListings => 'ਮੇਰੀ ਮਸ਼ੀਨ ਲਿਸਟਿੰਗ';

  @override
  String get noStrawListingsYet => 'ਹਾਲੇ ਕੋਈ ਪਰਾਲੀ ਲਿਸਟਿੰਗ ਨਹੀਂ';

  @override
  String get noMachineListingsYet => 'ਹਾਲੇ ਕੋਈ ਮਸ਼ੀਨ ਲਿਸਟਿੰਗ ਨਹੀਂ';

  @override
  String get available => 'ਉਪਲਬਧ';

  @override
  String get unavailable => 'ਅਨੁਪਲਬਧ';

  @override
  String get incomingRequests => 'ਆਉਣ ਵਾਲੀਆਂ ਬੇਨਤੀਆਂ';

  @override
  String get noIncomingRequestsYet => 'ਹਾਲੇ ਕੋਈ ਬੇਨਤੀ ਨਹੀਂ ਆਈ';

  @override
  String get requestAccepted => 'ਬੇਨਤੀ ਮਨਜ਼ੂਰ ਹੋ ਗਈ';

  @override
  String get requestRejected => 'ਬੇਨਤੀ ਰੱਦ ਹੋ ਗਈ';

  @override
  String get requestCancelled => 'ਬੇਨਤੀ ਰੱਦ ਕੀਤੀ ਗਈ';

  @override
  String get myApplications => 'ਮੇਰੀਆਂ ਅਰਜ਼ੀਆਂ';

  @override
  String get noApplicationsYet => 'ਤੁਸੀਂ ਹਾਲੇ ਕਿਸੇ ਲਿਸਟਿੰਗ ਲਈ ਅਰਜ਼ੀ ਨਹੀਂ ਦਿੱਤੀ';

  @override
  String noRequestsForStatus(Object status) {
    return '$status ਬੇਨਤੀਆਂ ਨਹੀਂ ਹਨ';
  }

  @override
  String get filterAll => 'ਸਭ';

  @override
  String get statusPending => 'ਬਕਾਇਆ';

  @override
  String get statusAccepted => 'ਮਨਜ਼ੂਰ';

  @override
  String get statusRejected => 'ਰੱਦ';

  @override
  String get statusCancelled => 'ਰੱਦ ਕੀਤੀ';

  @override
  String get reject => 'ਰੱਦ ਕਰੋ';

  @override
  String get accept => 'ਮਨਜ਼ੂਰ ਕਰੋ';

  @override
  String buyerLabel(Object phone) {
    return 'ਖਰੀਦਦਾਰ: $phone';
  }

  @override
  String strawRequestSummary(Object qty, Object price) {
    return 'ਪਰਾਲੀ: $qty ਟਨ @ Rs $price/ਟਨ';
  }

  @override
  String machineRequestSummary(Object type, Object rate) {
    return '$type @ Rs $rate/ਏਕੜ';
  }

  @override
  String get machineFallbackName => 'ਮਸ਼ੀਨ';

  @override
  String strawRequestTitle(Object qty) {
    return 'ਪਰਾਲੀ ਬੇਨਤੀ: $qty ਟਨ';
  }

  @override
  String machineRequestTitle(Object type) {
    return 'ਮਸ਼ੀਨ ਬੇਨਤੀ: $type';
  }

  @override
  String sellerLabel(Object phone) {
    return 'ਵੇਚਣ ਵਾਲਾ: $phone';
  }

  @override
  String get apply => 'ਅਰਜ਼ੀ ਦਿਓ';

  @override
  String get applyForStrawStock => 'ਪਰਾਲੀ ਸਟਾਕ ਲਈ ਅਰਜ਼ੀ ਦਿਓ';

  @override
  String get applyForMachine => 'ਮਸ਼ੀਨ ਲਈ ਅਰਜ਼ੀ ਦਿਓ';

  @override
  String get requiredTonnes => 'ਲੋੜੀਂਦੇ ਟਨ';

  @override
  String get applicationSubmittedToSeller => 'ਵੇਚਣ ਵਾਲੇ ਨੂੰ ਅਰਜ਼ੀ ਭੇਜ ਦਿੱਤੀ ਗਈ ਹੈ।';

  @override
  String get applicationSubmittedToOwner => 'ਮਾਲਕ ਨੂੰ ਅਰਜ਼ੀ ਭੇਜ ਦਿੱਤੀ ਗਈ ਹੈ।';

  @override
  String get rateDealTitle => 'ਇਸ ਸੌਦੇ ਨੂੰ ਰੇਟ ਕਰੋ';

  @override
  String experienceWith(Object name) {
    return '$name ਨਾਲ ਤੁਹਾਡਾ ਤਜਰਬਾ ਕਿਵੇਂ ਰਿਹਾ?';
  }

  @override
  String get reviewNoteOptional => 'ਰੀਵਿਊ ਨੋਟ (ਚੋਣਵਾਂ)';

  @override
  String get submitRating => 'ਰੇਟਿੰਗ ਭੇਜੋ';

  @override
  String get ratingSubmittedThanks => 'ਧੰਨਵਾਦ! ਰੇਟਿੰਗ ਭੇਜ ਦਿੱਤੀ ਗਈ ਹੈ।';

  @override
  String get couldNotOpenWhatsApp => 'WhatsApp ਨਹੀਂ ਖੁੱਲਿਆ।';

  @override
  String get filterListings => 'ਲਿਸਟਿੰਗ ਫਿਲਟਰ ਕਰੋ';

  @override
  String get searchDistrict => 'ਜ਼ਿਲ੍ਹਾ ਖੋਜੋ';

  @override
  String get filter => 'ਫਿਲਟਰ';

  @override
  String get reset => 'ਰੀਸੈਟ';

  @override
  String get noListingsMatchFilters => 'ਤੁਹਾਡੇ ਫਿਲਟਰ ਨਾਲ ਕੋਈ ਲਿਸਟਿੰਗ ਨਹੀਂ ਮਿਲੀ।';

  @override
  String districtFilterChip(Object district) {
    return 'ਜ਼ਿਲ੍ਹਾ: $district';
  }

  @override
  String priceFilterChip(Object min, Object max) {
    return 'ਕੀਮਤ: Rs $min-Rs $max';
  }

  @override
  String qtyFilterChip(Object min, Object max) {
    return 'ਮਾਤਰਾ: $min-$max ਟਨ';
  }

  @override
  String pricePerTonneRange(Object min, Object max) {
    return 'ਪ੍ਰਤੀ ਟਨ ਕੀਮਤ (Rs $min - Rs $max)';
  }

  @override
  String quantityTonnesRange(Object min, Object max) {
    return 'ਟਨ ਵਿੱਚ ਮਾਤਰਾ ($min - $max)';
  }

  @override
  String get shareOnWhatsApp => 'WhatsApp \'ਤੇ ਸਾਂਝਾ ਕਰੋ';

  @override
  String get applyForThisStock => 'ਇਸ ਸਟਾਕ ਲਈ ਅਰਜ਼ੀ ਦਿਓ';

  @override
  String get applyForThisMachine => 'ਇਸ ਮਸ਼ੀਨ ਲਈ ਅਰਜ਼ੀ ਦਿਓ';

  @override
  String get markDealDoneAndRate => 'ਸੌਦਾ ਪੂਰਾ ਕਰੋ ਅਤੇ ਰੇਟ ਕਰੋ';

  @override
  String sendApplicationToMachineOwner(Object owner, Object machine) {
    return '$owner ਨੂੰ $machine ਲਈ ਅਰਜ਼ੀ ਭੇਜੀਏ?';
  }

  @override
  String get strawMarketplaceTitle => 'ਪਰਾਲੀ ਮਾਰਕੀਟ';

  @override
  String get allListingsTab => 'ਸਭ ਲਿਸਟਿੰਗਾਂ';

  @override
  String get myListingsTab => 'ਮੇਰੀਆਂ ਲਿਸਟਿੰਗਾਂ';

  @override
  String get sellStraw => 'ਪਰਾਲੀ ਵੇਚੋ';

  @override
  String get deleteListingTitle => 'ਲਿਸਟਿੰਗ ਮਿਟਾਉਣੀ ਹੈ?';

  @override
  String get deleteListingMessage => 'ਇਹ ਤੁਹਾਡੀ ਲਿਸਟਿੰਗ ਸਦਾ ਲਈ ਮਿਟਾ ਦੇਵੇਗਾ। ਇਹ ਕਾਰਵਾਈ ਵਾਪਸ ਨਹੀਂ ਹੋ ਸਕਦੀ।';

  @override
  String get delete => 'ਮਿਟਾਓ';

  @override
  String get listingDeleted => 'ਲਿਸਟਿੰਗ ਮਿਟ ਗਈ';

  @override
  String get listingPosted => 'ਲਿਸਟਿੰਗ ਪੋਸਟ ਹੋ ਗਈ!';

  @override
  String get listingUpdated => 'ਲਿਸਟਿੰਗ ਅਪਡੇਟ ਹੋ ਗਈ!';

  @override
  String get myStrawEmpty => 'ਤੁਸੀਂ ਹਾਲੇ ਕੋਈ ਪਰਾਲੀ ਲਿਸਟ ਨਹੀਂ ਕੀਤੀ।';

  @override
  String get noListingsYet => 'ਹਾਲੇ ਕੋਈ ਲਿਸਟਿੰਗ ਨਹੀਂ';

  @override
  String get beFirstSellStraw => 'ਸਾੜਨ ਦੀ ਥਾਂ ਪਰਾਲੀ ਵੇਚਣ ਵਾਲੇ ਪਹਿਲੇ ਕਿਸਾਨ ਬਣੋ।';

  @override
  String get listMyStraw => 'ਮੇਰੀ ਪਰਾਲੀ ਲਿਸਟ ਕਰੋ';

  @override
  String get youTag => 'ਤੁਸੀਂ';

  @override
  String tonnesValue(Object value) {
    return '$value ਟਨ';
  }

  @override
  String totalValueLabel(Object value) {
    return 'ਕੁੱਲ ਮੁੱਲ: Rs $value';
  }

  @override
  String get changeHistory => 'ਬਦਲਾਅ ਇਤਿਹਾਸ';

  @override
  String get edit => 'ਸੋਧੋ';

  @override
  String get newLabel => 'ਨਵਾਂ';

  @override
  String get editListing => 'ਲਿਸਟਿੰਗ ਸੋਧੋ';

  @override
  String get listYourStraw => 'ਆਪਣੀ ਪਰਾਲੀ ਲਿਸਟ ਕਰੋ';

  @override
  String get yourName => 'ਤੁਹਾਡਾ ਨਾਮ';

  @override
  String get districtExample => 'ਜ਼ਿਲ੍ਹਾ (ਜਿਵੇਂ ਪਟਿਆਲਾ)';

  @override
  String get qtyTonnesShort => 'ਮਾਤਰਾ (ਟਨ)';

  @override
  String get pricePerTonneShort => 'ਕੀਮਤ/ਟਨ (Rs)';

  @override
  String get enterValidPhoneNumber => 'ਵੈਧ ਫੋਨ ਨੰਬਰ ਦਰਜ ਕਰੋ';

  @override
  String get postListing => 'ਲਿਸਟਿੰਗ ਪੋਸਟ ਕਰੋ';

  @override
  String get rentMachineTitle => 'ਮਸ਼ੀਨ ਕਿਰਾਏ ਤੇ ਲਓ';

  @override
  String get findMachinesTab => 'ਮਸ਼ੀਨਾਂ ਲੱਭੋ';

  @override
  String get myMachinesTab => 'ਮੇਰੀਆਂ ਮਸ਼ੀਨਾਂ';

  @override
  String get listMyMachine => 'ਮੇਰੀ ਮਸ਼ੀਨ ਲਿਸਟ ਕਰੋ';

  @override
  String get removeMachineListingTitle => 'ਮਸ਼ੀਨ ਲਿਸਟਿੰਗ ਹਟਾਉਣੀ ਹੈ?';

  @override
  String get removeMachineListingMessage => 'ਇਹ ਤੁਹਾਡੀ ਮਸ਼ੀਨ ਨੂੰ ਲਿਸਟਿੰਗ ਤੋਂ ਸਦਾ ਲਈ ਹਟਾ ਦੇਵੇਗਾ।';

  @override
  String get listingRemoved => 'ਲਿਸਟਿੰਗ ਹਟ ਗਈ';

  @override
  String get machineListed => 'ਮਸ਼ੀਨ ਲਿਸਟ ਹੋ ਗਈ!';

  @override
  String get myMachinesEmpty => 'ਤੁਸੀਂ ਹਾਲੇ ਕੋਈ ਮਸ਼ੀਨ ਲਿਸਟ ਨਹੀਂ ਕੀਤੀ।';

  @override
  String get noMachinesListedYet => 'ਹਾਲੇ ਕੋਈ ਮਸ਼ੀਨ ਲਿਸਟ ਨਹੀਂ';

  @override
  String get ownHappySeederPrompt => 'ਹੈਪੀ ਸੀਡਰ ਹੈ? ਇਸਨੂੰ ਲਿਸਟ ਕਰੋ ਅਤੇ Rs 1,500-2,500/ਏਕੜ ਕਮਾਓ।';

  @override
  String get perAcre => '/ ਏਕੜ';

  @override
  String get editMachine => 'ਮਸ਼ੀਨ ਸੋਧੋ';

  @override
  String get listYourMachine => 'ਆਪਣੀ ਮਸ਼ੀਨ ਲਿਸਟ ਕਰੋ';

  @override
  String get machineType => 'ਮਸ਼ੀਨ ਕਿਸਮ';

  @override
  String get ownerName => 'ਮਾਲਕ ਦਾ ਨਾਮ';

  @override
  String get district => 'ਜ਼ਿਲ੍ਹਾ';

  @override
  String get ratePerAcre => 'ਰੇਟ ਪ੍ਰਤੀ ਏਕੜ (Rs)';

  @override
  String get descriptionOptional => 'ਵੇਰਵਾ (ਚੋਣਵਾਂ)';

  @override
  String get notesOptional => 'ਨੋਟ (ਚੋਣਵਾਂ)';

  @override
  String get contactPhone => 'ਸੰਪਰਕ ਫੋਨ';

  @override
  String get enterValidNumber => 'ਵੈਧ ਨੰਬਰ ਦਰਜ ਕਰੋ';

  @override
  String get availableNow => 'ਹੁਣ ਉਪਲਬਧ';

  @override
  String get visibleToAllFarmers => 'ਸਾਰੇ ਕਿਸਾਨਾਂ ਨੂੰ ਦਿਸੇਗੀ';

  @override
  String get hiddenFromSearch => 'ਖੋਜ ਤੋਂ ਲੁਕੀ ਰਹੇਗੀ';

  @override
  String get listMachine => 'ਮਸ਼ੀਨ ਲਿਸਟ ਕਰੋ';

  @override
  String get listingExpired => 'ਲਿਸਟਿੰਗ ਮਿਆਦ ਪੁੱਗ ਗਈ';

  @override
  String get renewListing => '60 ਦਿਨਾਂ ਲਈ ਨਵੀਨੀਕਰਨ ਕਰੋ';

  @override
  String get listingRenewed => 'ਲਿਸਟਿੰਗ ਸਫਲਤਾਪੂਰਵਕ ਨਵੀਨੀਕਰਨ ਹੋਈ';

  @override
  String expiresInDays(Object days) {
    return '$days ਦਿਨਾਂ ਵਿੱਚ ਮਿਆਦ ਪੁੱਗੇਗੀ';
  }

  @override
  String get navSchemes => 'ਸਕੀਮਾਂ';

  @override
  String get schemesTitle => 'ਸਰਕਾਰੀ ਸਕੀਮਾਂ';

  @override
  String get schemesInfoBanner => 'ਵੇਰਵੇ ਦੇਖਣ ਲਈ ਕਿਸੇ ਸਕੀਮ ਤੇ ਟੈਪ ਕਰੋ। ਅਰਜ਼ੀ ਲਈ ਹੈਲਪਲਾਈਨ ਤੇ ਕਾਲ ਕਰੋ।';

  @override
  String get callHelpline => 'ਹੈਲਪਲਾਈਨ ਤੇ ਕਾਲ ਕਰੋ';

  @override
  String get benefitLabel => 'ਲਾਭ';

  @override
  String get eligibilityLabel => 'ਯੋਗਤਾ';

  @override
  String get scheme1Name => 'CRMC – ਫਸਲ ਰਹਿੰਦ-ਖੂੰਹਦ ਪ੍ਰਬੰਧਨ';

  @override
  String get scheme1Desc => 'ਫਸਲ ਰਹਿੰਦ-ਖੂੰਹਦ ਪ੍ਰਬੰਧਨ ਦੀ ਕੇਂਦਰੀ ਯੋਜਨਾ ਹੈਪੀ ਸੀਡਰ, ਸੁਪਰ ਸੀਡਰ, ਸਟ੍ਰਾ ਬੇਲਰ ਅਤੇ ਪਡੀ ਸਟ੍ਰਾ ਚੌਪਰ ਸਮੇਤ ਪਰਾਲੀ ਪ੍ਰਬੰਧਨ ਮਸ਼ੀਨਾਂ ਤੇ 50% ਸਬਸਿਡੀ ਦਿੰਦੀ ਹੈ। ਪੰਜਾਬ ਵਿੱਚ PADB ਰਾਹੀਂ ਲਾਗੂ ਹੁੰਦੀ ਹੈ।';

  @override
  String get scheme1Benefit => '50% ਸਬਸਿਡੀ, ਪ੍ਰਤੀ ਮਸ਼ੀਨ ਵੱਧ ਤੋਂ ਵੱਧ Rs 1.25 ਲੱਖ';

  @override
  String get scheme1Eligibility => 'ਪੰਜਾਬ ਦੇ ਵਿਅਕਤੀਗਤ ਕਿਸਾਨ, FPO ਅਤੇ ਸਹਿਕਾਰੀ ਸਭਾਵਾਂ';

  @override
  String get scheme2Name => 'PADB ਸਾਜ਼ੋ-ਸਾਮਾਨ ਕਰਜ਼ਾ';

  @override
  String get scheme2Desc => 'ਪੰਜਾਬ ਖੇਤੀਬਾੜੀ ਵਿਕਾਸ ਬੋਰਡ ਪਰਾਲੀ ਪ੍ਰਬੰਧਨ ਸਾਜ਼ੋ-ਸਾਮਾਨ ਖਰੀਦਣ ਲਈ ਘੱਟ ਵਿਆਜ਼ ਤੇ ਕਰਜ਼ਾ ਦਿੰਦਾ ਹੈ। ਯੋਗ ਕਿਸਾਨਾਂ ਲਈ 7 ਸਾਲ ਤੱਕ ਕਿਸ਼ਤਾਂ ਵਿੱਚ ਘੱਟ ਵਿਆਜ਼ ਦਰ ਤੇ।';

  @override
  String get scheme2Benefit => 'ਘੱਟ ਵਿਆਜ਼ ਕਰਜ਼ਾ, ਵੱਧ ਤੋਂ ਵੱਧ Rs 10 ਲੱਖ';

  @override
  String get scheme2Eligibility => 'ਵੈਧ ਕਿਸਾਨ ਕ੍ਰੈਡਿਟ ਕਾਰਡ ਜਾਂ ਜ਼ਮੀਨ ਰਿਕਾਰਡ ਵਾਲੇ ਪੰਜਾਬ ਦੇ ਕਿਸਾਨ';

  @override
  String get scheme3Name => 'ਕਸਟਮ ਹਾਇਰਿੰਗ ਸੈਂਟਰ (CHC) ਸਬਸਿਡੀ';

  @override
  String get scheme3Desc => 'ਪਰਾਲੀ ਪ੍ਰਬੰਧਨ ਮਸ਼ੀਨਾਂ ਨਾਲ ਲੈਸ ਕਸਟਮ ਹਾਇਰਿੰਗ ਸੈਂਟਰ ਸਥਾਪਿਤ ਕਰਨ ਤੇ 40% ਸਬਸਿਡੀ (ਵੱਧ ਤੋਂ ਵੱਧ Rs 40 ਲੱਖ)। CHC ਨੇੜੇ ਦੇ ਕਿਸਾਨਾਂ ਨੂੰ ਮਸ਼ੀਨਾਂ ਕਿਰਾਏ ਤੇ ਦੇ ਸਕਦੇ ਹਨ।';

  @override
  String get scheme3Benefit => '40% ਸਬਸਿਡੀ, CHC ਸਥਾਪਨਾ ਤੇ ਵੱਧ ਤੋਂ ਵੱਧ Rs 40 ਲੱਖ';

  @override
  String get scheme3Eligibility => 'ਕਿਸਾਨ ਉਤਪਾਦਕ ਸੰਗਠਨ (FPO), ਸਹਿਕਾਰੀ ਸਭਾਵਾਂ ਅਤੇ ਰਜਿਸਟਰਡ ਸਮੂਹ';

  @override
  String get scheme4Name => 'SM-SHAM ਇਨ-ਸੀਟੂ ਪ੍ਰੋਤਸਾਹਨ';

  @override
  String get scheme4Desc => 'ਪੰਜਾਬ ਸਰਕਾਰ ਦੀ ਇਨ-ਸੀਟੂ ਪਰਾਲੀ ਪ੍ਰਬੰਧਨ ਯੋਜਨਾ ਉਨ੍ਹਾਂ ਕਿਸਾਨਾਂ ਨੂੰ ਸਿੱਧਾ ਪ੍ਰੋਤਸਾਹਨ ਦਿੰਦੀ ਹੈ ਜੋ ਪਰਾਲੀ ਸਾੜਨ ਦੀ ਥਾਂ ਖੇਤ ਵਿੱਚ ਹੀ ਪਰਾਲੀ ਦਾ ਪ੍ਰਬੰਧਨ ਕਰਦੇ ਹਨ। ਕ੍ਰਿਸ਼ੀ ਅਧਿਕਾਰੀ ਤੋਂ ਤਸਦੀਕ ਤੋਂ ਬਾਅਦ DBT ਰਾਹੀਂ ਬੈਂਕ ਖਾਤੇ ਵਿੱਚ ਰਕਮ ਜਮ੍ਹਾਂ ਹੁੰਦੀ ਹੈ।';

  @override
  String get scheme4Benefit => 'Rs 2,500 ਪ੍ਰਤੀ ਏਕੜ, DBT ਰਾਹੀਂ';

  @override
  String get scheme4Eligibility => 'ਸਾਰੇ ਪੰਜਾਬ ਕਿਸਾਨ ਜੋ ਇਨ-ਸੀਟੂ ਪਰਾਲੀ ਪ੍ਰਬੰਧਨ ਅਪਣਾਉਂਦੇ ਹਨ। ਆਪਣੇ ਜ਼ਿਲ੍ਹਾ ਖੇਤੀਬਾੜੀ ਅਧਿਕਾਰੀ ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';

  @override
  String get scheme5Name => 'KVK ਮੁਫ਼ਤ ਸਿਖਲਾਈ';

  @override
  String get scheme5Desc => 'ਪੰਜਾਬ ਦੇ ਕ੍ਰਿਸ਼ੀ ਵਿਗਿਆਨ ਕੇਂਦਰ (KVK) ਹੈਪੀ ਸੀਡਰ ਸੰਚਾਲਨ, ਪਰਾਲੀ ਬੇਲਿੰਗ ਤਕਨੀਕ ਅਤੇ ਪਰਾਲੀ ਨਿਪਟਾਰੇ ਦੇ ਵਿਕਲਪਕ ਤਰੀਕਿਆਂ ਤੇ ਮੁਫ਼ਤ ਸਿਖਲਾਈ ਦਿੰਦੇ ਹਨ। ਸਿਖਲਾਈ ਵਿੱਚ ਵਿਹਾਰਕ ਖੇਤ ਪ੍ਰਦਰਸ਼ਨ ਸ਼ਾਮਲ ਹੈ।';

  @override
  String get scheme5Benefit => 'ਮੁਫ਼ਤ ਸਿਖਲਾਈ ਅਤੇ ਖੇਤ ਪ੍ਰਦਰਸ਼ਨ';

  @override
  String get scheme5Eligibility => 'ਸਾਰੇ ਕਿਸਾਨ। ਸਮਾਂ-ਸੂਚੀ ਲਈ ਆਪਣੇ ਨਜ਼ਦੀਕੀ KVK ਨਾਲ ਸੰਪਰਕ ਕਰੋ।';
}
