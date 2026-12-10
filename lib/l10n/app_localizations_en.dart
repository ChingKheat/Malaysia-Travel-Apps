// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get categoryIllustration => 'Category illustration';

  @override
  String get profileCountry => 'Country / Region';

  @override
  String get unscheduledSelectedPlaces => 'Unscheduled selected places';

  @override
  String get selectedPlacesHelp =>
      'We’ll try to fit these places into your trip.';

  @override
  String get profileChangePhoto => 'Change photo';

  @override
  String get profilePhotoSaved => 'Profile photo updated.';

  @override
  String get profilePhotoInvalid =>
      'Choose a JPEG, PNG or WebP photo under 2 MB.';

  @override
  String get scanAddToItinerary => 'Add to itinerary';

  @override
  String get scanAddedToPlan => 'Added to plan';

  @override
  String get scanPlanPlaces => 'Places selected for your plan';

  @override
  String get scanPlanOnePlace => '1 place';

  @override
  String get scanAddToWishlist => 'Add to Saved Places';

  @override
  String get scanWishlist => 'Wishlist';

  @override
  String get scanWishlistAddToPlan => 'Add to plan';

  @override
  String get scanWishlistAddNote => 'Add a note';

  @override
  String get scanWishlistNote => 'Your note';

  @override
  String get savedPlaceNoteLabel => 'Note';

  @override
  String get scanWishlistNoteHint => 'Why do you want to visit?';

  @override
  String get scanWishlistNoteFailed => 'Could not save your note. Try again.';

  @override
  String get scanWishlistNothingToPlan =>
      'Select a place with a known location to add to your plan.';

  @override
  String get scanWishlistOtherPlaces => 'Location needed';

  @override
  String get scanWishlistLocationHelp =>
      'An exact location is needed before this place can be added to a plan.';

  @override
  String get scanClearWishlist => 'Clear wishlist';

  @override
  String get scanRemoveSelected => 'Remove selected';

  @override
  String get scanClearAll => 'Clear all';

  @override
  String get scanSelectAll => 'Select all';

  @override
  String get scanViewWishlist => 'View wishlist';

  @override
  String get scanWishlistEmpty => 'Places you save will appear here.';

  @override
  String get scanOriginalPhoto => 'Original Photo';

  @override
  String get scanResult => 'Scan result';

  @override
  String get scanQuickLandmarks => 'Explore landmarks near you';

  @override
  String scanQuickLandmarksMap(String area) {
    return 'Landmarks near $area';
  }

  @override
  String get scanQuickLandmarksHint =>
      'Tap a place to see its story and details.';

  @override
  String get scanScannedLandmark => 'the scanned landmark';

  @override
  String get scanMapLocation => 'your current location';

  @override
  String scanDistanceWalk(int minutes, String distance, String origin) {
    return 'About $minutes min walk · $distance from $origin';
  }

  @override
  String scanDistanceAway(String distance, String origin) {
    return '$distance from $origin';
  }

  @override
  String get scanDistanceUnavailable =>
      'Distance unavailable until location is known';

  @override
  String get scanMapSearchHelp => 'Search more places on Google Maps';

  @override
  String get scanNoItinerary =>
      'Save an itinerary first, then choose a day to add this place.';

  @override
  String get scanStopAlreadyAdded => 'This place is already on that day.';

  @override
  String get scanStopLocationUnavailable =>
      'The place location is unavailable. Try again when place details load.';

  @override
  String get appLanguage => 'App Language';

  @override
  String get languageChanged => 'Language changed.';

  @override
  String get languageSessionOnly =>
      'Language changed for this session. Could not save your preference.';

  @override
  String get home => 'Home';

  @override
  String get explore => 'Explore';

  @override
  String get community => 'Community';

  @override
  String get recognize => 'Recognize';

  @override
  String get plan => 'Plan';

  @override
  String get ai => 'AI';

  @override
  String get back => 'Back';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get clear => 'Clear';

  @override
  String get close => 'Close';

  @override
  String get done => 'Done';

  @override
  String get retry => 'Retry';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Got it';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get change => 'Change';

  @override
  String get details => 'Details';

  @override
  String get about => 'About';

  @override
  String get placeDetailsTitle => 'Place Details';

  @override
  String get placeDetailsAbout => 'About this place';

  @override
  String get placeDetailsCall => 'Call';

  @override
  String get placeDetailsOpenMaps => 'Open in Maps';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get information => 'Information';

  @override
  String get ready => 'Ready';

  @override
  String get stop => 'Stop';

  @override
  String get open => 'Open';

  @override
  String get all => 'All';

  @override
  String allValue(String arg0) {
    return 'All ($arg0)';
  }

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get readMore => 'Read more';

  @override
  String get readLess => 'Read less';

  @override
  String get viewAll => 'View All';

  @override
  String get seeAll => 'See All';

  @override
  String get viewOnMap => 'View on Map';

  @override
  String get openInGoogleMaps => 'Open in Google Maps';

  @override
  String get sharePlace => 'Share place';

  @override
  String get copyAddress => 'Copy address';

  @override
  String get addressCopiedToClipboard => 'Address copied to clipboard!';

  @override
  String get address => 'Address';

  @override
  String get addressUnavailable => 'Address unavailable';

  @override
  String get descriptionUnavailable => 'Description unavailable.';

  @override
  String get detailsUnavailable => 'Details unavailable';

  @override
  String get placeDetailsAreUnavailable => 'Place details are unavailable.';

  @override
  String get nameUnavailable => 'Name unavailable';

  @override
  String get phone => 'Phone';

  @override
  String get phoneUnavailable => 'Phone unavailable';

  @override
  String get website => 'Website';

  @override
  String get websiteUnavailable => 'Website unavailable';

  @override
  String get rating => 'Rating';

  @override
  String get ratingUnavailable => 'Rating unavailable';

  @override
  String get reviews => 'Reviews';

  @override
  String get reviewCountUnavailable => 'Review count unavailable';

  @override
  String get openingHours => 'Opening hours';

  @override
  String get openingHoursUnavailableCheckBeforeVisiting =>
      'Opening hours unavailable. Check before visiting.';

  @override
  String get operatingHoursMayVaryDuringPublicHolidaysOrSpecialEvents =>
      'Operating hours may vary during public holidays or special events.';

  @override
  String get hoursUnverified => 'Hours unverified';

  @override
  String get photoUnavailable => 'Photo unavailable';

  @override
  String get loadPhoto => 'Load photo';

  @override
  String get retryPhoto => 'Retry photo';

  @override
  String photoValue(String arg0) {
    return 'Photo: $arg0';
  }

  @override
  String get source => 'Source';

  @override
  String get indoor => 'Indoor';

  @override
  String get outdoor => 'Outdoor';

  @override
  String get attraction => 'Attraction';

  @override
  String get attractions => 'Attractions';

  @override
  String get food => 'Food';

  @override
  String get shopping => 'Shopping';

  @override
  String get culture => 'Culture';

  @override
  String get nature => 'Nature';

  @override
  String get adventure => 'Adventure';

  @override
  String get family => 'Family';

  @override
  String get museum => 'Museum';

  @override
  String get sight => 'Sight';

  @override
  String get science => 'Science';

  @override
  String get nightlife => 'Nightlife';

  @override
  String get landmarks => 'Landmarks';

  @override
  String get nearby => 'Nearby';

  @override
  String get popular => 'Popular';

  @override
  String get airConditioned => 'Air-conditioned';

  @override
  String get comfortableFootwearAdvised => 'Comfortable footwear advised';

  @override
  String get welcomeBack => 'Welcome Back';

  @override
  String get selamatDatang => 'Welcome!';

  @override
  String get smartTravelPlanning => 'Smart Travel\nPlanning';

  @override
  String get smartTravelPlanner => 'Smart Travel Planner';

  @override
  String get smartTravelPlanning2 => 'Smart Travel Planning';

  @override
  String get yourSmartTravelCompanionInMalaysia =>
      'Your Smart Travel Companion\nin Malaysia';

  @override
  String get autoSmartScheduling => 'Auto Smart Scheduling';

  @override
  String get planTheBestRouteForYou => 'Plan the best route for you';

  @override
  String get realTimeUpdates => 'Real-time Updates';

  @override
  String get weatherTrafficOpeningHours => 'Weather, traffic & opening hours';

  @override
  String get multiLanguageSupport => 'Multi-language Support';

  @override
  String get getStarted => 'Get Started';

  @override
  String get logInSignUp => 'Log In / Sign Up';

  @override
  String get logIn => 'Log In';

  @override
  String get createAccount => 'Create Account';

  @override
  String get registerAccount => 'Register Account';

  @override
  String get logOut => 'Log Out';

  @override
  String get malaysiaTravelPortal => 'Malaysia Travel Portal';

  @override
  String get accessAiItinerariesWeatherAlertsAndSmartRouteOptimization =>
      'Access AI itineraries, weather alerts, and smart route optimization.';

  @override
  String get signInToManageYourMalaysiaTravelPlans =>
      'Sign in to manage your Malaysia travel plans.';

  @override
  String get registerAsANewTouristToPlanYourPersonalizedTripsInMalaysia =>
      'Register as a new tourist to plan your personalized trips in Malaysia.';

  @override
  String get emailAddress => 'Email Address';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get fullName => 'Full Name';

  @override
  String get fullName2 => 'Full name';

  @override
  String get enterYourPassword => 'Enter your password';

  @override
  String get enterStrongPassword => 'Enter strong password';

  @override
  String get reEnterPassword => 'Re-enter password';

  @override
  String get eGAliBinAhmad => 'e.g. Ali Bin Ahmad';

  @override
  String get eGTouristExampleCom => 'e.g. tourist@example.com';

  @override
  String get pleaseEnterYourEmail => 'Please enter your email';

  @override
  String get pleaseEnterAValidEmail => 'Please enter a valid email';

  @override
  String get pleaseEnterYourPassword => 'Please enter your password';

  @override
  String get passwordMustBeAtLeast6Characters =>
      'Password must be at least 6 characters';

  @override
  String get passwordStrengthPolicyC3 => 'Password Strength Policy (C3):';

  @override
  String get atLeast8Characters => 'At least 8 characters';

  @override
  String get oneLowercaseLetterAZ => 'One lowercase letter (a-z)';

  @override
  String get oneUppercaseLetterAZ => 'One uppercase letter (A-Z)';

  @override
  String get oneNumber09 => 'One number (0-9)';

  @override
  String get oneSpecialCharacter => 'One special character (!@#\$%^&*)';

  @override
  String get checkYourEmail => 'Check your email';

  @override
  String
  get ifThisEmailCanBeRegisteredAConfirmationEmailWillBeSentOpenTheLinkInThatEmailThenReturnHere =>
      'If this email can be registered, a confirmation email will be sent. Open the link in that email, then return here and log in. You are not signed in yet.';

  @override
  String get loggedInAsGuestTraveler => 'Logged in as Guest Traveler!';

  @override
  String get successfullyLoggedOut => 'Successfully logged out.';

  @override
  String get myProfile => 'My Profile';

  @override
  String get noActiveProfileFound => 'No active profile found.';

  @override
  String get accountSettings => 'Account Settings';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get editProfile2 => 'Edit profile';

  @override
  String get changeYourFullName => 'Change your full name';

  @override
  String get areYouSureYouWantToLogOutOfYourTravelProfile =>
      'Are you sure you want to log out of your travel profile?';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkModeIsNotSupportedInTheDemoVersion =>
      'Dark mode is not supported in the demo version.';

  @override
  String get privacyTerms => 'Privacy & Terms';

  @override
  String get privacyPolicyTerms => 'Privacy Policy & Terms';

  @override
  String get aboutApp => 'About App';

  @override
  String get aboutSmartTravelPlanner => 'About Smart Travel Planner';

  @override
  String get tripsPlanned => 'Trips Planned';

  @override
  String get placesVisited => 'Places Visited';

  @override
  String get traveler => 'Traveler';

  @override
  String get smartTourist => 'Smart Tourist';

  @override
  String get exploreMalaysia => 'Explore Malaysia';

  @override
  String get discoverAttractionsPlaces => 'Discover attractions & places';

  @override
  String get imageRecognition => 'Image Recognition';

  @override
  String get imageRecognition2 => 'Image recognition';

  @override
  String get discoverMalaysiaThroughYourCamera =>
      'Discover Malaysia through your camera';

  @override
  String get planYourTrip => 'Plan Your Trip';

  @override
  String get tellUsYourPreferences => 'Tell us your preferences';

  @override
  String get tripAssistant => 'Trip Assistant';

  @override
  String get aiHelpTranslationAndWeatherAlerts =>
      'AI help, translation and weather alerts';

  @override
  String helloValue(String arg0) {
    return 'Hello, $arg0!';
  }

  @override
  String welcomeBackValue(String arg0) {
    return 'Welcome back, $arg0!';
  }

  @override
  String get whereWouldYouLikeToExploreToday =>
      'Where would you like to explore today?';

  @override
  String get whereToNext => 'Where to next?';

  @override
  String get popularAttractions => 'Popular Attractions';

  @override
  String get topMustVisitDestinationsInMalaysia =>
      'Top must-visit destinations in Malaysia';

  @override
  String get browseAttractions => 'Browse Attractions';

  @override
  String get myTrips => 'My Trips';

  @override
  String get viewSavedItinerariesAndYourCurrentPlan =>
      'View saved itineraries and your current plan';

  @override
  String get viewItinerary => 'View Itinerary';

  @override
  String get viewNearby => 'View Nearby';

  @override
  String get aiItinerary => 'AI itinerary';

  @override
  String get routeOptimizer => 'Route optimizer';

  @override
  String get weatherUpdates => 'Weather updates';

  @override
  String get budgetFilter => 'Budget filter';

  @override
  String get multiLanguage => 'Multi-language';

  @override
  String get offlineMode => 'Offline mode';

  @override
  String get itineraryLabelsReadyInEnglishMalayAndChinese =>
      'Itinerary labels ready in English, Malay and Chinese.';

  @override
  String get aTripThatFitsYou => 'A trip that fits you';

  @override
  String get whereAndWhenWouldYouLikeToGo =>
      'Where and when would you like to go?';

  @override
  String get chooseYourDatesDailyPaceAndFavouriteThingsToDo =>
      'Choose your dates, daily pace, and favourite things to do.';

  @override
  String get destination => 'Destination';

  @override
  String get travelDates => 'Travel dates';

  @override
  String get selectTravelDates => 'Select travel dates';

  @override
  String get selectTravelDates2 => 'Select Travel Dates';

  @override
  String get selectDestination => 'Select Destination';

  @override
  String get selectState => 'Select State';

  @override
  String get yourDailyPace => 'Your daily pace';

  @override
  String get dailyStartTime => 'Daily Start Time';

  @override
  String get dailyEndTime => 'Daily End Time';

  @override
  String get selectTime => 'Select Time';

  @override
  String get chooseASuggestedSchedule => 'Choose a suggested schedule';

  @override
  String get setAsideTimeForAttractionsMealsAndGettingAround =>
      'Set aside time for attractions, meals, and getting around.';

  @override
  String get relaxed => 'Relaxed';

  @override
  String get standard => 'Standard';

  @override
  String get full => 'Full';

  @override
  String get plannedDuration => 'Planned duration';

  @override
  String get makeItYourKindOfTrip => 'Make it your kind of trip';

  @override
  String get interests => 'Interests';

  @override
  String get pickOneOrMoreInterestsWeLlUseTheseToFindPlacesForYou =>
      'Pick one or more interests. We’ll use these to find places for you.';

  @override
  String get chooseYourDailyBudget => 'Choose your daily budget';

  @override
  String get dailyBudget => 'Daily budget';

  @override
  String get budget => 'Budget';

  @override
  String get low => 'Low';

  @override
  String get medium => 'Medium';

  @override
  String get high => 'High';

  @override
  String get underRm150 => 'Under RM150';

  @override
  String get overRm300 => 'Over RM300';

  @override
  String get perPersonIncludingMealsAttractionTicketsAndLocalTransport =>
      'Per person, including meals, attraction tickets, and local transport.';

  @override
  String get gettingAround => 'Getting around';

  @override
  String get chooseHowYouWillTravelBetweenPlaces =>
      'Choose how you will travel between places.';

  @override
  String get driving => 'Driving';

  @override
  String get walking => 'Walking';

  @override
  String get transit => 'Transit';

  @override
  String get publicTransport => 'Public Transport';

  @override
  String get exploreFurtherByCarOrEHailing =>
      'Explore further by car or e-hailing.';

  @override
  String get enjoyNearbyPlacesAtAWalkingPace =>
      'Enjoy nearby places at a walking pace.';

  @override
  String get generateMyItinerary => 'Generate My Itinerary';

  @override
  String get generating => 'Generating…';

  @override
  String get buildingItineraryFromSavedPlaces =>
      'Building itinerary from saved places…';

  @override
  String get checkYourTripPreferences => 'Check your trip preferences';

  @override
  String get chooseADestination => 'Choose a destination.';

  @override
  String get chooseYourTravelDates => 'Choose your travel dates.';

  @override
  String get chooseATime => 'Choose a time.';

  @override
  String get chooseAtLeastOneInterest => 'Choose at least one interest.';

  @override
  String get chooseADailyBudget => 'Choose a daily budget.';

  @override
  String get chooseATravelMode => 'Choose a travel mode.';

  @override
  String
  get transitPlanningIsNotAvailableYetChooseDrivingOrWalkingToGenerateYourTrip =>
      'Transit planning is not available yet. Choose driving or walking to generate your trip.';

  @override
  String get itineraryGeneratedOpeningPreview =>
      'Itinerary generated — opening preview.';

  @override
  String get myItinerary => 'My Itinerary';

  @override
  String yourValueItineraryIsReady(String arg0) {
    return 'Your $arg0 Itinerary is Ready!';
  }

  @override
  String get saveItinerary => 'Save Itinerary';

  @override
  String get tripDetails => 'Trip Details';

  @override
  String get tripDetails2 => 'Trip details';

  @override
  String get travelTime => 'Travel Time';

  @override
  String get estCost => 'Est. Cost';

  @override
  String get estDistance => 'Est. Distance';

  @override
  String get estVisit => 'Est. Visit';

  @override
  String dayValue(String arg0) {
    return 'Day $arg0';
  }

  @override
  String dayValueTheme(String arg0) {
    return 'Day $arg0 Theme';
  }

  @override
  String get dayRoute => 'Day Route';

  @override
  String get day1Plan => 'Day 1 Plan';

  @override
  String editDayValue(String arg0) {
    return 'Edit Day $arg0';
  }

  @override
  String editDayValueSchedule(String arg0) {
    return 'Edit Day $arg0 Schedule';
  }

  @override
  String get regenerate => 'Regenerate';

  @override
  String get regenerateItinerary => 'Regenerate itinerary';

  @override
  String get regenerateItinerary2 => 'Regenerate itinerary?';

  @override
  String
  get yourCurrentUnsavedChangesWillBeReplacedSavedTripsWillRemainAvailable =>
      'Your current unsaved changes will be replaced. Saved trips will remain available.';

  @override
  String get completeTripPreferencesInPlanBeforeRegenerating =>
      'Complete trip preferences in Plan before regenerating.';

  @override
  String get deleteItinerary => 'Delete Itinerary?';

  @override
  String areYouSureYouWantToDeleteValue(String arg0) {
    return 'Are you sure you want to delete \"$arg0\"?';
  }

  @override
  String get deleteOrClearItinerary => 'Delete or clear itinerary';

  @override
  String get unableToDeleteThisItinerary => 'Unable to delete this itinerary.';

  @override
  String get unableToSaveItineraryChangesOnThisDevice =>
      'Unable to save itinerary changes on this device.';

  @override
  String get noItinerariesYet => 'No Itineraries Yet';

  @override
  String get noActiveTripPlanned => 'No Active Trip Planned';

  @override
  String
  get youHaveNoActiveOrSavedTripsSetYourTravelPreferencesToGenerateASmartDayByDaySchedule =>
      'You have no active or saved trips. Set your travel preferences to generate a smart day-by-day schedule.';

  @override
  String get tapToPlanYourSmartSchedule => 'Tap to plan your smart schedule';

  @override
  String get tapToViewScheduleDetails => 'Tap to view schedule & details';

  @override
  String get activeGeneratedPlan => 'Active Generated Plan';

  @override
  String get activePlannedTrip => 'Active Planned Trip';

  @override
  String get activeItinerary => 'Active itinerary';

  @override
  String get activeTripPlanCleared => 'Active trip plan cleared';

  @override
  String get clearActivePlan => 'Clear Active Plan?';

  @override
  String
  get areYouSureYouWantToClearYourCurrentGeneratedTripAndResetToDefault =>
      'Are you sure you want to clear your current generated trip and reset to default?';

  @override
  String get addStop => 'Add Stop';

  @override
  String get addStopToDaySchedule => 'Add Stop to Day Schedule';

  @override
  String get addToPlan => 'Add to Plan';

  @override
  String get addToMyItinerary => 'Add to My Itinerary';

  @override
  String get addToTravelPlan => 'Add to Travel Plan';

  @override
  String get addToWishlist => 'Add to Wishlist';

  @override
  String get selectAnAttractionToAppendToYourDayRoute =>
      'Select an attraction to append to your day route';

  @override
  String get removeStop => 'Remove stop';

  @override
  String get swapAttraction => 'Swap Attraction';

  @override
  String get swapAttraction2 => 'Swap attraction';

  @override
  String get dragItemsByTheHandleToReorderTapSwapToReplaceWithIndoorPlaces =>
      'Drag items by the handle to reorder. Tap Swap to replace with indoor places.';

  @override
  String get anItineraryDayMustHaveAtLeast1Stop =>
      'An itinerary day must have at least 1 stop.';

  @override
  String get duplicateStopToday => 'Duplicate stop today';

  @override
  String get inOtherDay => 'In other day';

  @override
  String get duplicateAttractionsDetectedTodayPleaseRemoveOrSwapThemToSave =>
      'Duplicate attractions detected today. Please remove or swap them to save.';

  @override
  String
  get cannotSaveThisOrderExceedsDailyHoursOpeningHoursBudgetOrWeatherConstraints =>
      'Cannot save: this order exceeds daily hours, opening hours, budget, or weather constraints.';

  @override
  String
  cannotSaveValueAppearsMultipleTimesTodayPleaseRemoveOrSwapTheDuplicateStop(
    String arg0,
  ) {
    return 'Cannot save: \"$arg0\" appears multiple times today. Please remove or swap the duplicate stop.';
  }

  @override
  String cannotSaveValueIsAlreadyScheduledOnAnotherDayOfThisItinerary(
    String arg0,
  ) {
    return 'Cannot save: \"$arg0\" is already scheduled on another day of this itinerary.';
  }

  @override
  String get connectToRefreshGooglePlaceLocationsBeforeSavingScheduleChanges =>
      'Connect to refresh Google place locations before saving schedule changes.';

  @override
  String get stopReorderedScheduleTimesAutomaticallyAdjusted =>
      'Stop reordered. Schedule times automatically adjusted.';

  @override
  String removedValueTimesUpdated(String arg0) {
    return 'Removed \"$arg0\". Times updated.';
  }

  @override
  String addedValueToDayValue(String arg0, String arg1) {
    return 'Added $arg0 to Day $arg1';
  }

  @override
  String swappedValueWithValue(String arg0, String arg1) {
    return 'Swapped \"$arg0\" with \"$arg1\"';
  }

  @override
  String dayValuePlanUpdatedValueStops(String arg0, String arg1) {
    return 'Day $arg0 plan updated ($arg1 stops)';
  }

  @override
  String replacingValueValue(String arg0, String arg1) {
    return 'Replacing \"$arg0\" ($arg1)';
  }

  @override
  String get rainForecastedTodaySwappingToAnIndoorAttractionIsRecommended =>
      'Rain forecasted today. Swapping to an Indoor attraction is recommended.';

  @override
  String get goodWeatherTodayYouCanKeepItIndoorOrSwapToAnOutdoorSight =>
      'Good weather today! You can keep it indoor or swap to an outdoor sight.';

  @override
  String get scheduledTime => 'Scheduled time';

  @override
  String get scheduledVisit => 'Scheduled visit';

  @override
  String get suggestedTime => 'Suggested time';

  @override
  String get indoorActivity => 'Indoor activity';

  @override
  String get outdoorSight => 'Outdoor sight';

  @override
  String get indoorAttractionWeatherSafe => 'Indoor attraction • Weather safe';

  @override
  String get outdoorSightseeing => 'Outdoor sightseeing';

  @override
  String get rainProofBackup => 'Rain-proof backup';

  @override
  String valueDays(String arg0) {
    return '$arg0 Days';
  }

  @override
  String valueDaysItinerary(String arg0) {
    return '$arg0 days itinerary';
  }

  @override
  String valueHoursOfSightseeingPerDay(String arg0) {
    return '$arg0 hours of sightseeing per day';
  }

  @override
  String valueHoursValueMinutesOfSightseeingPerDay(String arg0, String arg1) {
    return '$arg0 hours $arg1 minutes of sightseeing per day';
  }

  @override
  String valueMin(String arg0) {
    return '$arg0 min';
  }

  @override
  String valueH(String arg0) {
    return '$arg0 h';
  }

  @override
  String valueHValueMin(String arg0, String arg1) {
    return '$arg0 h $arg1 min';
  }

  @override
  String valueStopsRmValueEstimated(String arg0, String arg1) {
    return '$arg0 stops • RM $arg1 estimated';
  }

  @override
  String aboveRmvalueTotal(String arg0) {
    return 'Above ~RM$arg0 total';
  }

  @override
  String upToRmvalueTotal(String arg0) {
    return 'Up to ~RM$arg0 total';
  }

  @override
  String rmvalueRmvalueTotal(String arg0, String arg1) {
    return '~RM$arg0 – RM$arg1 total';
  }

  @override
  String get routeMap => 'Route Map';

  @override
  String get mapView => 'Map View';

  @override
  String get reCenter => 'Re-center';

  @override
  String get optimizeRoute => 'Optimize Route';

  @override
  String get optimizedOrder => 'Optimized order';

  @override
  String get optimizingRoute => 'Optimizing route…';

  @override
  String get calculatingRouteEstimate => 'Calculating route estimate...';

  @override
  String get tapMapPinsToViewPlaceDetails =>
      'Tap map pins to view place details';

  @override
  String get select25LocationsToDrawARoute =>
      'Select 2-5 locations to draw a route';

  @override
  String get mapCenteredOnYourCurrentLocation =>
      'Map centered on your current location.';

  @override
  String get unableToOpenGoogleMaps => 'Unable to open Google Maps.';

  @override
  String get unableToOpenThisLink => 'Unable to open this link.';

  @override
  String
  get googleMapsIsNotConfiguredForThisPlatformYetYourSavedPlacesRemainAvailableInTheList =>
      'Google Maps is not configured for this platform yet. Your saved places remain available in the list.';

  @override
  String valueKmValueStops(String arg0, String arg1) {
    return '$arg0 km • $arg1 stops';
  }

  @override
  String valueKmValueStops2(String arg0, String arg1) {
    return '~$arg0 km • $arg1 stops';
  }

  @override
  String valueKmAway(String arg0) {
    return '$arg0 km away';
  }

  @override
  String valueMAway(String arg0) {
    return '$arg0 m away';
  }

  @override
  String valueKmValueMinWalk(String arg0, String arg1) {
    return '$arg0 km • ~$arg1 min walk';
  }

  @override
  String routeEstValueKmValueMinDriving(String arg0, String arg1) {
    return 'Route est: $arg0 km • ~$arg1 min driving';
  }

  @override
  String get searchCityDestination => 'Search City / Destination';

  @override
  String get searchAttractionsFoodCulture =>
      'Search attractions, food, culture...';

  @override
  String get searchResults => 'Search Results';

  @override
  String get searchInThisArea => 'Search in this area';

  @override
  String get chooseState => 'Choose State';

  @override
  String get chooseAreaCity => 'Choose Area / City';

  @override
  String get exploreNewLocation => 'Explore New Location';

  @override
  String get currentDestination => 'CURRENT DESTINATION';

  @override
  String get resetSearchFilters => 'Reset Search & Filters';

  @override
  String get noPlacesFound => 'No Places Found';

  @override
  String get noSavedPlacesYet => 'No Saved Places Yet';

  @override
  String noAttractionsMatchValueTryCheckingForTyposOrSearchingABroaderTerm(
    String arg0,
  ) {
    return 'No attractions match \"$arg0\". Try checking for typos or searching a broader term.';
  }

  @override
  String get noAttractionsMatchThisFilterInThisCity =>
      'No attractions match this filter in this city.';

  @override
  String
  noSpotsFoundInThisCategoryNearValueTryChoosingAnotherCategoryOrSelectingANewLocation(
    String arg0,
  ) {
    return 'No spots found in this category near $arg0. Try choosing another category or selecting a new location.';
  }

  @override
  String get unableToLoadAttractionsPleaseTryAgain =>
      'Unable to load attractions. Please try again.';

  @override
  String get unableToLoadDetailsRetry => 'Unable to load details. Retry.';

  @override
  String get saved => 'Saved';

  @override
  String get savedAttractions => 'Saved Attractions';

  @override
  String get yourSavedPlaces => 'Saved Places';

  @override
  String get saveAttraction => 'Save attraction';

  @override
  String get removeFromSaved => 'Remove from saved';

  @override
  String get savedListCanHoldUpTo10Attractions =>
      'Saved list can hold up to 10 attractions.';

  @override
  String savedValueToYourList(String arg0) {
    return 'Saved \"$arg0\" to your list.';
  }

  @override
  String removedValueFromSaved(String arg0) {
    return 'Removed \"$arg0\" from Saved.';
  }

  @override
  String get removedFromSavedPlaces => 'Removed from saved places';

  @override
  String get savedToFavoritePlaces => 'Saved to favorite places';

  @override
  String
  browseAttractionsInValueAndTapSaveToBuildYourPersonalizedTravelWishlist(
    String arg0,
  ) {
    return 'Browse attractions in $arg0 and tap \"Save\" to build your personalized travel wishlist.';
  }

  @override
  String
  get savedPlacesCanBeViewedOnTheMapTabToSeeOptimalDrivingPathsOrVisitThePlanTabToAutomaticallyS =>
      'Saved places can be viewed on the Map tab to see optimal driving paths, or visit the Plan tab to automatically schedule them into your multi-day trip.';

  @override
  String topIconicSpotsInValue(String arg0) {
    return 'Top iconic spots in $arg0';
  }

  @override
  String get topMalaysianAttraction => 'Top Malaysian Attraction';

  @override
  String get malaysianIconicAttraction => 'Malaysian Iconic Attraction';

  @override
  String get mustVisitHighlights => 'Must-Visit Highlights';

  @override
  String get travelerTipsGoodToKnow => 'Traveler Tips & Good to Know';

  @override
  String get helpfulTips => 'Helpful Tips';

  @override
  String get activityStatus => 'Activity Status';

  @override
  String get entry => 'Entry';

  @override
  String get curatedSpotsWithin5Km => 'Curated spots within 5 km';

  @override
  String get text5KmRadius => '5 km radius';

  @override
  String get exploreSpot => 'Explore spot';

  @override
  String get viewPlaceDetails => 'View place details';

  @override
  String get liveGoogleInformation => 'Live Google information';

  @override
  String get livePlaceDetailsUnavailable => 'Live place details unavailable.';

  @override
  String get showingAvailablePlaceInformation =>
      'Showing available place information.';

  @override
  String get googlePlacesUnavailable => 'Google Places unavailable';

  @override
  String get attractionDetailsMapLinkCopiedToClipboard =>
      'Attraction details & map link copied to clipboard!';

  @override
  String valueReviews(String arg0) {
    return '($arg0 reviews)';
  }

  @override
  String valueReviews2(String arg0) {
    return '$arg0 reviews';
  }

  @override
  String ratingValue5(String arg0) {
    return 'Rating: $arg0 / 5';
  }

  @override
  String valuePlaces(String arg0) {
    return '$arg0 places';
  }

  @override
  String get text0Places => '0 places';

  @override
  String valueSpots(String arg0) {
    return '$arg0 spots';
  }

  @override
  String valueItems(String arg0) {
    return '$arg0 items';
  }

  @override
  String valueItems2(String arg0) {
    return '$arg0 Items';
  }

  @override
  String matchingValue(String arg0) {
    return 'Matching \"$arg0\"';
  }

  @override
  String get askPlacesFoodWeatherOrPlans =>
      'Ask places, food, weather, or plans...';

  @override
  String get sendPrompt => 'Send Prompt';

  @override
  String get geminiIsThinking => 'Gemini is thinking...';

  @override
  String get gemini15FlashMalaysianTravelAi =>
      'Gemini 1.5 Flash • Malaysian Travel AI';

  @override
  String get assistantResponseLanguage => 'Assistant response language';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String assistantLanguageSetToValue(String arg0) {
    return 'Assistant language set to $arg0.';
  }

  @override
  String get clearChatHistory => 'Clear Chat History?';

  @override
  String get thisWillResetYourConversationWithTheTravelAssistant =>
      'This will reset your conversation with the travel assistant.';

  @override
  String get chatHistoryCleared => 'Chat history cleared.';

  @override
  String get resetConversation => 'Reset Conversation';

  @override
  String get voiceSearch => 'Voice Search';

  @override
  String get voiceTravelAssistant => 'Voice Travel Assistant';

  @override
  String get trySpokenQuery => 'Try Spoken Query';

  @override
  String get isItGoingToRainInKlToday => '🌧️ Is it going to rain in KL today?';

  @override
  String get bestHalalFoodNearBukitBintang =>
      '🍜 Best Halal food near Bukit Bintang';

  @override
  String get culturalEtiquetteForBatuCaves =>
      '🏛️ Cultural etiquette for Batu Caves';

  @override
  String get howToGetFromKlSentralToKlcc =>
      '🚇 How to get from KL Sentral to KLCC';

  @override
  String get usefulMalayTravelPhrases => '🗣️ Useful Malay travel phrases';

  @override
  String get topIndoorShoppingAndMuseums =>
      '🛍️ Top indoor shopping and museums';

  @override
  String valueRain(String arg0) {
    return '$arg0% Rain';
  }

  @override
  String get scanner => 'Scanner';

  @override
  String get history => 'History';

  @override
  String historyValue(String arg0) {
    return 'History ($arg0)';
  }

  @override
  String get demoResults => 'Demo Results';

  @override
  String get discoverALandmarkOrALocalDish =>
      'Discover a landmark or a local dish';

  @override
  String get chooseAPhotoReviewItThenIdentifyWhatYouSee =>
      'Choose a photo, review it, then identify what you see.';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get uploadFromGallery => 'Upload from Gallery';

  @override
  String get launchYourCameraToCaptureALandmarkOrFood =>
      'Launch your camera to capture a landmark or food';

  @override
  String get selectAPhotoFromYourPhotoLibrary =>
      'Select a photo from your photo library';

  @override
  String get yourPhotoIsReady => 'Your photo is ready';

  @override
  String get photoPreview => 'PHOTO PREVIEW';

  @override
  String get samplePreview => 'SAMPLE PREVIEW';

  @override
  String get photoPreviewUnavailable => 'Photo preview unavailable';

  @override
  String get recognizePhoto => 'Recognize photo';

  @override
  String get recognizingPhoto => 'Recognizing photo…';

  @override
  String get retakePhoto => 'Retake Photo';

  @override
  String get chooseAnother => 'Choose Another';

  @override
  String get readyToDiscoverWhatYouFound => 'Ready to discover what you found?';

  @override
  String
  get forTheBestResultUseOneClearLandmarkOrDishKeepItCentredAndAvoidBlurryOrVeryDarkPhotos =>
      'For the best result, use one clear landmark or dish, keep it centred, and avoid blurry or very dark photos.';

  @override
  String get forBetterAccuracyKeepTheLandmarkOrFoodDishWellLitAndCentered =>
      'For better accuracy, keep the landmark or food dish well-lit and centered.';

  @override
  String
  get sampleScansWorkOfflineLiveRecognitionAndTranslationRequireAnOnlineAccount =>
      'Sample scans work offline. Live recognition and translation require an online account.';

  @override
  String
  get onlyResultTextIsSavedInYourLocalHistoryThePhotoIsNotStoredByTheApp =>
      'Only result text is saved in your local history; the photo is not stored by the app.';

  @override
  String get recognizeSendsThisPhotoToGoogleVisionThroughOurSecureService =>
      'Recognize sends this photo to Google Vision through our secure service. ';

  @override
  String get scanCameraAccessError =>
      'Camera or photo library unavailable. Check access in Settings.';

  @override
  String get restartTheAppToEnableTheCameraAndPhotoLibrary =>
      'Restart the app to enable the camera and photo library.';

  @override
  String get scanOpenPhotoError =>
      'This photo could not be opened. Try another photo.';

  @override
  String get chooseAPhotoSmallerThan4Mb => 'Choose a photo smaller than 4 MB.';

  @override
  String get scanRecognitionUnavailable =>
      'Image recognition is temporarily unavailable. Try again later.';

  @override
  String get recentScans => 'Recent scans';

  @override
  String get noScansYet => 'No scans yet';

  @override
  String
  get yourCompletedRecognitionResultsWillAppearHereDemoResultsStaySeparateHistoryIsCurrentlyStor =>
      'Your completed recognition results will appear here. Demo results stay separate. History is currently stored on this device.';

  @override
  String get clearHistory => 'Clear history';

  @override
  String get clearScanHistory => 'Clear scan history?';

  @override
  String get removeAllScanResultsSavedOnThisDeviceThisCannotBeUndone =>
      'Remove all scan results saved on this device? This cannot be undone.';

  @override
  String get goToScanner => 'Go to Scanner';

  @override
  String get tryPreparedRecognitionResults =>
      'Try prepared recognition results';

  @override
  String
  get browsePreparedLandmarkAndFoodResultsToUnderstandWhatTheFinishedRecognitionScreenWillShow =>
      'Browse prepared landmark and food results to understand what the finished recognition screen will show.';

  @override
  String
  get thisIsAPreparedDemoResultItHasNotAnalysedYourUploadedPhotoAndIsNotAddedToScanHistory =>
      'This is a prepared demo result. It has not analysed your uploaded photo and is not added to scan history.';

  @override
  String get noPreparedTestResultIsAvailableYet =>
      'No prepared test result is available yet.';

  @override
  String get runTestRecognition => 'Run test recognition';

  @override
  String get testRecognitionUsesPreparedCatalogResultsToPreviewTheFlow =>
      'Test recognition uses prepared catalog results to preview the flow.';

  @override
  String get viewDemoResult => 'View demo result';

  @override
  String get viewDemoResults => 'View demo results';

  @override
  String get exploreThisResult => 'Explore this result';

  @override
  String get detectedLabels => 'Detected labels';

  @override
  String get referenceScanSource => 'Photo scan · Reference photos';

  @override
  String get scanTryAnotherPhoto => 'Try another photo';

  @override
  String get scanAnotherPhotoHelp =>
      'We couldn’t identify a specific landmark from this photo. Retake it or choose a clearer image from your gallery.';

  @override
  String get scanIdentifyLandmark => 'Scan a place or dish';

  @override
  String get scanPhotoIntro =>
      'Take a photo of a Malaysian landmark, restaurant sign, or local dish—or choose one from your gallery.';

  @override
  String scanListedPlaceDescription(
    String name,
    String category,
    String address,
  ) {
    return '$name is listed as $category at $address. Check the place listing for more details.';
  }

  @override
  String scanPlaceDescriptionPending(String name) {
    return 'More details for $name are not verified yet. Check the place listing before visiting.';
  }

  @override
  String get scanPhotoTips => 'Tips for a clearer photo';

  @override
  String get scanTipLight => 'Use good light';

  @override
  String get scanTipLightDetail =>
      'Hold the camera steady and tap the landmark to focus. Avoid blur, glare and deep shadows.';

  @override
  String get scanTipFrame => 'Show the whole landmark';

  @override
  String get scanTipFrameDetail =>
      'Step back to include its outline and distinctive features. Keep cars and crowds out of the way where possible.';

  @override
  String get scanTipSign => 'Include a readable sign';

  @override
  String get scanTipSignDetail =>
      'If the building is hard to recognise, photograph the entrance or name plaque so the words are legible.';

  @override
  String get scanNeedsClue => 'No clear match yet';

  @override
  String get scanRetakePhoto => 'Retake photo';

  @override
  String get scanUploadAnotherPhoto => 'Upload another photo';

  @override
  String get scanPhotoClues => 'Clues from your photo';

  @override
  String get scanAboutLandmark => 'About this landmark';

  @override
  String get scanNearbyPlaces => 'Nearby attractions & food';

  @override
  String scanNearbyDistance(String place) {
    return 'Guide distances from $place are straight-line estimates.';
  }

  @override
  String scanNearbyArea(String place) {
    return 'Places around $place';
  }

  @override
  String get scanNearbyNoLocation =>
      'This scan has no confirmed location. Use Maps to explore around you.';

  @override
  String get scanGuideDishVenues =>
      'Places in the travel guide that mention this dish';

  @override
  String get scanDishVenuesHelp =>
      'Restaurants matched to this dish search. Check the menu before visiting.';

  @override
  String scanDishAreaFallback(String area) {
    return 'Showing restaurants around $area. Enable location for results near you.';
  }

  @override
  String get scanFoodAndCafes => 'Food & Cafés';

  @override
  String get scanFindAttractions => 'Find attractions';

  @override
  String get scanFindingNearby => 'Looking up nearby places…';

  @override
  String get scanNoNearbyListings =>
      'No listings available here. You can also search in Maps.';

  @override
  String get scanTakeAnotherPhoto => 'Take another photo';

  @override
  String get scanAreaOnly => 'Area identified';

  @override
  String get scanPlacesInArea => 'Places in the area';

  @override
  String get scanChooseAreaPlace =>
      'These places are in the detected area. Select one if you recognise it, or add another photo.';

  @override
  String scanSuggestedArea(String area) {
    return 'Area clue: $area';
  }

  @override
  String get scanOpenMaps => 'Open in Google Maps';

  @override
  String get scanWebMatchFound => 'Supported by matching web images';

  @override
  String get scanSignClue => 'Text on the photo offers a clue';

  @override
  String get scanWebSource => 'Photo scan · Web matches';

  @override
  String get scanSignSource => 'Photo scan · Text clue';

  @override
  String get scanSelectedSource => 'Photo scan · Your selection';

  @override
  String get scanPlaceListingSource => 'Photo scan · Place listings';

  @override
  String get scanCheckingPlaceDetails => 'Checking place details…';

  @override
  String get scanCheckPlaceDetails => 'Check place details';

  @override
  String get scanVisualClueSource => 'Photo scan · Visual clues';

  @override
  String get scanHoursVaryByVenue => 'Hours vary by venue.';

  @override
  String get scanHoursSource => 'Check published hours';

  @override
  String get referenceMatchFound => 'Strong reference match';

  @override
  String get referenceMatchSelected => 'Selected by you';

  @override
  String get referenceMatchUncertain => 'Match needs confirmation';

  @override
  String get referencePossibleMatches => 'Possible matches';

  @override
  String get referenceChooseSubject =>
      'Choose the subject if you recognise it. If none fit, search for the place.';

  @override
  String visionConfidenceValue(String arg0) {
    return 'Vision confidence $arg0%';
  }

  @override
  String
  get identificationUsesVisionDetectionsGuideDescriptionsComeFromTheAppSCuratedCatalog =>
      'Identification uses Vision detections. Guide descriptions come from the app’s curated catalog.';

  @override
  String get resultLanguage => 'Result language';

  @override
  String get translating => 'Translating…';

  @override
  String get machineTranslatedTextTheOriginalEnglishResultStaysInYourHistory =>
      'Machine-translated text. The original English result stays in your history.';

  @override
  String get translationIsUnavailableYourOriginalResultIsStillAvailable =>
      'Translation is unavailable. Your original result is still available.';

  @override
  String get findRestaurants => 'Find restaurants';

  @override
  String get chooseARestaurantBeforeAddingThisDishToYourTravelPlan =>
      'Choose a restaurant before adding this dish to your travel plan.';

  @override
  String
  get theseActionsWillBeAvailableWhenLiveRecognitionAndTourismDetailsAreConnected =>
      'These actions will be available when live recognition and tourism details are connected.';

  @override
  String get availableAfterSetup => 'Available after setup';

  @override
  String
  get afterLiveRecognitionIsConnectedSuccessfulScansWillBeSavedHereAutomatically =>
      'After live recognition is connected, successful scans will be saved here automatically.';

  @override
  String get adults => 'Adults';

  @override
  String get children => 'Children';

  @override
  String get seniors => 'Seniors';

  @override
  String get travelers => 'Travelers';

  @override
  String get addTravelers => 'Add travelers';

  @override
  String get addMore => 'Add More';

  @override
  String get selectPlannedItinerary => 'Select Planned Itinerary';

  @override
  String get switchBetweenYourActiveTripsAndCustomGeneratedPlans =>
      'Switch between your active trips and custom generated plans';

  @override
  String get smartScheduleDailyStops => 'Smart schedule & daily stops';

  @override
  String get autoSmartSchedulingForTouristsInMalaysia =>
      'Auto smart scheduling for tourists in Malaysia';

  @override
  String get smartItineraryScheduling => 'Smart Itinerary Scheduling';

  @override
  String valueAdultvalue(String arg0, String arg1) {
    return '$arg0 Adult$arg1';
  }

  @override
  String valueChildvalue(String arg0, String arg1) {
    return '$arg0 Child$arg1';
  }

  @override
  String valueSeniorvalue(String arg0, String arg1) {
    return '$arg0 Senior$arg1';
  }

  @override
  String valueAddedToYourPlanDraft(String arg0) {
    return '$arg0 added to your plan draft!';
  }

  @override
  String valueAddedToYourDay2ScheduleDraft(String arg0) {
    return '$arg0 added to your Day 2 schedule draft!';
  }

  @override
  String showingDayValuePlanForValue(String arg0, String arg1) {
    return 'Showing Day $arg0 Plan for $arg1';
  }

  @override
  String switchedToValueValueDays(String arg0, String arg1) {
    return 'Switched to $arg0 ($arg1 Days)';
  }

  @override
  String swapToIndoorValue(String arg0) {
    return 'Swap to indoor: $arg0';
  }

  @override
  String rainSafeScheduleAppliedValueSwappedInForAfternoon(String arg0) {
    return 'Rain-safe schedule applied: $arg0 swapped in for afternoon.';
  }

  @override
  String get builtA3DayKlPlanWithFoodAndShoppingStops =>
      'Built a 3-day KL plan with food and shopping stops.';

  @override
  String get reorderedStopsToSaveAbout45MinutesOfTravelTime =>
      'Reordered stops to save about 45 minutes of travel time.';

  @override
  String get rainAfter3PmIndoorBackupStopsAddedAutomatically =>
      'Rain after 3 PM — indoor backup stops added automatically.';

  @override
  String get dailySpendKeptWithinYourRm150300MediumBudget =>
      'Daily spend kept within your RM150–300 medium budget.';

  @override
  String get mapsAndItineraryCachedForUseWithoutMobileData =>
      'Maps and itinerary cached for use without mobile data.';

  @override
  String get routeOptimizedTravelTimeReducedBy45Minutes =>
      'Route optimized — travel time reduced by 45 minutes.';

  @override
  String get notifications => 'Notifications';

  @override
  String
  get thisAppIsAPrototypeDesignedForAFinalYearProjectToShowcaseAutomatedRouteSchedulingAndMapVis =>
      'This app is a prototype designed for a Final Year Project to showcase automated route scheduling and map visualization in Malaysia.';

  @override
  String get readOurTermsOfService => 'Read our terms of service';

  @override
  String
  get byUsingThisAppYouAgreeToOurTermsOfServiceNoRealPersonalDataIsCollectedOrSentToAnyServer =>
      'By using this app, you agree to our terms of service. No real personal data is collected or sent to any server.';

  @override
  String get enterYourCredentialsToManageYourMalaysiaTrips =>
      'Enter your credentials to manage your Malaysia trips.';

  @override
  String get invalidEmailOrPasswordMin6Chars =>
      'Invalid email or password (min 6 chars)';

  @override
  String
  get listeningForVoiceCommandsInEnglishMalayOrChineseTapBelowToSendASampleSpokenQuery =>
      'Listening for voice commands in English, Malay, or Chinese...\n\nTap below to send a sample spoken query.';

  @override
  String get recommend2IndoorSpotsIfItRainsNearKlccThisAfternoon =>
      'Recommend 2 indoor spots if it rains near KLCC this afternoon.';

  @override
  String get accountCreatedSuccessfullyRedirectingToHomepage =>
      'Account created successfully! Redirecting to homepage...';

  @override
  String get pleaseCompleteAllMandatoryRegistrationFields =>
      'Please complete all mandatory registration fields.';

  @override
  String get pleaseEnterAValidEmailAddressEGUserExampleCom =>
      'Please enter a valid email address (e.g., user@example.com).';

  @override
  String
  get passwordMustContainAtLeast8CharactersIncluding1Uppercase1Lowercase1NumberAnd1SpecialCharac =>
      'Password must contain at least 8 characters, including 1 uppercase, 1 lowercase, 1 number, and 1 special character.';

  @override
  String get passwordAndConfirmPasswordDoNotMatchPleaseReEnter =>
      'Password and Confirm Password do not match. Please re-enter.';

  @override
  String
  get thisEmailAddressHasAlreadyBeenRegisteredPleaseLogInOrUseAnotherEmailAddress =>
      'This email address has already been registered. Please log in or use another email address.';

  @override
  String
  get registrationTimedOutCheckYourEmailForAConfirmationMessageBeforeTryingAgainAsYourAccountMay =>
      'Registration timed out. Check your email for a confirmation message before trying again, as your account may have been created.';

  @override
  String get loginSuccessfulRedirectingToHomepage =>
      'Login successful. Redirecting to homepage...';

  @override
  String get pleaseEnterYourEmailAddressAndPassword =>
      'Please enter your email address and password.';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Please enter a valid email address.';

  @override
  String get theEmailAddressOrPasswordIsIncorrectPleaseTryAgain =>
      'The email address or password is incorrect. Please try again.';

  @override
  String get authenticationServiceIsCurrentlyUnavailablePleaseTryAgainLater =>
      'Authentication service is currently unavailable. Please try again later.';

  @override
  String get theLoginRequestTimedOutPleaseCheckYourNetworkAndTryAgain =>
      'The login request timed out. Please check your network and try again.';

  @override
  String get profileUpdatedSuccessfully => 'Profile updated successfully!';

  @override
  String get fullNameFieldCannotBeEmptyPleaseEnterYourName =>
      'Full Name field cannot be empty. Please enter your name.';

  @override
  String get unableToSaveProfileChangesPleaseCheckYourNetworkAndTryAgain =>
      'Unable to save profile changes. Please check your network and try again.';

  @override
  String get tripPreferencesRecordedSuccessfullyGeneratingYourItinerary =>
      'Trip preferences recorded successfully. Generating your itinerary.';

  @override
  String get pleaseCompleteAllMandatoryTripPreferenceFields =>
      'Please complete all mandatory trip-preference fields.';

  @override
  String get pleaseEnterOrSelectAValidDestination =>
      'Please enter or select a valid destination.';

  @override
  String get pleaseSelectAValidNumberOfTravelDays =>
      'Please select a valid number of travel days.';

  @override
  String get dailyEndTimeMustBeLaterThanDailyStartTime =>
      'Daily end time must be later than daily start time.';

  @override
  String get pleaseSelectAtLeastOneTravelInterest =>
      'Please select at least one travel interest.';

  @override
  String get pleaseSelectAValidEstimatedBudgetCategory =>
      'Please select a valid estimated budget category.';

  @override
  String get theSelectedTravelModeIsNotSupportedPleaseSelectDrivingOrWalking =>
      'The selected travel mode is not supported. Please select Driving or Walking.';

  @override
  String get authenticationRequiredPleaseLogInToSaveYourItinerary =>
      'Authentication required. Please log in to save your itinerary.';

  @override
  String get deletedOnThisDeviceCloudSyncIsPending =>
      'Deleted on this device. Cloud sync is pending.';

  @override
  String get adminDatabaseHub => 'Admin Database Hub';

  @override
  String get adminHubAccess => 'Admin Hub Access';

  @override
  String get adminAccessTapToLogInAsAdmin =>
      'Admin access (Tap to log in as admin)';

  @override
  String get loginAsAdmin => 'Login as Admin';

  @override
  String get loggedInAsAdministratorChingKheat =>
      'Logged in as Administrator (Ching Kheat)';

  @override
  String
  get theAdminDatabaseHubRequiresAdministratorPrivilegesToFetchSyncAndImportPlacesFromGoogle =>
      'The Admin Database Hub requires administrator privileges to fetch, sync, and import places from Google.';

  @override
  String get secretDataSeederPortal => 'Secret Data Seeder Portal';

  @override
  String get secretPortalToFetchSyncPlaces =>
      'Secret portal to fetch & sync places';

  @override
  String get signInAsAnAdministrator => 'Sign in as an administrator.';

  @override
  String get signInAsAnAdministratorToImportGooglePlaceIds =>
      'Sign in as an administrator to import Google place IDs.';

  @override
  String get text1SelectDestinationState => '1. Select Destination State';

  @override
  String get discoverNewPlaces => 'Discover new places';

  @override
  String get discoveringMorePlaces => 'Discovering more places…';

  @override
  String discoverMorePlacesInValue(String arg0) {
    return 'Discover More Places in $arg0';
  }

  @override
  String
  get discoveringNewPlacesExistingRecordsArePreservedUseUpdateSavedPlacesToRefreshTheirDetails =>
      'Discovering new places. Existing records are preserved; use Update saved places to refresh their details.';

  @override
  String get updateSavedPlaces => 'Update saved places';

  @override
  String updateSavedPlacesInValue(String arg0) {
    return 'Update saved places in $arg0';
  }

  @override
  String get updateAllSavedPlaces => 'Update all saved places';

  @override
  String get startANewUpdateOfAllSavedPlaces =>
      'Start a new update of all saved places';

  @override
  String
  get refreshHoursRatingsNamesAndLocationsForAllSavedPlacesDiscoverNewPlacesBelowOnlyAddsNewIds =>
      'Refresh hours, ratings, names and locations for all saved places. Discover new places below only adds new IDs.';

  @override
  String
  get updatesEverySavedGooglePlaceInThisStateIncludingOpeningHoursRatingsNameAndLocationYourCate =>
      'Updates every saved Google place in this state, including opening hours, ratings, name and location. Your categories and indoor/outdoor choices stay unchanged.';

  @override
  String
  get usesTheFullDetailsAllowanceKeepThisPageOpenLeavingPausesTheUpdateProgressIsSavedOnThisDevi =>
      'Uses the full-details allowance. Keep this page open. Leaving pauses the update; progress is saved on this device. A successful response with no opening hours marks them unknown.';

  @override
  String get pauseUpdate => 'Pause update';

  @override
  String get resumeUpdate => 'Resume update';

  @override
  String get pausing => 'Pausing…';

  @override
  String get updating => 'Updating…';

  @override
  String get retryPlacesWithIssues => 'Retry places with issues';

  @override
  String get review => 'Review';

  @override
  String get needsReview => 'Needs review';

  @override
  String get placesNeedingReview => 'Places needing review';

  @override
  String get reviewSavedPlace => 'Review saved place';

  @override
  String get reviewStoredDataLoadLiveDetails =>
      'Review stored data / load live details';

  @override
  String get incompleteImportNeedsReview => 'Incomplete import — needs review';

  @override
  String get appCategory => 'App category';

  @override
  String get setting => 'Setting';

  @override
  String get confirmedSetting => 'Confirmed setting';

  @override
  String get confirmAndSaveReview => 'Confirm and save review';

  @override
  String
  get onlyAppCategoryAndSettingAreSavedExistingGoogleDetailsAreNotStored =>
      'Only app category and setting are saved. Existing Google details are not stored.';

  @override
  String get loadRetryLiveDetails => 'Load / retry live details';

  @override
  String get loadLiveDetailsToSeeTheNameAndAddress =>
      'Load live details to see the name and address.';

  @override
  String googleTypeValue(String arg0) {
    return 'Google type: $arg0';
  }

  @override
  String settingSuggestionValueConfirmUsingYourKnowledgeThisIsNotVerified(
    String arg0,
  ) {
    return 'Setting suggestion: $arg0 — confirm using your knowledge; this is not verified.';
  }

  @override
  String get howToReviewCategoriesAndSettings =>
      'How to review categories and settings';

  @override
  String
  get openReviewOnASavedPlaceLoadLiveDetailsCheckTheSuggestionThenConfirmItsCategoryAndSettingNo =>
      'Open Review on a saved place. Load live details, check the suggestion, then confirm its category and setting. No bulk changes are made.';

  @override
  String get savedPlacesInspector => 'Saved Places Inspector';

  @override
  String get viewAdminSyncedPlacesInspectSavedData =>
      'View admin-synced places & inspect saved data';

  @override
  String get storedDatabaseInformation => 'Stored database information';

  @override
  String get databaseUnavailableReconnectToCheckYourSavedPlaces =>
      'Database unavailable. Reconnect to check your saved places.';

  @override
  String
  get unableToReadSavedPlacesRefreshTheDatabaseListBeforeStartingAnotherImport =>
      'Unable to read saved places. Refresh the database list before starting another import.';

  @override
  String get savedPlacesAreUnavailableTryAgainLater =>
      'Saved places are unavailable. Try again later.';

  @override
  String get savedPlaceIdsAndAppCategoriesGoogleDetailsWereNotStored =>
      'Saved place IDs and app categories. Google details were not stored.';

  @override
  String get savedGooglePlace => 'Saved Google place';

  @override
  String placesInDatabaseValue(String arg0) {
    return 'Places in Database ($arg0)';
  }

  @override
  String placesInValue(String arg0) {
    return 'Places in $arg0';
  }

  @override
  String noPlacesStoredForValueYet(String arg0) {
    return 'No places stored for $arg0 yet.';
  }

  @override
  String noSavedPlacesFoundInValue(String arg0) {
    return 'No saved places found in $arg0.';
  }

  @override
  String databaseCountForValue(String arg0) {
    return 'Database Count for $arg0:';
  }

  @override
  String get checkingDatabaseSchema => 'Checking database schema...';

  @override
  String get readingSavedDatabase => 'Reading saved database...';

  @override
  String refreshingTheValueDatabaseList(String arg0) {
    return 'Refreshing the $arg0 database list';
  }

  @override
  String valueDatabaseListRefreshed(String arg0) {
    return '$arg0 database list refreshed';
  }

  @override
  String checkingSyncHistoryForValue(String arg0) {
    return 'Checking sync history for $arg0…';
  }

  @override
  String get checkingVerifiedGoogleAllowance =>
      'Checking verified Google allowance…';

  @override
  String get checking => 'Checking…';

  @override
  String get keepExistingData => 'Keep existing data';

  @override
  String get syncAgain => 'Sync again';

  @override
  String syncValueAgain(String arg0) {
    return 'Sync $arg0 again?';
  }

  @override
  String get syncingPlaces => 'Syncing places...';

  @override
  String get syncing => 'Syncing...';

  @override
  String
  lastSuccessfulSyncValueValueSyncingAgainWillUseGoogleApiQuotaYouCanKeepTheExistingDataInst(
    String arg0,
    String arg1,
  ) {
    return 'Last successful sync: $arg0 ($arg1).\n\nSyncing again will use Google API quota. You can keep the existing data instead.';
  }

  @override
  String
  get thisStateAlreadyHasStoredPlacesButItsPreviousSyncTimeWasNotRecordedSyncingAgainWillUseGoog =>
      'This state already has stored places, but its previous sync time was not recorded. Syncing again will use Google API quota.';

  @override
  String get thisStateHasNoSavedRecordsSyncingItWillUseGoogleApiQuota =>
      'This state has no saved records. Syncing it will use Google API quota.';

  @override
  String
  get olderImportsHaveNoRecordedDateCheckTheExistingPlacesBeforeSyncingAgain =>
      'Older imports have no recorded date. Check the existing places before syncing again.';

  @override
  String
  get someOlderImportsHaveUnverifiedCountriesOrStatesTheseAreMarkedForReviewRepeatingTheFullSync =>
      'Some older imports have unverified countries or states. These are marked for review; repeating the full sync will not repair them.';

  @override
  String get showingSavedHistoryCloudHistoryIsUnavailable =>
      'Showing saved history; cloud history is unavailable.';

  @override
  String get timestampSavedOnThisDeviceOnly =>
      'Timestamp saved on this device only.';

  @override
  String
  get fetchSyncIsBlockedUntilTheCurrentGoogleAllowanceIsVerifiedWithAtLeast48RequestsRemainingSa =>
      'Fetch & Sync is blocked until the current Google allowance is verified with at least 48 requests remaining. Saved IDs and schedules remain available.';

  @override
  String get pendingSyncTapFetchAndSave => 'Pending sync — tap Fetch and save';

  @override
  String get fetchAndSaveThisPage => 'Fetch and save this page';

  @override
  String fetchSaveFailedValue(String arg0) {
    return 'Fetch/save failed: $arg0';
  }

  @override
  String get fetching => 'Fetching...';

  @override
  String get loadingNames => 'Loading names…';

  @override
  String get loadsUpTo20NamesFromGoogleUsingTheCurrentAllowance =>
      'Loads up to 20 names from Google using the current allowance.';

  @override
  String get previous20 => 'Previous 20';

  @override
  String get next20 => 'Next 20';

  @override
  String get importStopped => 'Import stopped';

  @override
  String
  get manuallyDiscoverGooglePlacesForTheSelectedStateSaveIdsAndAppCategoriesLoadCurrentDetailsWh =>
      'Manually discover Google places for the selected state. Save IDs and app categories; load current details when needed.';

  @override
  String queryingTopPlacesInValue(String arg0) {
    return 'Querying top places in $arg0…';
  }

  @override
  String searchingGoogleForValue(String arg0) {
    return 'Searching Google for $arg0';
  }

  @override
  String clearValuePlaces(String arg0) {
    return 'Clear $arg0 Places?';
  }

  @override
  String thisWillDeleteAllCachedPlacesForValueFromTheSupabaseDatabase(
    String arg0,
  ) {
    return 'This will delete all cached places for $arg0 from the Supabase database.';
  }

  @override
  String clearingPlacesForValue(String arg0) {
    return 'Clearing places for $arg0...';
  }

  @override
  String get deletingRecordsFromSupabase => 'Deleting records from Supabase';

  @override
  String allCachedPlacesForValueRemoved(String arg0) {
    return 'All cached places for $arg0 removed';
  }

  @override
  String get errorDeletingPlaces => 'Error deleting places';

  @override
  String errorLoadingPlacesValue(String arg0) {
    return 'Error loading places: $arg0';
  }

  @override
  String get batchCacheRealPhotos => 'Batch Cache Real Photos';

  @override
  String get cacheTop30Photos => 'Cache Top 30 Photos';

  @override
  String get cachingPhotos => 'Caching photos…';

  @override
  String cachingRealPhotos0Value(String arg0) {
    return 'Caching real photos (0/$arg0)…';
  }

  @override
  String cachedValueOfValueInspectedValueTarget(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return 'Cached $arg0 of $arg1 inspected ($arg2 target)…';
  }

  @override
  String finishedValueRealPhotosCachedToSupabaseStorage(String arg0) {
    return 'Finished! $arg0 real photos cached to Supabase Storage.';
  }

  @override
  String pausedPhotoCachingCachedValuePhotos(String arg0) {
    return 'Paused photo caching. Cached $arg0 photos.';
  }

  @override
  String photoCachingFailedValue(String arg0) {
    return 'Photo caching failed: $arg0';
  }

  @override
  String
  get downloadsOfficialGooglePhotosForTopPlacesAndSavesThemToSupabaseStoragePlacesAlreadyCachedA =>
      'Downloads official Google photos for top places and saves them to Supabase Storage. Places already cached are skipped automatically to conserve your API quota.';

  @override
  String get autoSaveTop5Highlights => 'Auto-Save Top 5 Highlights';

  @override
  String savedValueTopHighlightsToYourList(String arg0) {
    return 'Saved $arg0 top highlights to your list!';
  }

  @override
  String get retrieve => 'Retrieve';

  @override
  String get retrievedPlaces => 'Retrieved Places';

  @override
  String get noPlacesRetrievedYet => 'No places retrieved yet.';

  @override
  String get liveGooglePlacesApiActiveForMalaysia =>
      'Live Google Places API active for Malaysia';

  @override
  String get rawJsonOutput => 'Raw JSON Output';

  @override
  String get hideRawLogs => 'Hide Raw Logs';

  @override
  String viewRawTerminalLogsValueLines(String arg0) {
    return 'View Raw Terminal Logs ($arg0 lines)';
  }

  @override
  String get selectADestinationInMalaysiaOrSimulateGpsPositions =>
      'Select a destination in Malaysia or simulate GPS positions.';

  @override
  String get mockDeviceCoordinatesInMalaysia =>
      'Mock Device coordinates in Malaysia';

  @override
  String detectedStateValue(String arg0) {
    return 'Detected state: $arg0';
  }

  @override
  String get text13StatesKl => '13 States + KL';

  @override
  String get simulateGps => '📍 Simulate GPS';

  @override
  String get browseStates => '🗺️ Browse States';

  @override
  String get indoor2 => '🏠 Indoor';

  @override
  String get indoor3 => '🏢 Indoor';

  @override
  String get outdoor2 => '☀️ Outdoor';

  @override
  String get topRated => 'Top rated';

  @override
  String get sights => 'Sights';

  @override
  String get nature2 => 'Nature';

  @override
  String get food2 => 'Food';

  @override
  String get cafes => 'Cafes';

  @override
  String get shops => 'Shops';

  @override
  String get admin => '👑 Admin';

  @override
  String get review2 => '❓ Review';

  @override
  String indoorValue(String arg0) {
    return '🏛️ Indoor ($arg0)';
  }

  @override
  String outdoorValue(String arg0) {
    return '🏞️ Outdoor ($arg0)';
  }

  @override
  String valueUpdatedValueNeedReviewValueRemaining(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '$arg0 updated · $arg1 need review · $arg2 remaining';
  }

  @override
  String get uc100FlowTestingTools => 'UC100 Flow Testing Tools';

  @override
  String get uc200FlowTestingTools => 'UC200 Flow Testing Tools';

  @override
  String get uc300FlowTestingTools => 'UC300 Flow Testing Tools';

  @override
  String get quicklyTestMessagesM1M6AlternativeFlowsA1A3 =>
      'Quickly test messages M1–M6 & alternative flows A1–A3';

  @override
  String get quicklyTestMessagesM1M6AlternativeFlowsA1A5 =>
      'Quickly test messages M1–M6 & alternative flows A1–A5';

  @override
  String get quicklyTestMessagesM1M8AlternativeFlowsA1A7 =>
      'Quickly test messages M1–M8 & alternative flows A1–A7';

  @override
  String get fillValidCredentials => 'Fill Valid Credentials';

  @override
  String get fillValidForm => 'Fill Valid Form';

  @override
  String get testA1EmptyFields => 'Test A1 (Empty Fields)';

  @override
  String get testA2BadDestination => 'Test A2 (Bad Destination)';

  @override
  String get testA2InvalidEmail => 'Test A2 (Invalid Email)';

  @override
  String get testA3InvalidDays => 'Test A3 (Invalid Days)';

  @override
  String get testA3NoAccount => 'Test A3 (No Account)';

  @override
  String get testA3WeakPwd => 'Test A3 (Weak Pwd)';

  @override
  String get testA3WrongPassword => 'Test A3 (Wrong Password)';

  @override
  String get testA4BadTimeRange => 'Test A4 (Bad Time Range)';

  @override
  String get testA4Mismatch => 'Test A4 (Mismatch)';

  @override
  String get testA5EmailExists => 'Test A5 (Email Exists)';

  @override
  String get testA5NoInterests => 'Test A5 (No Interests)';

  @override
  String get testA7Transit => 'Test A7 (Transit)';

  @override
  String
  get recognizeSendsThisPhotoToGoogleVisionThroughOurSecureServiceOnlyResultTextIsSavedInYourLoc =>
      'Recognize sends this photo to Google Vision through our secure service. Only result text is saved in your local history; the photo is not stored by the app.';

  @override
  String skipPlaceValueAndContinue(String arg0) {
    return 'Skip place ($arg0) and continue';
  }

  @override
  String valueTopPicks(String arg0) {
    return '$arg0 Top Picks';
  }

  @override
  String valueCustomSchedule(String arg0) {
    return '$arg0 Custom Schedule';
  }

  @override
  String valueSmartSchedule(String arg0) {
    return '$arg0 Smart Schedule';
  }

  @override
  String valueDayValueHighlights(String arg0, String arg1) {
    return '$arg0 Day $arg1 Highlights';
  }

  @override
  String valueYourScheduledTimeRemainsSaved(String arg0) {
    return '$arg0 Your scheduled time remains saved.';
  }

  @override
  String valueKmValueMinvalue(String arg0, String arg1, String arg2) {
    return '$arg0 km • $arg1 min$arg2';
  }

  @override
  String valueLastSyncedValue(String arg0, String arg1) {
    return '$arg0 — last synced $arg1';
  }

  @override
  String valueSyncTimeNotRecorded(String arg0) {
    return '$arg0 — sync time not recorded';
  }

  @override
  String valueValueSavedInValue(String arg0, String arg1, String arg2) {
    return '$arg0 $arg1 saved in $arg2';
  }

  @override
  String
  valueValuePlacesFoundValueSearchRequestsInThatSyncReviewTheExistingPlacesBeforeUsingMoreAp(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '$arg0\n$arg1 places found · $arg2 search requests in that sync.\nReview the existing places before using more API quota.';
  }

  @override
  String valueValueOfValue(String arg0, String arg1, String arg2) {
    return '$arg0–$arg1 of $arg2';
  }

  @override
  String categoryValueLocationValueValue(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return 'Category: $arg0\nLocation: ($arg1, $arg2)';
  }

  @override
  String get alreadyRanItTapToRefreshDismiss =>
      'Already Ran It? Tap to Refresh & Dismiss';

  @override
  String get demoInfoTapLogInToSignInWithPreFilledTestUser =>
      'Demo Info: Tap Log In to sign in with pre-filled test user.';

  @override
  String get missingReviewCountColumnInSupabase =>
      'Missing Review Count Column in Supabase';

  @override
  String
  placesInValueAreCurrentlySavedWithoutReviewCountsToRankByPopularityScoreAndDisplayReviewsE(
    String arg0,
  ) {
    return 'Places in $arg0 are currently saved without review counts. To rank by Popularity Score and display reviews (e.g. 12.4k), run this in Supabase SQL Editor and tap Fetch & Sync again:';
  }

  @override
  String get sqlCommandCopiedToClipboard => 'SQL command copied to clipboard!';

  @override
  String get supabaseRowLevelSecurityRlsLocked =>
      'Supabase Row-Level Security (RLS) Locked';

  @override
  String get toAllowSavingPlacesRunThis1LineCommandInYourSupabaseSqlEditor =>
      'To allow saving places, run this 1-line command in your Supabase SQL Editor:';

  @override
  String get text8Am10Pm => '8 AM – 10 PM';

  @override
  String get text9Am6Pm => '9 AM – 6 PM';

  @override
  String get text9Am9Pm => '9 AM – 9 PM';

  @override
  String estimatedForValueDaysPerPerson(String arg0) {
    return 'Estimated for $arg0 days · per person';
  }

  @override
  String get here => 'here';

  @override
  String get thisArea => 'this area';

  @override
  String get forecastUnavailable => 'Forecast unavailable';

  @override
  String get outdoorFriendly => 'Outdoor Friendly';

  @override
  String get highRainRiskIndoorRecommended =>
      'High Rain Risk (Indoor Recommended)';

  @override
  String get scatteredShowersCarryUmbrella =>
      'Scattered Showers (Carry Umbrella)';

  @override
  String get partlyCloudy => 'Partly Cloudy';

  @override
  String get noAdditionalPlacesFitThisDayTryFewerDaysOrWiderDailyHours =>
      'No additional places fit this day. Try fewer days or wider daily hours.';

  @override
  String get forecastUnavailableForThisDateWeatherFilteringWasNotApplied =>
      'Forecast unavailable for this date; weather filtering was not applied.';

  @override
  String get travelTimesAreDistanceBasedEstimates =>
      'Travel times are distance-based estimates.';

  @override
  String get transferPastDailyEnd =>
      'The transfer is estimated to finish after your planned end time. No sightseeing is scheduled.';

  @override
  String get transferNextDay => '(+1 day)';

  @override
  String get someOpeningHoursAreUnverifiedConfirmBeforeVisiting =>
      'Some opening hours are unverified. Confirm before visiting.';

  @override
  String
  get costsArePlanningEstimatesExcludingAccommodationAndTravelToTheFirstStop =>
      'Costs are planning estimates, excluding accommodation and travel to the first stop.';

  @override
  String get itinerarySavedSuccessfullyToYourProfile =>
      'Itinerary saved successfully to your profile!';

  @override
  String get savedOnThisDeviceCloudSyncIsPending =>
      'Saved on this device. Cloud sync is pending.';

  @override
  String get unableToSaveItineraryOnThisDevicePleaseTryAgain =>
      'Unable to save itinerary on this device. Please try again.';

  @override
  String get savedItineraryLoadedSuccessfully =>
      'Saved itinerary loaded successfully.';

  @override
  String get youHaveNoSavedTripsYetTapPlanATripToGenerateYourFirstItinerary =>
      'You have no saved trips yet. Tap \"Plan a Trip\" to generate your first itinerary!';

  @override
  String get unableToLoadSavedTripsPleaseTryAgain =>
      'Unable to load saved trips. Please try again.';

  @override
  String get savedTripCouldNotBeFound => 'Saved trip could not be found.';

  @override
  String get allSavedPlacesUpdated => 'All saved places updated.';

  @override
  String get passFinishedWithIssuesRetryToReviewFailedPlaces =>
      'Pass finished with issues. Retry to review failed places.';

  @override
  String get pausedResumeToContinueFromTheNextPlace =>
      'Paused. Resume to continue from the next place.';

  @override
  String get unableToSaveProgressStopAndRetryBeforeContinuing =>
      'Unable to save progress. Stop and retry before continuing.';

  @override
  String get skippedByAdministratorExistingDataPreserved =>
      'Skipped by administrator; existing data preserved.';

  @override
  String skippedValueResumeToContinueUpdatingPlacesInValue(
    String arg0,
    String arg1,
  ) {
    return 'Skipped $arg0. Resume to continue updating places in $arg1.';
  }

  @override
  String googlePlaceUnavailableValueExistingDataPreserved(String arg0) {
    return 'Google place unavailable ($arg0); existing data preserved.';
  }

  @override
  String valueResumeToRetryValue(String arg0, String arg1) {
    return '$arg0 Resume to retry $arg1.';
  }

  @override
  String get thisStateIsAlreadyUpdating => 'This state is already updating.';

  @override
  String get stoppedBeforeRefreshStarted => 'Stopped before refresh started.';

  @override
  String
  returnedValueStateAcceptedValueUniqueValueWrongStateValueInvalidValueCategoryReviewValue(
    String arg0,
    String arg1,
    String arg2,
    String arg3,
    String arg4,
    String arg5,
  ) {
    return 'Returned $arg0 · state accepted $arg1 · unique $arg2 · wrong state $arg3 · invalid $arg4 · category review $arg5';
  }

  @override
  String get landmark => 'landmark';

  @override
  String get dish => 'dish';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get pleaseEnterATravelQuestionOrTapASuggestion =>
      'Please enter a travel question or tap a suggestion.';

  @override
  String get promptIsTooShortPleaseBeMoreSpecific =>
      'Prompt is too short. Please be more specific.';

  @override
  String get activeSmartItinerary => 'Active Smart Itinerary';

  @override
  String get text3DaysPersonalizedSchedule => '3 days personalized schedule';

  @override
  String get text5DaysCulturalSchedule => '5 days cultural schedule';

  @override
  String get text7DaysIslandSchedule => '7 days island schedule';

  @override
  String get heritageStreetArtRoute => 'Heritage & Street Art Route';

  @override
  String get beachNatureExcursion => 'Beach & Nature Excursion';

  @override
  String get estimatedFor1DayPerPerson => 'Estimated for 1 day · per person';

  @override
  String get scan => 'Scan';

  @override
  String get identifyMalaysianLandmarksAndLocalDishes =>
      'Identify Malaysian landmarks and local dishes';

  @override
  String get scanningPhoto => 'Scanning photo…';

  @override
  String get cancelRecognition => 'Cancel recognition';

  @override
  String get howToTakeAGoodPhoto => 'How to take a good photo';

  @override
  String get frameOneDishOrLandmarkSoItsEasyToIdentify =>
      'Frame one dish or landmark so it’s easy to identify.';

  @override
  String get tipFoodCategory => '01  FOOD';

  @override
  String get centerTheSubject => 'Center the subject';

  @override
  String get shootFromAboveAndLeaveALittleSpaceAroundTheWholePlate =>
      'Shoot from above and leave a little space around the whole plate.';

  @override
  String get tipLandmarkCategory => '02  LANDMARK';

  @override
  String get includeTheKeyFeature => 'Include the key feature';

  @override
  String get stepBackToFitTheStatueAndStepsWaitForAClearView =>
      'Step back to fit the statue and steps. Wait for a clear view.';

  @override
  String get aPlateOfNasiLemakCenteredInTheFrame =>
      'A plate of nasi lemak centered in the frame';

  @override
  String get theGoldenStatueAndStepsAtBatuCaves =>
      'The golden statue and steps at Batu Caves';

  @override
  String get checkTheLightAndFocus => 'Check the light and focus';

  @override
  String
  get useSoftLightFromTheFrontOrSideTapTheSubjectToFocusAndHoldYourPhoneSteady =>
      'Use soft light from the front or side. Tap the subject to focus and hold your phone steady.';

  @override
  String get scanHistoryPhotoPrivacy =>
      'Selected photos are sent to Google for recognition. The photo and result are saved in History on this device.';

  @override
  String get planPersonalize => 'Customize trip preferences';

  @override
  String get planArrival => 'Arrival time';

  @override
  String get planDeparture => 'Departure time';

  @override
  String get planAirport => 'Airport departure · allow 3 hours';

  @override
  String get planAccommodation => 'Daily starting point (optional)';

  @override
  String get planOptionalDetails => 'Optional trip details';

  @override
  String get planLocalTime => 'Times are local to your destination.';

  @override
  String get planSetArrival => 'Not set';

  @override
  String get planSetDeparture => 'Not set';

  @override
  String get planChooseStartingPoint => 'Choose a place';

  @override
  String get planClearStartingPoint => 'Clear starting point';

  @override
  String get planTransitMinutes => 'Minutes between stops';

  @override
  String get planTransitMinutesHelp =>
      'Enter 1–240 minutes, including walking, waiting and transfers.';

  @override
  String get planTransitMinutesError => 'Enter a whole number from 1 to 240.';

  @override
  String get planUndecided => 'Undecided';

  @override
  String get planTravelers => 'Traveler type';

  @override
  String get planPace => 'Sightseeing pace';

  @override
  String get planDiet => 'Dining preference';

  @override
  String get planMustVisit => 'Must-visit attractions (up to 3)';

  @override
  String get planFromSavedPlaces => 'From saved places';

  @override
  String get planSearchAttractions => 'Search all';

  @override
  String get applyFromSavedPlaces => 'Apply from saved places';

  @override
  String get noSavedPlacesToApply =>
      'No saved places found yet. Bookmark attractions in Explore or save spots in Scan to quickly select them here.';

  @override
  String get savedPlacesApplied =>
      'Applied saved places to your must-visit attractions.';

  @override
  String get selectSavedPlaces => 'Select Saved Places';

  @override
  String selectSavedPlacesHelp(String count) {
    return 'Select up to $count to add as must-visit attractions.';
  }

  @override
  String applySelectedPlaces(String count) {
    return 'Apply selected ($count)';
  }

  @override
  String get placeAlreadyAdded => 'Already added';

  @override
  String matchesDestination(String destination) {
    return 'Matches $destination';
  }

  @override
  String get planPresets => 'Quick presets';

  @override
  String get planClassic => 'First-time explorer · culture and KL landmarks';

  @override
  String get planFood => 'Malaysian food explorer · relaxed and street food';

  @override
  String get planFamily => 'Family getaway · relaxed and family activities';

  @override
  String get planSolo => 'Solo';

  @override
  String get planCouple => 'Couple';

  @override
  String get planFamilyType => 'Family';

  @override
  String get planFriends => 'Friends';

  @override
  String get planSeniors => 'Seniors';

  @override
  String get planRelaxed => 'Relaxed (2–3 visits/day)';

  @override
  String get planBalanced => 'Balanced (3–4 visits/day)';

  @override
  String get planPacked => 'Packed (5+ visits/day)';

  @override
  String get planNoRestriction => 'No restriction';

  @override
  String get planHalal => 'Halal-friendly';

  @override
  String get planVegetarian => 'Vegetarian';

  @override
  String get planStreetFood => 'Street food enthusiast';

  @override
  String get planRail => 'Also open to MRT / LRT';

  @override
  String get planWalk => 'Also open to walking';

  @override
  String get planEditPreferences => 'Edit preferences';

  @override
  String get planSmartFill => 'Smart Fill';

  @override
  String get planDescribeTrip => 'Describe the trip you want';

  @override
  String get planSuggest => 'Suggest preferences';

  @override
  String get planFillNoMatch =>
      'No supported preferences found. You can fill in the form below.';

  @override
  String get planFillLocal =>
      'Local suggestions applied. Review your preferences below.';

  @override
  String get planFillReview =>
      'Gemini suggestions applied. Review your preferences below.';

  @override
  String get planHailing => 'Grab / E-hailing';

  @override
  String get planSearchOnline => 'Search online with Google Places';

  @override
  String get planNoPlaces => 'No matching places. Try another search.';

  @override
  String get planAddManualOrigin => 'Add starting point manually';

  @override
  String get planUseCurrentLocation => 'Use current location';

  @override
  String get planPickOnMap => 'Pick on map';

  @override
  String get planMapPickerHelp =>
      'Move or tap the map to place the pin at your hotel or starting point.';

  @override
  String get planMapPickerDefaultName => 'Selected starting point';

  @override
  String get planConfirmStartingPoint => 'Confirm starting point';

  @override
  String get planReturnToStartingPoint =>
      'Return to starting point at end of day';

  @override
  String get planReturnToStartingPointHelp =>
      'Includes the return trip in your daily budget and route map.';

  @override
  String planStartingPointFarWarning(String originState, String destination) {
    return 'This starting point is in $originState, far from $destination. Choose a place in $destination for accurate daily routes.';
  }

  @override
  String planStartingPointForCity(String city) {
    return 'Starting point in $city (optional)';
  }

  @override
  String planChoosePlaceInState(String state) {
    return 'Please choose a place inside $state.';
  }

  @override
  String get travelSuggestedApps => 'Recommended apps & options';

  @override
  String get travelOpenInGoogleMaps => 'Open route in Google Maps';

  @override
  String get travelAskAiTips => 'Ask AI for route & cost tips';

  @override
  String get planSelectDestinationToSearch =>
      'Select a destination first to search live places, or pick on map.';

  @override
  String get planRetrySearch => 'Retry';

  @override
  String get planCurrentLocation => 'Current location';

  @override
  String get planCurrentLocationUnavailable =>
      'Couldn’t get your location. Try again or choose a place.';

  @override
  String get planManualOriginHelp =>
      'Drop a pin at your hotel in a map app. Copy its latitude and longitude here, in that order.';

  @override
  String get planManualOriginName => 'Hotel or place name';

  @override
  String get planManualOriginNameRequired => 'Enter the hotel or place name.';

  @override
  String get planManualOriginCoordinates => 'Coordinates';

  @override
  String get planManualOriginInvalidCoordinates =>
      'Enter valid latitude and longitude.';

  @override
  String get planAirportTransfer => 'Estimated transfer time to the airport';

  @override
  String get planBasics => 'Trip basics';

  @override
  String get planTravelPace => 'Travel pace';

  @override
  String get planHighlightsInterests => 'Highlights & interests';

  @override
  String get planHalalBranchNote =>
      'Optional dining stop. Nando’s Malaysia reports JAKIM certification. Check the branch’s current status before visiting.';

  @override
  String get planHalalDirectoryNote =>
      'Check current certification for a specific food premise in JAKIM’s directory.';

  @override
  String get planVegetarianBranchNote =>
      'Optional dining stop. The restaurant publishes its vegetarian menu and address.';

  @override
  String get planRestaurantSource => 'Restaurant website';

  @override
  String get planVerifyHalal => 'Check JAKIM directory';

  @override
  String get planContinueTravelPace => 'Continue to travel pace';

  @override
  String get planTapToProceed => 'Tap below to proceed to the next step';

  @override
  String get planUnlockDates => 'Select travel dates above to continue';

  @override
  String get planUnlockBasics => 'Confirm your trip basics above first';

  @override
  String get planUnlockHours => 'Set valid daily sightseeing hours above';

  @override
  String get planUnlockMode => 'Select how you will get around above';

  @override
  String get planUnlockBudget => 'Choose a daily budget above to continue';

  @override
  String get planUnlockInterests =>
      'Pick at least one interest above to continue';

  @override
  String get planContinueHours => 'Continue to daily hours';

  @override
  String get planContinueBudget => 'Continue to budget';

  @override
  String get planLogisticsHelp =>
      'Add times and a starting point to help plan your days. All fields are optional.';

  @override
  String get planContinueHighlights => 'Continue to highlights & interests';

  @override
  String get planPreviousSelectionTitle => 'Previous Trip Plan';

  @override
  String planPreviousSelectionMessage(String destination) {
    return 'You have an ongoing trip plan for $destination. Would you like to continue where you left off or start over?';
  }

  @override
  String get planContinueExisting => 'Continue';

  @override
  String get planStartOver => 'Start Over';

  @override
  String get planResetConfirmation =>
      'Reset this trip plan? All your current selections will be cleared.';

  @override
  String get planResetSuccess => 'Plan reset. You can start fresh.';

  @override
  String get profileTravelPreferences => 'Travel Preferences';

  @override
  String get profilePace => 'Travel Pace';

  @override
  String get profileModerate => 'Moderate';

  @override
  String get profileFastPaced => 'Fast-paced';

  @override
  String get profileBudgetTier => 'Budget Tier';

  @override
  String get profileBudget => 'Budget';

  @override
  String get profileLuxury => 'Luxury';

  @override
  String get profileDiet => 'Dietary Requirement';

  @override
  String get profileNone => 'None';

  @override
  String get profileHalal => 'Halal Certified';

  @override
  String get profileVegetarian => 'Vegetarian';

  @override
  String get profileEditPreferences => 'Edit travel preferences';

  @override
  String get profileEdit => 'Edit';

  @override
  String get profilePending => 'Saved on this device. Cloud sync is pending.';

  @override
  String get profileSaveFailed => 'Could not save on this device. Try again.';

  @override
  String get profileRegions => 'States & territories';

  @override
  String get profileRegionsVisited => 'States and Territories Visited';

  @override
  String get profileCoverage =>
      'Malaysia has 13 states and 3 federal territories. Coverage counts recorded visits with a verified location.';

  @override
  String get profileNoRegions =>
      'No recorded visits have a confirmed state or territory yet.';

  @override
  String get profileFootprint => 'Travel Footprint';

  @override
  String get profileNoVisits =>
      'No visits recorded for your saved trips yet. Mark a stop as visited in Today’s Plan to see it here.';

  @override
  String get profileCurrency => 'Preferred Currency';

  @override
  String get profileMyr => 'Malaysian Ringgit';

  @override
  String get profileSgd => 'Singapore Dollar';

  @override
  String get profileUsd => 'US Dollar';

  @override
  String get profileCny => 'Chinese Yuan';

  @override
  String get profileEur => 'Euro';

  @override
  String get profileHotlines => 'Tourist Emergency Hotlines';

  @override
  String get profileHotlinesSubtitle => 'Emergency numbers in Malaysia';

  @override
  String get profilePoliceAmbulance => 'Police & Ambulance';

  @override
  String get profilePoliceAmbulanceInfo =>
      'Malaysia’s national emergency number.';

  @override
  String get profileMobileEmergency => 'Mobile Emergency';

  @override
  String get profileMobileEmergencyInfo =>
      'Alternate emergency number from a mobile phone.';

  @override
  String get profileTouristPolice => 'MaTiC Tourist Police Station';

  @override
  String get profileTouristPoliceInfo =>
      'Kuala Lumpur station contact for tourist police reports and assistance.';

  @override
  String get profileCall => 'Call';

  @override
  String get profileDialerError => 'Could not open the phone dialer.';

  @override
  String get profileAdminSignIn =>
      'Sign out and sign in with an administrator account to access the hub.';

  @override
  String get notificationMarkAllRead => 'Mark all as read';

  @override
  String get notificationEmptyTitle => 'You\'re all caught up!';

  @override
  String get notificationEmptyBody =>
      'Upcoming trip reminders and comments on your posts will appear here.';

  @override
  String get notificationTripReminder => 'Trip starting soon';

  @override
  String get notificationCommunityComment => 'New comment';

  @override
  String notificationTripMessage(
    Object title,
    Object destination,
    Object date,
  ) {
    return '$title in $destination starts on $date.';
  }

  @override
  String notificationCommentMessage(Object comment) {
    return 'Someone commented: “$comment”';
  }

  @override
  String get notificationViewTrip => 'View trip';

  @override
  String get notificationViewPost => 'View post';

  @override
  String get notificationUnavailable =>
      'This trip or post is no longer available.';

  @override
  String get offlineEditTitle => 'Save without route check?';

  @override
  String get offlineRemovalWarning =>
      'Place locations are unavailable. The remaining stop times will be kept, but travel time, distance and opening hours cannot be verified. Check the route when online.';

  @override
  String get offlineSaveAnyway => 'Save anyway';

  @override
  String get dietaryVerificationNotice =>
      'Dietary suitability is not verified automatically. Recognized restaurants are excluded from the schedule; other places may still serve food. Check directly before visiting.';

  @override
  String get offlineRemovalRetainsTimes =>
      'Stop removed. Remaining times are unchanged until locations are available.';

  @override
  String get savedRouteNeedsVerification =>
      'Some place locations are unavailable. Route times and distance may be out of date. Refresh the place details and review the route when online.';

  @override
  String get offlineReorderNeedsReview =>
      'Route unavailable. The order will need checking when online.';

  @override
  String get offlineReorderWarning =>
      'The existing time slots will be assigned to the new order. Travel times, visit lengths and opening hours cannot be verified. Review the route and schedule when online.';

  @override
  String get googleRouteReviewReminder =>
      'Review the route and opening hours before traveling, especially after offline edits.';

  @override
  String get todayPlan => 'Today’s plan';

  @override
  String get itineraryOpenTodaysPlan => 'Open today’s plan';

  @override
  String itineraryStopCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString stops',
      one: '1 stop',
    );
    return '$_temp0';
  }

  @override
  String get todayPlanEndPrompt => 'End today’s trip?';

  @override
  String get todayPlanEnd => 'End day';

  @override
  String get todayPlanTripActions => 'Trip actions';

  @override
  String get todayPlanPause => 'Pause trip';

  @override
  String get todayPlanSkip => 'Skip stop';

  @override
  String get todayPlanDelay => 'Delay 15 min';

  @override
  String get todayPlanUpdating => 'Updating trip plan';

  @override
  String get todayPlanTimeline => 'Route timeline';

  @override
  String get todayPlanMarkVisited => 'Mark visited';

  @override
  String get todayPlanResume => 'Resume trip';

  @override
  String get todayPlanStart => 'Start trip';

  @override
  String get todayPlanEnded => 'Day ended';

  @override
  String get todayPlanComplete => 'Day complete';

  @override
  String get todayPlanPaused => 'Trip paused';

  @override
  String get todayPlanCurrentStop => 'Current stop';

  @override
  String get todayPlanFirstStop => 'First stop';

  @override
  String todayPlanMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String todayPlanNext(String place, String time) {
    return 'Next · $place · $time';
  }

  @override
  String todayPlanProgress(int visited, int skipped, int remaining) {
    return '$visited visited · $skipped skipped · $remaining remaining';
  }

  @override
  String get todayPlanDirections => 'Directions';

  @override
  String get todayPlanPlanningEstimate => 'Planning estimate';

  @override
  String get todayPlanRouteEstimate => 'Route estimate';

  @override
  String todayPlanTravel(int minutes) {
    return 'Travel · $minutes min';
  }

  @override
  String todayPlanDirectionsTo(String place) {
    return 'Directions to $place';
  }

  @override
  String get todayPlanVisited => 'Visited';

  @override
  String get todayPlanSkipped => 'Skipped';

  @override
  String get todayPlanBackToItinerary => 'Back to itinerary';

  @override
  String get todayPlanCompletedSubtitle =>
      'All planned visits for today are complete.';

  @override
  String get todayPlanExploring => 'Exploring';

  @override
  String get todayPlanTransit => 'Travel';

  @override
  String get todayPlanReopenDay => 'Reset day progress';

  @override
  String get todayPlanReopenPrompt =>
      'Reset progress and restart today’s plan?';

  @override
  String get todayPlanReset => 'Reset';

  @override
  String get viewRoute => 'View route';

  @override
  String get editVisitDuration => 'Edit visit duration';

  @override
  String get openFullscreenMap => 'Open fullscreen map';

  @override
  String get resumePageScrolling => 'Resume page scrolling';

  @override
  String get enableMapPanning => 'Enable map panning';

  @override
  String get recenterRoute => 'Recenter route';

  @override
  String get zoomInMap => 'Zoom in';

  @override
  String get zoomOutMap => 'Zoom out';

  @override
  String get journeySegments => 'Journey segments';

  @override
  String journeySegmentMetrics(String duration, String distance) {
    return '$duration · $distance km';
  }

  @override
  String journeySegmentLate(int minutes) {
    return '$minutes min late';
  }

  @override
  String journeySegmentBuffer(int minutes) {
    return '+$minutes min buffer';
  }

  @override
  String get journeySegmentLoading => 'Loading route…';

  @override
  String get journeySegmentUnavailable => 'Route unavailable';

  @override
  String get journeySegmentMissingCoordinates =>
      'Route unavailable · Missing coordinates';

  @override
  String journeySegmentDayOffset(String time, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$time (+$_temp0)';
  }

  @override
  String get leaveItineraryTitle => 'Leave this itinerary?';

  @override
  String get leaveItineraryMessage =>
      'Save your itinerary, keep it as a draft on this device, or discard it.';

  @override
  String get discardItinerary => 'Discard';

  @override
  String get decideLater => 'Decide later';

  @override
  String get draftLabel => 'Draft';

  @override
  String get discardScheduleChangesTitle => 'Discard schedule changes?';

  @override
  String get discardScheduleChangesMessage =>
      'Your changes have not been saved. Discard them and go back?';

  @override
  String get draftSavedOnDevice => 'Draft saved on this device.';

  @override
  String get westMalaysia => 'West Malaysia';

  @override
  String get eastMalaysia => 'East Malaysia';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get passwordRecoveryTitle => 'Reset password';

  @override
  String get passwordRecoveryEmailHelp =>
      'Enter the email address you use to log in.';

  @override
  String get passwordRecoverySendCode => 'Send code';

  @override
  String get passwordRecoveryCodeHelp =>
      'If an account uses this email address, a reset code will arrive shortly. Check your spam folder if needed.';

  @override
  String get passwordRecoveryCode => 'Reset code';

  @override
  String get passwordRecoveryVerifyCode => 'Verify code';

  @override
  String get passwordRecoveryInvalidCode =>
      'Enter a valid reset code. If it has expired, go back and request another one.';

  @override
  String get passwordRecoveryExpired =>
      'This reset session expired. Request a new code.';

  @override
  String get passwordRecoveryNewPassword => 'New password';

  @override
  String get passwordRecoverySave => 'Save new password';

  @override
  String get passwordRecoverySamePassword => 'Choose a different password.';

  @override
  String get passwordRecoveryUnavailable =>
      'Password recovery is unavailable right now. Try again in a moment.';

  @override
  String get passwordRecoverySuccess =>
      'Password updated. Log in with your new password.';

  @override
  String get assistantPreviewStop => 'Preview stop';

  @override
  String get assistantTrip => 'Trip';

  @override
  String get assistantDay => 'Day or date';

  @override
  String get assistantArrival => 'Arrival time';

  @override
  String get assistantDeparture => 'Departure time';

  @override
  String get assistantChoose => 'Choose';

  @override
  String get assistantConfirmStop => 'Confirm and save';

  @override
  String get assistantNoTrips => 'Save a trip before adding a stop.';

  @override
  String get assistantTripUnavailable =>
      'This trip or day is no longer available.';

  @override
  String get assistantStopConflict =>
      'These times overlap with another stop. Choose a different time or day.';

  @override
  String get assistantInvalidTimes => 'Departure must be after arrival.';

  @override
  String get assistantSaveFailed =>
      'The stop could not be saved. Please try again.';

  @override
  String get assistantPendingSync => 'Saved on this device · Pending sync';

  @override
  String get assistantSynced => 'Synced';

  @override
  String get assistantNewChat => 'New chat';

  @override
  String get assistantChatOptions => 'Chat options';

  @override
  String get assistantStarterWeather => 'Check weather';

  @override
  String get assistantStarterFood => 'Find food';

  @override
  String get assistantStarterTransport => 'Get directions';

  @override
  String get assistantStarterItinerary => 'Itinerary help';

  @override
  String get assistantPromptWeather =>
      'What’s the weather in Johor Bahru today?';

  @override
  String get assistantPromptFood => 'Suggest food options in Malaysia.';

  @override
  String get assistantPromptTransport =>
      'How do I get from KLIA to KL Sentral?';

  @override
  String get assistantPromptItinerary =>
      'How can I add a stop to my itinerary?';

  @override
  String get assistantChooseQuestion => 'Choose a question';

  @override
  String get assistantGreeting =>
      'What would you like to know about your trip?';

  @override
  String get assistantReviewStop => 'Review the stop details before saving.';

  @override
  String get assistantItineraryInstructions =>
      'Tell me which place to add, or choose Add to plan on a place card. In the preview, choose the trip, day, and visit times, then confirm.';

  @override
  String get spotlightHeading => 'Where would you like to explore?';

  @override
  String get spotlightSubtitle =>
      'Choose one or more Malaysian destinations to shape your route.';

  @override
  String get spotlightChooseDestinations => 'Choose destinations';

  @override
  String get spotlightDismissLabel => 'Dismiss destination spotlight';

  @override
  String get spotlightPickerSubtitle =>
      'Select one destination for a single trip, or two or more for a multi-city route. Your first pick sets the starting hub.';

  @override
  String get spotlightContinueToPlanner => 'Continue to planner';

  @override
  String spotlightSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinations selected',
      one: '1 destination selected',
      zero: 'No destinations selected',
    );
    return '$_temp0';
  }

  @override
  String get spotlightStartBadge => 'Start';

  @override
  String spotlightStopOrder(int order) {
    return 'Stop $order';
  }

  @override
  String spotlightSelectedSemantics(String place, String region) {
    return '$place, $region, selected';
  }

  @override
  String spotlightNotSelectedSemantics(String place, String region) {
    return '$place, $region, not selected';
  }

  @override
  String get spotlightPlaceKualaLumpur => 'Kuala Lumpur';

  @override
  String get spotlightPlaceGeorgeTown => 'George Town';

  @override
  String get spotlightPlaceLangkawi => 'Langkawi';

  @override
  String get spotlightPlaceJohorBahru => 'Johor Bahru';

  @override
  String get spotlightPlaceBatuCaves => 'Batu Caves';

  @override
  String get spotlightRegionKualaLumpur => 'Kuala Lumpur';

  @override
  String get spotlightRegionPenang => 'Penang';

  @override
  String get spotlightRegionKedah => 'Kedah';

  @override
  String get spotlightRegionJohor => 'Johor';

  @override
  String get spotlightDraftConflictTitle => 'Replace current draft?';

  @override
  String spotlightDraftConflictMessage(String summary) {
    return 'You already have a trip draft in Plan ($summary). Keep it or start a new draft with your chosen destinations?';
  }

  @override
  String get spotlightKeepCurrentDraft => 'Keep current draft';

  @override
  String get spotlightStartNewDraft => 'Start a new draft';

  @override
  String get plannerProposedRouteTitle => 'Proposed multi-city route';

  @override
  String get plannerRouteAutoOrdered => 'Ordered from your starting hub';

  @override
  String get plannerEditRoute => 'Edit route';

  @override
  String plannerRemoveDestinationTooltip(String destination) {
    return 'Remove $destination';
  }

  @override
  String plannerDaysAllocatedShort(int days) {
    return '${days}d';
  }

  @override
  String get plannerDurationConflictTitle => 'More destinations than trip days';

  @override
  String plannerDurationConflictMessage(int hubCount, int dayCount) {
    return 'You selected $hubCount destinations for a $dayCount-day trip. Extend your travel dates or remove a destination before generating.';
  }

  @override
  String get plannerExtendTripDates => 'Extend trip';

  @override
  String get spotlightSearchHint => 'Search city or state (e.g. Ipoh, Sabah)';

  @override
  String get spotlightShuffle => 'Shuffle';

  @override
  String get spotlightNoMatchingHubs => 'No matching destinations found';

  @override
  String spotlightFeaturedSpot(String place) {
    return 'Featured · $place';
  }

  @override
  String get addToExistingTrip => 'Add to an existing trip';

  @override
  String get createNewTripWithPlaces => 'Create new trip with these places';

  @override
  String get chooseDayToAdd => 'Choose a day to add';

  @override
  String addedToTripDay(int day, String trip) {
    return 'Added to Day $day of $trip';
  }

  @override
  String get scanPlacesAutoFilled =>
      'Destination & interests pre-filled from your scanned places.';

  @override
  String get planLeaveTitle => 'Leave trip planner?';

  @override
  String get planLeaveMessage =>
      'You have unsaved trip selections. Keep them as a draft or discard them before leaving?';

  @override
  String get planLeaveStay => 'Stay';

  @override
  String get planLeaveKeepDraft => 'Keep Draft & Leave';

  @override
  String get planLeaveDiscard => 'Discard & Leave';

  @override
  String get multiCityBestForDays => 'Best for 4+ days';

  @override
  String get multiCityShortTripTitle => 'Short trip for multi-city?';

  @override
  String multiCityShortTripMessage(int days) {
    return 'Multi-city tours work best with 4+ days. With a $days-day trip, travel between cities may leave less time to explore.';
  }

  @override
  String get multiCityChooseSingle => 'Pick a single state';

  @override
  String get multiCityContinueAnyway => 'Continue multi-city';

  @override
  String get coverPhotoCredit => 'Photo credit';

  @override
  String get coverChange => 'Change cover';

  @override
  String get coverAutomatic => 'Use automatic cover';

  @override
  String get coverError =>
      'Could not save this cover. Choose a JPEG, PNG or WebP under 2 MB and try again.';

  @override
  String get coverCurrent => 'Current trip';

  @override
  String get coverUpcoming => 'Upcoming';

  @override
  String get coverDrafts => 'Drafts';

  @override
  String get coverContinue => 'Continue trip';

  @override
  String get coverNoTrips => 'No trips in this collection.';

  @override
  String get coverResume => 'Resume planning';

  @override
  String get coverMemories => 'View past trip';

  @override
  String coverTripDays(int day, int total) {
    return 'Day $day of $total';
  }
}
