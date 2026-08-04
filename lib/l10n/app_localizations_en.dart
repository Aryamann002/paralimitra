// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'ParaliMitra';

  @override
  String get navAirQuality => 'Air Quality';

  @override
  String get navStrawMarket => 'Straw Market';

  @override
  String get navRentMachine => 'Rent Machine';

  @override
  String get navProfile => 'Profile';

  @override
  String get startupFailed => 'Startup failed';

  @override
  String get phoneWelcome => 'Welcome to\nParaliMitra';

  @override
  String get enterMobileToContinue => 'Enter your mobile number to continue.';

  @override
  String get mobileNumber => 'Mobile number';

  @override
  String get sendOtp => 'Send OTP';

  @override
  String get otpAgreement => 'By continuing you agree to receive an OTP on this number. Standard SMS rates may apply.';

  @override
  String get verifyOtpTitle => 'Verify OTP';

  @override
  String get enter6DigitCode => 'Enter the 6-digit code';

  @override
  String sentToPhone(Object phone) {
    return 'Sent to $phone';
  }

  @override
  String get otpVerifiedOpening => 'OTP verified. Opening dashboard...';

  @override
  String get otpVerifiedSuccess => 'OTP verified successfully.';

  @override
  String get verifyContinue => 'Verify & continue';

  @override
  String get sending => 'Sending...';

  @override
  String resendOtpIn(Object seconds) {
    return 'Resend OTP in ${seconds}s';
  }

  @override
  String get resendOtp => 'Resend OTP';

  @override
  String get wrongNumberGoBack => 'Wrong number? Go back';

  @override
  String get airQualityTitle => 'Air Quality';

  @override
  String get currentPm25 => 'Current PM2.5';

  @override
  String get noAqData => 'No AQ data available right now.';

  @override
  String locationLabel(Object location) {
    return 'Location: $location';
  }

  @override
  String get farmWeather => 'Farm weather';

  @override
  String get tempLabel => 'Temp';

  @override
  String get humidityLabel => 'Humidity';

  @override
  String get windLabel => 'Wind';

  @override
  String get rainChanceLabel => 'Rain chance';

  @override
  String get rainLabel => 'Rain';

  @override
  String get farmerAdvisories => 'Farmer advisories';

  @override
  String get refresh => 'Refresh';

  @override
  String get aqCategoryGood => 'Good';

  @override
  String get aqCategoryModerate => 'Moderate';

  @override
  String get aqCategoryUnhealthySensitive => 'Unhealthy for sensitive groups';

  @override
  String get aqCategoryUnhealthy => 'Unhealthy';

  @override
  String get aqCategoryVeryUnhealthy => 'Very unhealthy';

  @override
  String get tipRainLikely => 'Rain likely soon. Avoid spraying and keep harvested straw covered.';

  @override
  String get tipStrongWind => 'Strong wind expected. Postpone pesticide spraying and secure loose sheets.';

  @override
  String get tipHighHeat => 'High heat stress risk. Prefer irrigation in early morning or evening.';

  @override
  String get tipHighHumidity => 'Humidity is high. Monitor crops for fungal disease signs.';

  @override
  String get tipStableWeather => 'Weather is stable now. Good window for routine field operations.';

  @override
  String get myProfile => 'My profile';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirmTitle => 'Sign out?';

  @override
  String get signOutConfirmMessage => 'You will need to log in again with your phone number.';

  @override
  String get cancel => 'Cancel';

  @override
  String get appearance => 'Appearance';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get darkModeSubtitle => 'Use darker colors across the app';

  @override
  String get language => 'Language';

  @override
  String get languageSubtitle => 'Choose app language';

  @override
  String get displayName => 'Display name';

  @override
  String get nameUpdated => 'Name updated!';

  @override
  String get addYourName => 'Add your name';

  @override
  String get save => 'Save';

  @override
  String get myStrawListings => 'My straw listings';

  @override
  String get myMachineListings => 'My machine listings';

  @override
  String get noStrawListingsYet => 'No straw listings yet';

  @override
  String get noMachineListingsYet => 'No machine listings yet';

  @override
  String get available => 'Available';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get incomingRequests => 'Incoming requests';

  @override
  String get noIncomingRequestsYet => 'No incoming requests yet';

  @override
  String get requestAccepted => 'Request accepted';

  @override
  String get requestRejected => 'Request rejected';

  @override
  String get requestCancelled => 'Request cancelled';

  @override
  String get myApplications => 'My applications';

  @override
  String get noApplicationsYet => 'You have not applied to any listings yet';

  @override
  String noRequestsForStatus(Object status) {
    return 'No $status requests';
  }

  @override
  String get filterAll => 'All';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get reject => 'Reject';

  @override
  String get accept => 'Accept';

  @override
  String buyerLabel(Object phone) {
    return 'Buyer: $phone';
  }

  @override
  String strawRequestSummary(Object qty, Object price) {
    return 'Straw: $qty t at Rs $price/t';
  }

  @override
  String machineRequestSummary(Object type, Object rate) {
    return '$type at Rs $rate/acre';
  }

  @override
  String get machineFallbackName => 'Machine';

  @override
  String strawRequestTitle(Object qty) {
    return 'Straw request: $qty t';
  }

  @override
  String machineRequestTitle(Object type) {
    return 'Machine request: $type';
  }

  @override
  String sellerLabel(Object phone) {
    return 'Seller: $phone';
  }

  @override
  String get apply => 'Apply';

  @override
  String get applyForStrawStock => 'Apply for straw stock';

  @override
  String get applyForMachine => 'Apply for machine';

  @override
  String get requiredTonnes => 'Required tonnes';

  @override
  String get applicationSubmittedToSeller => 'Application submitted to seller.';

  @override
  String get applicationSubmittedToOwner => 'Application submitted to owner.';

  @override
  String get rateDealTitle => 'Rate this deal';

  @override
  String experienceWith(Object name) {
    return 'How was your experience with $name?';
  }

  @override
  String get reviewNoteOptional => 'Review note (optional)';

  @override
  String get submitRating => 'Submit rating';

  @override
  String get ratingSubmittedThanks => 'Thanks! Rating submitted.';

  @override
  String get couldNotOpenWhatsApp => 'Could not open WhatsApp.';

  @override
  String get filterListings => 'Filter listings';

  @override
  String get searchDistrict => 'Search district';

  @override
  String get filter => 'Filter';

  @override
  String get reset => 'Reset';

  @override
  String get noListingsMatchFilters => 'No listings match your filters.';

  @override
  String districtFilterChip(Object district) {
    return 'District: $district';
  }

  @override
  String priceFilterChip(Object min, Object max) {
    return 'Price: Rs $min-Rs $max';
  }

  @override
  String qtyFilterChip(Object min, Object max) {
    return 'Qty: $min-$max t';
  }

  @override
  String pricePerTonneRange(Object min, Object max) {
    return 'Price per tonne (Rs $min - Rs $max)';
  }

  @override
  String quantityTonnesRange(Object min, Object max) {
    return 'Quantity in tonnes ($min - $max)';
  }

  @override
  String get shareOnWhatsApp => 'Share on WhatsApp';

  @override
  String get applyForThisStock => 'Apply for this stock';

  @override
  String get applyForThisMachine => 'Apply for this machine';

  @override
  String get markDealDoneAndRate => 'Mark deal done & rate';

  @override
  String sendApplicationToMachineOwner(Object owner, Object machine) {
    return 'Send application to $owner for $machine?';
  }

  @override
  String get strawMarketplaceTitle => 'Straw marketplace';

  @override
  String get allListingsTab => 'All listings';

  @override
  String get myListingsTab => 'My listings';

  @override
  String get sellStraw => 'Sell straw';

  @override
  String get deleteListingTitle => 'Delete listing?';

  @override
  String get deleteListingMessage => 'This will permanently remove your listing. This action cannot be undone.';

  @override
  String get delete => 'Delete';

  @override
  String get listingDeleted => 'Listing deleted';

  @override
  String get listingPosted => 'Listing posted!';

  @override
  String get listingUpdated => 'Listing updated!';

  @override
  String get myStrawEmpty => 'You haven\'t listed any straw yet.';

  @override
  String get noListingsYet => 'No listings yet';

  @override
  String get beFirstSellStraw => 'Be the first farmer to sell straw instead of burning it.';

  @override
  String get listMyStraw => 'List my straw';

  @override
  String get youTag => 'You';

  @override
  String tonnesValue(Object value) {
    return '$value tonnes';
  }

  @override
  String totalValueLabel(Object value) {
    return 'Total value: Rs $value';
  }

  @override
  String get changeHistory => 'Change history';

  @override
  String get edit => 'Edit';

  @override
  String get newLabel => 'New';

  @override
  String get editListing => 'Edit listing';

  @override
  String get listYourStraw => 'List your straw';

  @override
  String get yourName => 'Your name';

  @override
  String get districtExample => 'District (e.g. Patiala)';

  @override
  String get qtyTonnesShort => 'Qty (tonnes)';

  @override
  String get pricePerTonneShort => 'Price/tonne (Rs)';

  @override
  String get enterValidPhoneNumber => 'Enter valid phone number';

  @override
  String get postListing => 'Post listing';

  @override
  String get rentMachineTitle => 'Rent a machine';

  @override
  String get findMachinesTab => 'Find machines';

  @override
  String get myMachinesTab => 'My machines';

  @override
  String get listMyMachine => 'List my machine';

  @override
  String get removeMachineListingTitle => 'Remove machine listing?';

  @override
  String get removeMachineListingMessage => 'This will permanently remove your machine from the listings.';

  @override
  String get listingRemoved => 'Listing removed';

  @override
  String get machineListed => 'Machine listed!';

  @override
  String get myMachinesEmpty => 'You haven\'t listed any machines yet.';

  @override
  String get noMachinesListedYet => 'No machines listed yet';

  @override
  String get ownHappySeederPrompt => 'Own a Happy Seeder? List it and earn Rs 1,500-2,500/acre.';

  @override
  String get perAcre => '/ acre';

  @override
  String get editMachine => 'Edit machine';

  @override
  String get listYourMachine => 'List your machine';

  @override
  String get machineType => 'Machine type';

  @override
  String get ownerName => 'Owner name';

  @override
  String get district => 'District';

  @override
  String get ratePerAcre => 'Rate per acre (Rs)';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get contactPhone => 'Contact phone';

  @override
  String get enterValidNumber => 'Enter valid number';

  @override
  String get availableNow => 'Available now';

  @override
  String get visibleToAllFarmers => 'Visible to all farmers';

  @override
  String get hiddenFromSearch => 'Hidden from search';

  @override
  String get listMachine => 'List machine';

  @override
  String get listingExpired => 'Listing Expired';

  @override
  String get renewListing => 'Renew for 60 Days';

  @override
  String get listingRenewed => 'Listing renewed successfully';

  @override
  String expiresInDays(Object days) {
    return 'Expires in $days days';
  }

  @override
  String get navSchemes => 'Schemes';

  @override
  String get schemesTitle => 'Govt. Schemes';

  @override
  String get schemesInfoBanner => 'Tap a scheme to see details. Call the helpline to apply or learn more.';

  @override
  String get callHelpline => 'Call Helpline';

  @override
  String get benefitLabel => 'Benefit';

  @override
  String get eligibilityLabel => 'Eligibility';

  @override
  String get scheme1Name => 'CRMC – Crop Residue Management';

  @override
  String get scheme1Desc => 'Central Sector Scheme on Crop Residue Management provides 50% subsidy on straw management machinery including Happy Seeder, Super Seeder, Straw Baler, and Paddy Straw Chopper. Implemented through PADB in Punjab.';

  @override
  String get scheme1Benefit => '50% subsidy, up to Rs 1.25 lakh per machine';

  @override
  String get scheme1Eligibility => 'Individual farmers, FPOs, and cooperative societies in Punjab';

  @override
  String get scheme2Name => 'PADB Equipment Loan';

  @override
  String get scheme2Desc => 'Punjab Agricultural Development Board offers low-interest loans for purchasing straw management equipment. Repayment periods up to 7 years with subsidised interest rates for eligible farmers.';

  @override
  String get scheme2Benefit => 'Low-interest loan, up to Rs 10 lakh';

  @override
  String get scheme2Eligibility => 'Punjab farmers with valid Kisan Credit Card or land record';

  @override
  String get scheme3Name => 'Custom Hiring Centre (CHC) Subsidy';

  @override
  String get scheme3Desc => '40% subsidy (up to Rs 40 lakh) for setting up Custom Hiring Centres equipped with straw management machinery. CHCs can rent machines to nearby farmers, making equipment accessible without individual ownership.';

  @override
  String get scheme3Benefit => '40% subsidy, up to Rs 40 lakh for CHC setup';

  @override
  String get scheme3Eligibility => 'Farmer Producer Organisations (FPOs), cooperatives, and registered groups';

  @override
  String get scheme4Name => 'SM-SHAM In-Situ Incentive';

  @override
  String get scheme4Desc => 'Punjab Government\'s in-situ straw management scheme provides a direct incentive to farmers who manage paddy straw in-field instead of burning it. Amount credited directly to bank account via DBT after verification by agriculture officer.';

  @override
  String get scheme4Benefit => 'Rs 2,500 per acre, paid via DBT';

  @override
  String get scheme4Eligibility => 'All Punjab farmers who adopt in-situ straw management. Contact your District Agriculture Officer.';

  @override
  String get scheme5Name => 'KVK Free Training';

  @override
  String get scheme5Desc => 'Krishi Vigyan Kendras (KVKs) across Punjab offer free training on Happy Seeder operation, straw baling techniques, and alternate straw disposal methods. Training includes hands-on field demonstrations.';

  @override
  String get scheme5Benefit => 'Free training and field demonstrations';

  @override
  String get scheme5Eligibility => 'All farmers. Contact your nearest KVK for schedule.';
}
