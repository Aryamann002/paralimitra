// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'परालीमित्र';

  @override
  String get navAirQuality => 'वायु गुणवत्ता';

  @override
  String get navStrawMarket => 'पराली बाजार';

  @override
  String get navRentMachine => 'मशीन किराया';

  @override
  String get navProfile => 'प्रोफाइल';

  @override
  String get startupFailed => 'ऐप शुरू नहीं हो पाया';

  @override
  String get phoneWelcome => 'परालीमित्र में\nआपका स्वागत है';

  @override
  String get enterMobileToContinue => 'जारी रखने के लिए अपना मोबाइल नंबर दर्ज करें।';

  @override
  String get mobileNumber => 'मोबाइल नंबर';

  @override
  String get sendOtp => 'ओटीपी भेजें';

  @override
  String get otpAgreement => 'जारी रखने पर इस नंबर पर ओटीपी प्राप्त करने की सहमति मानी जाएगी। एसएमएस शुल्क लागू हो सकते हैं।';

  @override
  String get verifyOtpTitle => 'ओटीपी सत्यापित करें';

  @override
  String get enter6DigitCode => '6 अंकों का कोड दर्ज करें';

  @override
  String sentToPhone(Object phone) {
    return '$phone पर भेजा गया';
  }

  @override
  String get otpVerifiedOpening => 'ओटीपी सत्यापित हुआ। डैशबोर्ड खुल रहा है...';

  @override
  String get otpVerifiedSuccess => 'ओटीपी सफलतापूर्वक सत्यापित हुआ।';

  @override
  String get verifyContinue => 'सत्यापित करें और आगे बढ़ें';

  @override
  String get sending => 'भेजा जा रहा है...';

  @override
  String resendOtpIn(Object seconds) {
    return '$seconds सेकंड में ओटीपी दोबारा भेजें';
  }

  @override
  String get resendOtp => 'ओटीपी दोबारा भेजें';

  @override
  String get wrongNumberGoBack => 'गलत नंबर? वापस जाएं';

  @override
  String get airQualityTitle => 'वायु गुणवत्ता';

  @override
  String get currentPm25 => 'वर्तमान PM2.5';

  @override
  String get noAqData => 'अभी वायु गुणवत्ता डेटा उपलब्ध नहीं है।';

  @override
  String locationLabel(Object location) {
    return 'स्थान: $location';
  }

  @override
  String get farmWeather => 'खेती का मौसम';

  @override
  String get tempLabel => 'तापमान';

  @override
  String get humidityLabel => 'नमी';

  @override
  String get windLabel => 'हवा';

  @override
  String get rainChanceLabel => 'बारिश की संभावना';

  @override
  String get rainLabel => 'बारिश';

  @override
  String get farmerAdvisories => 'किसान सलाह';

  @override
  String get refresh => 'रीफ्रेश';

  @override
  String get aqCategoryGood => 'अच्छा';

  @override
  String get aqCategoryModerate => 'मध्यम';

  @override
  String get aqCategoryUnhealthySensitive => 'संवेदनशील लोगों के लिए अस्वस्थ';

  @override
  String get aqCategoryUnhealthy => 'अस्वस्थ';

  @override
  String get aqCategoryVeryUnhealthy => 'बहुत अस्वस्थ';

  @override
  String get tipRainLikely => 'जल्द बारिश की संभावना है। छिड़काव टालें और काटी हुई पराली को ढककर रखें।';

  @override
  String get tipStrongWind => 'तेज हवा की संभावना है। कीटनाशक छिड़काव टालें और ढीली चीजें सुरक्षित करें।';

  @override
  String get tipHighHeat => 'अधिक गर्मी का जोखिम है। सिंचाई सुबह जल्दी या शाम को करें।';

  @override
  String get tipHighHumidity => 'नमी अधिक है। फफूंदी रोग के लक्षणों पर नजर रखें।';

  @override
  String get tipStableWeather => 'मौसम अभी स्थिर है। नियमित खेत कार्य के लिए अच्छा समय है।';

  @override
  String get myProfile => 'मेरी प्रोफाइल';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get signOutConfirmTitle => 'साइन आउट करें?';

  @override
  String get signOutConfirmMessage => 'आपको अपने फोन नंबर से फिर लॉगिन करना होगा।';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get appearance => 'दिखावट';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get darkModeSubtitle => 'ऐप में गहरे रंगों का उपयोग करें';

  @override
  String get language => 'भाषा';

  @override
  String get languageSubtitle => 'ऐप की भाषा चुनें';

  @override
  String get displayName => 'डिस्प्ले नाम';

  @override
  String get nameUpdated => 'नाम अपडेट हो गया!';

  @override
  String get addYourName => 'अपना नाम जोड़ें';

  @override
  String get save => 'सहेजें';

  @override
  String get myStrawListings => 'मेरी पराली लिस्टिंग';

  @override
  String get myMachineListings => 'मेरी मशीन लिस्टिंग';

  @override
  String get noStrawListingsYet => 'अभी तक कोई पराली लिस्टिंग नहीं';

  @override
  String get noMachineListingsYet => 'अभी तक कोई मशीन लिस्टिंग नहीं';

  @override
  String get available => 'उपलब्ध';

  @override
  String get unavailable => 'अनुपलब्ध';

  @override
  String get incomingRequests => 'आने वाले अनुरोध';

  @override
  String get noIncomingRequestsYet => 'अभी तक कोई अनुरोध नहीं आया';

  @override
  String get requestAccepted => 'अनुरोध स्वीकार किया गया';

  @override
  String get requestRejected => 'अनुरोध अस्वीकार किया गया';

  @override
  String get requestCancelled => 'अनुरोध रद्द किया गया';

  @override
  String get myApplications => 'मेरे आवेदन';

  @override
  String get noApplicationsYet => 'आपने अभी तक किसी लिस्टिंग पर आवेदन नहीं किया है';

  @override
  String noRequestsForStatus(Object status) {
    return '$status अनुरोध नहीं हैं';
  }

  @override
  String get filterAll => 'सभी';

  @override
  String get statusPending => 'लंबित';

  @override
  String get statusAccepted => 'स्वीकृत';

  @override
  String get statusRejected => 'अस्वीकृत';

  @override
  String get statusCancelled => 'रद्द';

  @override
  String get reject => 'अस्वीकार करें';

  @override
  String get accept => 'स्वीकार करें';

  @override
  String buyerLabel(Object phone) {
    return 'खरीदार: $phone';
  }

  @override
  String strawRequestSummary(Object qty, Object price) {
    return 'पराली: $qty टन @ Rs $price/टन';
  }

  @override
  String machineRequestSummary(Object type, Object rate) {
    return '$type @ Rs $rate/एकड़';
  }

  @override
  String get machineFallbackName => 'मशीन';

  @override
  String strawRequestTitle(Object qty) {
    return 'पराली अनुरोध: $qty टन';
  }

  @override
  String machineRequestTitle(Object type) {
    return 'मशीन अनुरोध: $type';
  }

  @override
  String sellerLabel(Object phone) {
    return 'विक्रेता: $phone';
  }

  @override
  String get apply => 'आवेदन करें';

  @override
  String get applyForStrawStock => 'पराली स्टॉक के लिए आवेदन करें';

  @override
  String get applyForMachine => 'मशीन के लिए आवेदन करें';

  @override
  String get requiredTonnes => 'आवश्यक टन';

  @override
  String get applicationSubmittedToSeller => 'विक्रेता को आवेदन भेज दिया गया।';

  @override
  String get applicationSubmittedToOwner => 'मालिक को आवेदन भेज दिया गया।';

  @override
  String get rateDealTitle => 'इस सौदे को रेट करें';

  @override
  String experienceWith(Object name) {
    return '$name के साथ आपका अनुभव कैसा रहा?';
  }

  @override
  String get reviewNoteOptional => 'समीक्षा नोट (वैकल्पिक)';

  @override
  String get submitRating => 'रेटिंग भेजें';

  @override
  String get ratingSubmittedThanks => 'धन्यवाद! रेटिंग भेज दी गई।';

  @override
  String get couldNotOpenWhatsApp => 'WhatsApp नहीं खुल सका।';

  @override
  String get filterListings => 'लिस्टिंग फ़िल्टर करें';

  @override
  String get searchDistrict => 'जिला खोजें';

  @override
  String get filter => 'फ़िल्टर';

  @override
  String get reset => 'रीसेट';

  @override
  String get noListingsMatchFilters => 'आपके फ़िल्टर से कोई लिस्टिंग नहीं मिली।';

  @override
  String districtFilterChip(Object district) {
    return 'जिला: $district';
  }

  @override
  String priceFilterChip(Object min, Object max) {
    return 'कीमत: Rs $min-Rs $max';
  }

  @override
  String qtyFilterChip(Object min, Object max) {
    return 'मात्रा: $min-$max टन';
  }

  @override
  String pricePerTonneRange(Object min, Object max) {
    return 'प्रति टन कीमत (Rs $min - Rs $max)';
  }

  @override
  String quantityTonnesRange(Object min, Object max) {
    return 'टन में मात्रा ($min - $max)';
  }

  @override
  String get shareOnWhatsApp => 'WhatsApp पर साझा करें';

  @override
  String get applyForThisStock => 'इस स्टॉक के लिए आवेदन करें';

  @override
  String get applyForThisMachine => 'इस मशीन के लिए आवेदन करें';

  @override
  String get markDealDoneAndRate => 'सौदा पूरा मानें और रेट करें';

  @override
  String sendApplicationToMachineOwner(Object owner, Object machine) {
    return '$owner को $machine के लिए आवेदन भेजें?';
  }

  @override
  String get strawMarketplaceTitle => 'पराली बाज़ार';

  @override
  String get allListingsTab => 'सभी लिस्टिंग';

  @override
  String get myListingsTab => 'मेरी लिस्टिंग';

  @override
  String get sellStraw => 'पराली बेचें';

  @override
  String get deleteListingTitle => 'लिस्टिंग हटाएं?';

  @override
  String get deleteListingMessage => 'यह आपकी लिस्टिंग स्थायी रूप से हटा देगा। इसे वापस नहीं किया जा सकता।';

  @override
  String get delete => 'हटाएं';

  @override
  String get listingDeleted => 'लिस्टिंग हट गई';

  @override
  String get listingPosted => 'लिस्टिंग पोस्ट हो गई!';

  @override
  String get listingUpdated => 'लिस्टिंग अपडेट हो गई!';

  @override
  String get myStrawEmpty => 'आपने अभी तक कोई पराली लिस्टिंग नहीं की है।';

  @override
  String get noListingsYet => 'अभी कोई लिस्टिंग नहीं';

  @override
  String get beFirstSellStraw => 'जलाने के बजाय पराली बेचने वाले पहले किसान बनें।';

  @override
  String get listMyStraw => 'मेरी पराली लिस्ट करें';

  @override
  String get youTag => 'आप';

  @override
  String tonnesValue(Object value) {
    return '$value टन';
  }

  @override
  String totalValueLabel(Object value) {
    return 'कुल मूल्य: Rs $value';
  }

  @override
  String get changeHistory => 'परिवर्तन इतिहास';

  @override
  String get edit => 'संपादित करें';

  @override
  String get newLabel => 'नया';

  @override
  String get editListing => 'लिस्टिंग संपादित करें';

  @override
  String get listYourStraw => 'अपनी पराली लिस्ट करें';

  @override
  String get yourName => 'आपका नाम';

  @override
  String get districtExample => 'जिला (जैसे पटियाला)';

  @override
  String get qtyTonnesShort => 'मात्रा (टन)';

  @override
  String get pricePerTonneShort => 'कीमत/टन (Rs)';

  @override
  String get enterValidPhoneNumber => 'वैध फोन नंबर दर्ज करें';

  @override
  String get postListing => 'लिस्टिंग पोस्ट करें';

  @override
  String get rentMachineTitle => 'मशीन किराए पर लें';

  @override
  String get findMachinesTab => 'मशीन खोजें';

  @override
  String get myMachinesTab => 'मेरी मशीनें';

  @override
  String get listMyMachine => 'मेरी मशीन लिस्ट करें';

  @override
  String get removeMachineListingTitle => 'मशीन लिस्टिंग हटाएं?';

  @override
  String get removeMachineListingMessage => 'यह आपकी मशीन को लिस्टिंग से स्थायी रूप से हटा देगा।';

  @override
  String get listingRemoved => 'लिस्टिंग हट गई';

  @override
  String get machineListed => 'मशीन लिस्ट हो गई!';

  @override
  String get myMachinesEmpty => 'आपने अभी तक कोई मशीन लिस्ट नहीं की है।';

  @override
  String get noMachinesListedYet => 'अभी कोई मशीन लिस्ट नहीं';

  @override
  String get ownHappySeederPrompt => 'Happy Seeder है? इसे लिस्ट करें और Rs 1,500-2,500/एकड़ कमाएं।';

  @override
  String get perAcre => '/ एकड़';

  @override
  String get editMachine => 'मशीन संपादित करें';

  @override
  String get listYourMachine => 'अपनी मशीन लिस्ट करें';

  @override
  String get machineType => 'मशीन प्रकार';

  @override
  String get ownerName => 'मालिक का नाम';

  @override
  String get district => 'जिला';

  @override
  String get ratePerAcre => 'रेट प्रति एकड़ (Rs)';

  @override
  String get descriptionOptional => 'विवरण (वैकल्पिक)';

  @override
  String get notesOptional => 'टिप्पणी (वैकल्पिक)';

  @override
  String get contactPhone => 'संपर्क फोन';

  @override
  String get enterValidNumber => 'वैध नंबर दर्ज करें';

  @override
  String get availableNow => 'अभी उपलब्ध';

  @override
  String get visibleToAllFarmers => 'सभी किसानों को दिखाई देगी';

  @override
  String get hiddenFromSearch => 'खोज से छिपी रहेगी';

  @override
  String get listMachine => 'मशीन लिस्ट करें';

  @override
  String get listingExpired => 'लिस्टिंग समाप्त हो गई';

  @override
  String get renewListing => '60 दिनों के लिए नवीनीकरण करें';

  @override
  String get listingRenewed => 'लिस्टिंग सफलतापूर्वक नवीनीकृत हुई';

  @override
  String expiresInDays(Object days) {
    return '$days दिनों में समाप्त होगी';
  }

  @override
  String get navSchemes => 'योजनाएं';

  @override
  String get schemesTitle => 'सरकारी योजनाएं';

  @override
  String get schemesInfoBanner => 'विवरण देखने के लिए किसी योजना पर टैप करें। आवेदन के लिए हेल्पलाइन पर कॉल करें।';

  @override
  String get callHelpline => 'हेल्पलाइन पर कॉल करें';

  @override
  String get benefitLabel => 'लाभ';

  @override
  String get eligibilityLabel => 'पात्रता';

  @override
  String get scheme1Name => 'CRMC – फसल अवशेष प्रबंधन';

  @override
  String get scheme1Desc => 'फसल अवशेष प्रबंधन की केंद्रीय योजना हैप्पी सीडर, सुपर सीडर, स्ट्रॉ बेलर और पैडी स्ट्रॉ चॉपर सहित पराली प्रबंधन मशीनों पर 50% सब्सिडी प्रदान करती है। पंजाब में PADB के माध्यम से लागू की जाती है।';

  @override
  String get scheme1Benefit => '50% सब्सिडी, प्रति मशीन अधिकतम Rs 1.25 लाख';

  @override
  String get scheme1Eligibility => 'पंजाब के व्यक्तिगत किसान, FPO और सहकारी समितियां';

  @override
  String get scheme2Name => 'PADB उपकरण ऋण';

  @override
  String get scheme2Desc => 'पंजाब कृषि विकास बोर्ड पराली प्रबंधन उपकरण खरीदने के लिए कम ब्याज पर ऋण देता है। पात्र किसानों के लिए 7 साल तक की किश्तों में सब्सिडी वाले ब्याज दर पर।';

  @override
  String get scheme2Benefit => 'कम ब्याज ऋण, अधिकतम Rs 10 लाख';

  @override
  String get scheme2Eligibility => 'वैध किसान क्रेडिट कार्ड या भूमि रिकॉर्ड वाले पंजाब के किसान';

  @override
  String get scheme3Name => 'कस्टम हायरिंग सेंटर (CHC) सब्सिडी';

  @override
  String get scheme3Desc => 'पराली प्रबंधन मशीनों से सुसज्जित कस्टम हायरिंग सेंटर स्थापित करने पर 40% सब्सिडी (अधिकतम Rs 40 लाख)। CHC पड़ोसी किसानों को मशीनें किराए पर दे सकते हैं।';

  @override
  String get scheme3Benefit => '40% सब्सिडी, CHC स्थापना पर अधिकतम Rs 40 लाख';

  @override
  String get scheme3Eligibility => 'किसान उत्पादक संगठन (FPO), सहकारी समितियां और पंजीकृत समूह';

  @override
  String get scheme4Name => 'SM-SHAM इन-सीटू प्रोत्साहन';

  @override
  String get scheme4Desc => 'पंजाब सरकार की इन-सीटू पराली प्रबंधन योजना उन किसानों को सीधे प्रोत्साहन देती है जो पराली जलाने के बजाय खेत में ही पराली का प्रबंधन करते हैं। कृषि अधिकारी से सत्यापन के बाद DBT से बैंक खाते में राशि जमा होती है।';

  @override
  String get scheme4Benefit => 'Rs 2,500 प्रति एकड़, DBT के माध्यम से';

  @override
  String get scheme4Eligibility => 'सभी पंजाब किसान जो इन-सीटू पराली प्रबंधन अपनाते हैं। अपने जिला कृषि अधिकारी से संपर्क करें।';

  @override
  String get scheme5Name => 'KVK निःशुल्क प्रशिक्षण';

  @override
  String get scheme5Desc => 'पंजाब के कृषि विज्ञान केंद्र (KVK) हैप्पी सीडर संचालन, पराली बेलिंग तकनीक और पराली निपटान के वैकल्पिक तरीकों पर निःशुल्क प्रशिक्षण प्रदान करते हैं। प्रशिक्षण में व्यावहारिक क्षेत्र प्रदर्शन शामिल है।';

  @override
  String get scheme5Benefit => 'निःशुल्क प्रशिक्षण और क्षेत्र प्रदर्शन';

  @override
  String get scheme5Eligibility => 'सभी किसान। शेड्यूल के लिए अपने निकटतम KVK से संपर्क करें।';
}
