import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pa.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('pa')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'ParaliMitra'**
  String get appTitle;

  /// No description provided for @navAirQuality.
  ///
  /// In en, this message translates to:
  /// **'Air Quality'**
  String get navAirQuality;

  /// No description provided for @navStrawMarket.
  ///
  /// In en, this message translates to:
  /// **'Straw Market'**
  String get navStrawMarket;

  /// No description provided for @navRentMachine.
  ///
  /// In en, this message translates to:
  /// **'Rent Machine'**
  String get navRentMachine;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @startupFailed.
  ///
  /// In en, this message translates to:
  /// **'Startup failed'**
  String get startupFailed;

  /// No description provided for @phoneWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to\nParaliMitra'**
  String get phoneWelcome;

  /// No description provided for @enterMobileToContinue.
  ///
  /// In en, this message translates to:
  /// **'Enter your mobile number to continue.'**
  String get enterMobileToContinue;

  /// No description provided for @mobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get mobileNumber;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtp;

  /// No description provided for @otpAgreement.
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to receive an OTP on this number. Standard SMS rates may apply.'**
  String get otpAgreement;

  /// No description provided for @verifyOtpTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOtpTitle;

  /// No description provided for @enter6DigitCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get enter6DigitCode;

  /// No description provided for @sentToPhone.
  ///
  /// In en, this message translates to:
  /// **'Sent to {phone}'**
  String sentToPhone(Object phone);

  /// No description provided for @otpVerifiedOpening.
  ///
  /// In en, this message translates to:
  /// **'OTP verified. Opening dashboard...'**
  String get otpVerifiedOpening;

  /// No description provided for @otpVerifiedSuccess.
  ///
  /// In en, this message translates to:
  /// **'OTP verified successfully.'**
  String get otpVerifiedSuccess;

  /// No description provided for @verifyContinue.
  ///
  /// In en, this message translates to:
  /// **'Verify & continue'**
  String get verifyContinue;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @resendOtpIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in {seconds}s'**
  String resendOtpIn(Object seconds);

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOtp;

  /// No description provided for @wrongNumberGoBack.
  ///
  /// In en, this message translates to:
  /// **'Wrong number? Go back'**
  String get wrongNumberGoBack;

  /// No description provided for @airQualityTitle.
  ///
  /// In en, this message translates to:
  /// **'Air Quality'**
  String get airQualityTitle;

  /// No description provided for @currentPm25.
  ///
  /// In en, this message translates to:
  /// **'Current PM2.5'**
  String get currentPm25;

  /// No description provided for @noAqData.
  ///
  /// In en, this message translates to:
  /// **'No AQ data available right now.'**
  String get noAqData;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location: {location}'**
  String locationLabel(Object location);

  /// No description provided for @farmWeather.
  ///
  /// In en, this message translates to:
  /// **'Farm weather'**
  String get farmWeather;

  /// No description provided for @tempLabel.
  ///
  /// In en, this message translates to:
  /// **'Temp'**
  String get tempLabel;

  /// No description provided for @humidityLabel.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidityLabel;

  /// No description provided for @windLabel.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get windLabel;

  /// No description provided for @rainChanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Rain chance'**
  String get rainChanceLabel;

  /// No description provided for @rainLabel.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get rainLabel;

  /// No description provided for @farmerAdvisories.
  ///
  /// In en, this message translates to:
  /// **'Farmer advisories'**
  String get farmerAdvisories;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @aqCategoryGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get aqCategoryGood;

  /// No description provided for @aqCategoryModerate.
  ///
  /// In en, this message translates to:
  /// **'Moderate'**
  String get aqCategoryModerate;

  /// No description provided for @aqCategoryUnhealthySensitive.
  ///
  /// In en, this message translates to:
  /// **'Unhealthy for sensitive groups'**
  String get aqCategoryUnhealthySensitive;

  /// No description provided for @aqCategoryUnhealthy.
  ///
  /// In en, this message translates to:
  /// **'Unhealthy'**
  String get aqCategoryUnhealthy;

  /// No description provided for @aqCategoryVeryUnhealthy.
  ///
  /// In en, this message translates to:
  /// **'Very unhealthy'**
  String get aqCategoryVeryUnhealthy;

  /// No description provided for @tipRainLikely.
  ///
  /// In en, this message translates to:
  /// **'Rain likely soon. Avoid spraying and keep harvested straw covered.'**
  String get tipRainLikely;

  /// No description provided for @tipStrongWind.
  ///
  /// In en, this message translates to:
  /// **'Strong wind expected. Postpone pesticide spraying and secure loose sheets.'**
  String get tipStrongWind;

  /// No description provided for @tipHighHeat.
  ///
  /// In en, this message translates to:
  /// **'High heat stress risk. Prefer irrigation in early morning or evening.'**
  String get tipHighHeat;

  /// No description provided for @tipHighHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity is high. Monitor crops for fungal disease signs.'**
  String get tipHighHumidity;

  /// No description provided for @tipStableWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather is stable now. Good window for routine field operations.'**
  String get tipStableWeather;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get myProfile;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutConfirmTitle;

  /// No description provided for @signOutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'You will need to log in again with your phone number.'**
  String get signOutConfirmMessage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use darker colors across the app'**
  String get darkModeSubtitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose app language'**
  String get languageSubtitle;

  /// No description provided for @displayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// No description provided for @nameUpdated.
  ///
  /// In en, this message translates to:
  /// **'Name updated!'**
  String get nameUpdated;

  /// No description provided for @addYourName.
  ///
  /// In en, this message translates to:
  /// **'Add your name'**
  String get addYourName;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @myStrawListings.
  ///
  /// In en, this message translates to:
  /// **'My straw listings'**
  String get myStrawListings;

  /// No description provided for @myMachineListings.
  ///
  /// In en, this message translates to:
  /// **'My machine listings'**
  String get myMachineListings;

  /// No description provided for @noStrawListingsYet.
  ///
  /// In en, this message translates to:
  /// **'No straw listings yet'**
  String get noStrawListingsYet;

  /// No description provided for @noMachineListingsYet.
  ///
  /// In en, this message translates to:
  /// **'No machine listings yet'**
  String get noMachineListingsYet;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @incomingRequests.
  ///
  /// In en, this message translates to:
  /// **'Incoming requests'**
  String get incomingRequests;

  /// No description provided for @noIncomingRequestsYet.
  ///
  /// In en, this message translates to:
  /// **'No incoming requests yet'**
  String get noIncomingRequestsYet;

  /// No description provided for @requestAccepted.
  ///
  /// In en, this message translates to:
  /// **'Request accepted'**
  String get requestAccepted;

  /// No description provided for @requestRejected.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get requestRejected;

  /// No description provided for @requestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get requestCancelled;

  /// No description provided for @myApplications.
  ///
  /// In en, this message translates to:
  /// **'My applications'**
  String get myApplications;

  /// No description provided for @noApplicationsYet.
  ///
  /// In en, this message translates to:
  /// **'You have not applied to any listings yet'**
  String get noApplicationsYet;

  /// No description provided for @noRequestsForStatus.
  ///
  /// In en, this message translates to:
  /// **'No {status} requests'**
  String noRequestsForStatus(Object status);

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @buyerLabel.
  ///
  /// In en, this message translates to:
  /// **'Buyer: {phone}'**
  String buyerLabel(Object phone);

  /// No description provided for @strawRequestSummary.
  ///
  /// In en, this message translates to:
  /// **'Straw: {qty} t at Rs {price}/t'**
  String strawRequestSummary(Object qty, Object price);

  /// No description provided for @machineRequestSummary.
  ///
  /// In en, this message translates to:
  /// **'{type} at Rs {rate}/acre'**
  String machineRequestSummary(Object type, Object rate);

  /// No description provided for @machineFallbackName.
  ///
  /// In en, this message translates to:
  /// **'Machine'**
  String get machineFallbackName;

  /// No description provided for @strawRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Straw request: {qty} t'**
  String strawRequestTitle(Object qty);

  /// No description provided for @machineRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Machine request: {type}'**
  String machineRequestTitle(Object type);

  /// No description provided for @sellerLabel.
  ///
  /// In en, this message translates to:
  /// **'Seller: {phone}'**
  String sellerLabel(Object phone);

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @applyForStrawStock.
  ///
  /// In en, this message translates to:
  /// **'Apply for straw stock'**
  String get applyForStrawStock;

  /// No description provided for @applyForMachine.
  ///
  /// In en, this message translates to:
  /// **'Apply for machine'**
  String get applyForMachine;

  /// No description provided for @requiredTonnes.
  ///
  /// In en, this message translates to:
  /// **'Required tonnes'**
  String get requiredTonnes;

  /// No description provided for @applicationSubmittedToSeller.
  ///
  /// In en, this message translates to:
  /// **'Application submitted to seller.'**
  String get applicationSubmittedToSeller;

  /// No description provided for @applicationSubmittedToOwner.
  ///
  /// In en, this message translates to:
  /// **'Application submitted to owner.'**
  String get applicationSubmittedToOwner;

  /// No description provided for @rateDealTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate this deal'**
  String get rateDealTitle;

  /// No description provided for @experienceWith.
  ///
  /// In en, this message translates to:
  /// **'How was your experience with {name}?'**
  String experienceWith(Object name);

  /// No description provided for @reviewNoteOptional.
  ///
  /// In en, this message translates to:
  /// **'Review note (optional)'**
  String get reviewNoteOptional;

  /// No description provided for @submitRating.
  ///
  /// In en, this message translates to:
  /// **'Submit rating'**
  String get submitRating;

  /// No description provided for @ratingSubmittedThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks! Rating submitted.'**
  String get ratingSubmittedThanks;

  /// No description provided for @couldNotOpenWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Could not open WhatsApp.'**
  String get couldNotOpenWhatsApp;

  /// No description provided for @filterListings.
  ///
  /// In en, this message translates to:
  /// **'Filter listings'**
  String get filterListings;

  /// No description provided for @searchDistrict.
  ///
  /// In en, this message translates to:
  /// **'Search district'**
  String get searchDistrict;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @noListingsMatchFilters.
  ///
  /// In en, this message translates to:
  /// **'No listings match your filters.'**
  String get noListingsMatchFilters;

  /// No description provided for @districtFilterChip.
  ///
  /// In en, this message translates to:
  /// **'District: {district}'**
  String districtFilterChip(Object district);

  /// No description provided for @priceFilterChip.
  ///
  /// In en, this message translates to:
  /// **'Price: Rs {min}-Rs {max}'**
  String priceFilterChip(Object min, Object max);

  /// No description provided for @qtyFilterChip.
  ///
  /// In en, this message translates to:
  /// **'Qty: {min}-{max} t'**
  String qtyFilterChip(Object min, Object max);

  /// No description provided for @pricePerTonneRange.
  ///
  /// In en, this message translates to:
  /// **'Price per tonne (Rs {min} - Rs {max})'**
  String pricePerTonneRange(Object min, Object max);

  /// No description provided for @quantityTonnesRange.
  ///
  /// In en, this message translates to:
  /// **'Quantity in tonnes ({min} - {max})'**
  String quantityTonnesRange(Object min, Object max);

  /// No description provided for @shareOnWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share on WhatsApp'**
  String get shareOnWhatsApp;

  /// No description provided for @applyForThisStock.
  ///
  /// In en, this message translates to:
  /// **'Apply for this stock'**
  String get applyForThisStock;

  /// No description provided for @applyForThisMachine.
  ///
  /// In en, this message translates to:
  /// **'Apply for this machine'**
  String get applyForThisMachine;

  /// No description provided for @markDealDoneAndRate.
  ///
  /// In en, this message translates to:
  /// **'Mark deal done & rate'**
  String get markDealDoneAndRate;

  /// No description provided for @sendApplicationToMachineOwner.
  ///
  /// In en, this message translates to:
  /// **'Send application to {owner} for {machine}?'**
  String sendApplicationToMachineOwner(Object owner, Object machine);

  /// No description provided for @strawMarketplaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Straw marketplace'**
  String get strawMarketplaceTitle;

  /// No description provided for @allListingsTab.
  ///
  /// In en, this message translates to:
  /// **'All listings'**
  String get allListingsTab;

  /// No description provided for @myListingsTab.
  ///
  /// In en, this message translates to:
  /// **'My listings'**
  String get myListingsTab;

  /// No description provided for @sellStraw.
  ///
  /// In en, this message translates to:
  /// **'Sell straw'**
  String get sellStraw;

  /// No description provided for @deleteListingTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete listing?'**
  String get deleteListingTitle;

  /// No description provided for @deleteListingMessage.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove your listing. This action cannot be undone.'**
  String get deleteListingMessage;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @listingDeleted.
  ///
  /// In en, this message translates to:
  /// **'Listing deleted'**
  String get listingDeleted;

  /// No description provided for @listingPosted.
  ///
  /// In en, this message translates to:
  /// **'Listing posted!'**
  String get listingPosted;

  /// No description provided for @listingUpdated.
  ///
  /// In en, this message translates to:
  /// **'Listing updated!'**
  String get listingUpdated;

  /// No description provided for @myStrawEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t listed any straw yet.'**
  String get myStrawEmpty;

  /// No description provided for @noListingsYet.
  ///
  /// In en, this message translates to:
  /// **'No listings yet'**
  String get noListingsYet;

  /// No description provided for @beFirstSellStraw.
  ///
  /// In en, this message translates to:
  /// **'Be the first farmer to sell straw instead of burning it.'**
  String get beFirstSellStraw;

  /// No description provided for @listMyStraw.
  ///
  /// In en, this message translates to:
  /// **'List my straw'**
  String get listMyStraw;

  /// No description provided for @youTag.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youTag;

  /// No description provided for @tonnesValue.
  ///
  /// In en, this message translates to:
  /// **'{value} tonnes'**
  String tonnesValue(Object value);

  /// No description provided for @totalValueLabel.
  ///
  /// In en, this message translates to:
  /// **'Total value: Rs {value}'**
  String totalValueLabel(Object value);

  /// No description provided for @changeHistory.
  ///
  /// In en, this message translates to:
  /// **'Change history'**
  String get changeHistory;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @newLabel.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newLabel;

  /// No description provided for @editListing.
  ///
  /// In en, this message translates to:
  /// **'Edit listing'**
  String get editListing;

  /// No description provided for @listYourStraw.
  ///
  /// In en, this message translates to:
  /// **'List your straw'**
  String get listYourStraw;

  /// No description provided for @yourName.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get yourName;

  /// No description provided for @districtExample.
  ///
  /// In en, this message translates to:
  /// **'District (e.g. Patiala)'**
  String get districtExample;

  /// No description provided for @qtyTonnesShort.
  ///
  /// In en, this message translates to:
  /// **'Qty (tonnes)'**
  String get qtyTonnesShort;

  /// No description provided for @pricePerTonneShort.
  ///
  /// In en, this message translates to:
  /// **'Price/tonne (Rs)'**
  String get pricePerTonneShort;

  /// No description provided for @enterValidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter valid phone number'**
  String get enterValidPhoneNumber;

  /// No description provided for @postListing.
  ///
  /// In en, this message translates to:
  /// **'Post listing'**
  String get postListing;

  /// No description provided for @rentMachineTitle.
  ///
  /// In en, this message translates to:
  /// **'Rent a machine'**
  String get rentMachineTitle;

  /// No description provided for @findMachinesTab.
  ///
  /// In en, this message translates to:
  /// **'Find machines'**
  String get findMachinesTab;

  /// No description provided for @myMachinesTab.
  ///
  /// In en, this message translates to:
  /// **'My machines'**
  String get myMachinesTab;

  /// No description provided for @listMyMachine.
  ///
  /// In en, this message translates to:
  /// **'List my machine'**
  String get listMyMachine;

  /// No description provided for @removeMachineListingTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove machine listing?'**
  String get removeMachineListingTitle;

  /// No description provided for @removeMachineListingMessage.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove your machine from the listings.'**
  String get removeMachineListingMessage;

  /// No description provided for @listingRemoved.
  ///
  /// In en, this message translates to:
  /// **'Listing removed'**
  String get listingRemoved;

  /// No description provided for @machineListed.
  ///
  /// In en, this message translates to:
  /// **'Machine listed!'**
  String get machineListed;

  /// No description provided for @myMachinesEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t listed any machines yet.'**
  String get myMachinesEmpty;

  /// No description provided for @noMachinesListedYet.
  ///
  /// In en, this message translates to:
  /// **'No machines listed yet'**
  String get noMachinesListedYet;

  /// No description provided for @ownHappySeederPrompt.
  ///
  /// In en, this message translates to:
  /// **'Own a Happy Seeder? List it and earn Rs 1,500-2,500/acre.'**
  String get ownHappySeederPrompt;

  /// No description provided for @perAcre.
  ///
  /// In en, this message translates to:
  /// **'/ acre'**
  String get perAcre;

  /// No description provided for @editMachine.
  ///
  /// In en, this message translates to:
  /// **'Edit machine'**
  String get editMachine;

  /// No description provided for @listYourMachine.
  ///
  /// In en, this message translates to:
  /// **'List your machine'**
  String get listYourMachine;

  /// No description provided for @machineType.
  ///
  /// In en, this message translates to:
  /// **'Machine type'**
  String get machineType;

  /// No description provided for @ownerName.
  ///
  /// In en, this message translates to:
  /// **'Owner name'**
  String get ownerName;

  /// No description provided for @district.
  ///
  /// In en, this message translates to:
  /// **'District'**
  String get district;

  /// No description provided for @ratePerAcre.
  ///
  /// In en, this message translates to:
  /// **'Rate per acre (Rs)'**
  String get ratePerAcre;

  /// No description provided for @descriptionOptional.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptional;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @contactPhone.
  ///
  /// In en, this message translates to:
  /// **'Contact phone'**
  String get contactPhone;

  /// No description provided for @enterValidNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter valid number'**
  String get enterValidNumber;

  /// No description provided for @availableNow.
  ///
  /// In en, this message translates to:
  /// **'Available now'**
  String get availableNow;

  /// No description provided for @visibleToAllFarmers.
  ///
  /// In en, this message translates to:
  /// **'Visible to all farmers'**
  String get visibleToAllFarmers;

  /// No description provided for @hiddenFromSearch.
  ///
  /// In en, this message translates to:
  /// **'Hidden from search'**
  String get hiddenFromSearch;

  /// No description provided for @listMachine.
  ///
  /// In en, this message translates to:
  /// **'List machine'**
  String get listMachine;

  /// No description provided for @listingExpired.
  ///
  /// In en, this message translates to:
  /// **'Listing Expired'**
  String get listingExpired;

  /// No description provided for @renewListing.
  ///
  /// In en, this message translates to:
  /// **'Renew for 60 Days'**
  String get renewListing;

  /// No description provided for @listingRenewed.
  ///
  /// In en, this message translates to:
  /// **'Listing renewed successfully'**
  String get listingRenewed;

  /// No description provided for @expiresInDays.
  ///
  /// In en, this message translates to:
  /// **'Expires in {days} days'**
  String expiresInDays(Object days);

  /// No description provided for @navSchemes.
  ///
  /// In en, this message translates to:
  /// **'Schemes'**
  String get navSchemes;

  /// No description provided for @schemesTitle.
  ///
  /// In en, this message translates to:
  /// **'Govt. Schemes'**
  String get schemesTitle;

  /// No description provided for @schemesInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'Tap a scheme to see details. Call the helpline to apply or learn more.'**
  String get schemesInfoBanner;

  /// No description provided for @callHelpline.
  ///
  /// In en, this message translates to:
  /// **'Call Helpline'**
  String get callHelpline;

  /// No description provided for @benefitLabel.
  ///
  /// In en, this message translates to:
  /// **'Benefit'**
  String get benefitLabel;

  /// No description provided for @eligibilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Eligibility'**
  String get eligibilityLabel;

  /// No description provided for @scheme1Name.
  ///
  /// In en, this message translates to:
  /// **'CRMC – Crop Residue Management'**
  String get scheme1Name;

  /// No description provided for @scheme1Desc.
  ///
  /// In en, this message translates to:
  /// **'Central Sector Scheme on Crop Residue Management provides 50% subsidy on straw management machinery including Happy Seeder, Super Seeder, Straw Baler, and Paddy Straw Chopper. Implemented through PADB in Punjab.'**
  String get scheme1Desc;

  /// No description provided for @scheme1Benefit.
  ///
  /// In en, this message translates to:
  /// **'50% subsidy, up to Rs 1.25 lakh per machine'**
  String get scheme1Benefit;

  /// No description provided for @scheme1Eligibility.
  ///
  /// In en, this message translates to:
  /// **'Individual farmers, FPOs, and cooperative societies in Punjab'**
  String get scheme1Eligibility;

  /// No description provided for @scheme2Name.
  ///
  /// In en, this message translates to:
  /// **'PADB Equipment Loan'**
  String get scheme2Name;

  /// No description provided for @scheme2Desc.
  ///
  /// In en, this message translates to:
  /// **'Punjab Agricultural Development Board offers low-interest loans for purchasing straw management equipment. Repayment periods up to 7 years with subsidised interest rates for eligible farmers.'**
  String get scheme2Desc;

  /// No description provided for @scheme2Benefit.
  ///
  /// In en, this message translates to:
  /// **'Low-interest loan, up to Rs 10 lakh'**
  String get scheme2Benefit;

  /// No description provided for @scheme2Eligibility.
  ///
  /// In en, this message translates to:
  /// **'Punjab farmers with valid Kisan Credit Card or land record'**
  String get scheme2Eligibility;

  /// No description provided for @scheme3Name.
  ///
  /// In en, this message translates to:
  /// **'Custom Hiring Centre (CHC) Subsidy'**
  String get scheme3Name;

  /// No description provided for @scheme3Desc.
  ///
  /// In en, this message translates to:
  /// **'40% subsidy (up to Rs 40 lakh) for setting up Custom Hiring Centres equipped with straw management machinery. CHCs can rent machines to nearby farmers, making equipment accessible without individual ownership.'**
  String get scheme3Desc;

  /// No description provided for @scheme3Benefit.
  ///
  /// In en, this message translates to:
  /// **'40% subsidy, up to Rs 40 lakh for CHC setup'**
  String get scheme3Benefit;

  /// No description provided for @scheme3Eligibility.
  ///
  /// In en, this message translates to:
  /// **'Farmer Producer Organisations (FPOs), cooperatives, and registered groups'**
  String get scheme3Eligibility;

  /// No description provided for @scheme4Name.
  ///
  /// In en, this message translates to:
  /// **'SM-SHAM In-Situ Incentive'**
  String get scheme4Name;

  /// No description provided for @scheme4Desc.
  ///
  /// In en, this message translates to:
  /// **'Punjab Government\'s in-situ straw management scheme provides a direct incentive to farmers who manage paddy straw in-field instead of burning it. Amount credited directly to bank account via DBT after verification by agriculture officer.'**
  String get scheme4Desc;

  /// No description provided for @scheme4Benefit.
  ///
  /// In en, this message translates to:
  /// **'Rs 2,500 per acre, paid via DBT'**
  String get scheme4Benefit;

  /// No description provided for @scheme4Eligibility.
  ///
  /// In en, this message translates to:
  /// **'All Punjab farmers who adopt in-situ straw management. Contact your District Agriculture Officer.'**
  String get scheme4Eligibility;

  /// No description provided for @scheme5Name.
  ///
  /// In en, this message translates to:
  /// **'KVK Free Training'**
  String get scheme5Name;

  /// No description provided for @scheme5Desc.
  ///
  /// In en, this message translates to:
  /// **'Krishi Vigyan Kendras (KVKs) across Punjab offer free training on Happy Seeder operation, straw baling techniques, and alternate straw disposal methods. Training includes hands-on field demonstrations.'**
  String get scheme5Desc;

  /// No description provided for @scheme5Benefit.
  ///
  /// In en, this message translates to:
  /// **'Free training and field demonstrations'**
  String get scheme5Benefit;

  /// No description provided for @scheme5Eligibility.
  ///
  /// In en, this message translates to:
  /// **'All farmers. Contact your nearest KVK for schedule.'**
  String get scheme5Eligibility;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hi', 'pa'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'hi': return AppLocalizationsHi();
    case 'pa': return AppLocalizationsPa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
