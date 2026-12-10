// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get categoryIllustration => 'Ilustrasi kategori';

  @override
  String get profileCountry => 'Negara / Wilayah';

  @override
  String get unscheduledSelectedPlaces =>
      'Tempat pilihan yang belum dijadualkan';

  @override
  String get selectedPlacesHelp =>
      'Kami akan cuba memasukkan tempat ini dalam perjalanan anda.';

  @override
  String get profileChangePhoto => 'Tukar foto';

  @override
  String get profilePhotoSaved => 'Foto profil dikemas kini.';

  @override
  String get profilePhotoInvalid =>
      'Pilih foto JPEG, PNG atau WebP di bawah 2 MB.';

  @override
  String get scanAddToItinerary => 'Tambah pada itinerari';

  @override
  String get scanAddedToPlan => 'Ditambah ke pelan';

  @override
  String get scanPlanPlaces => 'Tempat dipilih untuk pelan anda';

  @override
  String get scanPlanOnePlace => '1 tempat';

  @override
  String get scanAddToWishlist => 'Tambah ke Tempat Disimpan';

  @override
  String get scanWishlist => 'Senarai hajat';

  @override
  String get scanWishlistAddToPlan => 'Tambah ke pelan';

  @override
  String get scanWishlistAddNote => 'Tambah nota';

  @override
  String get scanWishlistNote => 'Nota anda';

  @override
  String get savedPlaceNoteLabel => 'Nota';

  @override
  String get scanWishlistNoteHint => 'Mengapa anda ingin melawat?';

  @override
  String get scanWishlistNoteFailed => 'Nota tidak dapat disimpan. Cuba lagi.';

  @override
  String get scanWishlistNothingToPlan =>
      'Pilih tempat yang mempunyai lokasi untuk ditambah ke pelan.';

  @override
  String get scanWishlistOtherPlaces => 'Lokasi diperlukan';

  @override
  String get scanWishlistLocationHelp =>
      'Lokasi tepat diperlukan sebelum tempat ini boleh ditambah ke pelan.';

  @override
  String get scanClearWishlist => 'Kosongkan senarai hajat';

  @override
  String get scanRemoveSelected => 'Buang yang dipilih';

  @override
  String get scanClearAll => 'Kosongkan semua';

  @override
  String get scanSelectAll => 'Pilih semua';

  @override
  String get scanViewWishlist => 'Lihat senarai hajat';

  @override
  String get scanWishlistEmpty =>
      'Tempat yang anda simpan akan dipaparkan di sini.';

  @override
  String get scanOriginalPhoto => 'Foto Asal';

  @override
  String get scanResult => 'Hasil imbasan';

  @override
  String get scanQuickLandmarks => 'Terokai mercu tanda berdekatan';

  @override
  String scanQuickLandmarksMap(String area) {
    return 'Mercu tanda berhampiran $area';
  }

  @override
  String get scanQuickLandmarksHint =>
      'Ketik tempat untuk melihat kisah dan butirannya.';

  @override
  String get scanScannedLandmark => 'mercu tanda yang diimbas';

  @override
  String get scanMapLocation => 'lokasi semasa anda';

  @override
  String scanDistanceWalk(int minutes, String distance, String origin) {
    return 'Kira-kira $minutes min berjalan kaki · $distance dari $origin';
  }

  @override
  String scanDistanceAway(String distance, String origin) {
    return '$distance dari $origin';
  }

  @override
  String get scanDistanceUnavailable =>
      'Jarak tidak tersedia sehingga lokasi diketahui';

  @override
  String get scanMapSearchHelp => 'Cari lebih banyak tempat di Google Maps';

  @override
  String get scanNoItinerary =>
      'Simpan itinerari dahulu, kemudian pilih hari untuk menambah tempat ini.';

  @override
  String get scanStopAlreadyAdded => 'Tempat ini sudah ada pada hari tersebut.';

  @override
  String get scanStopLocationUnavailable =>
      'Lokasi tempat tidak tersedia. Cuba lagi selepas butiran tempat dimuatkan.';

  @override
  String get appLanguage => 'Bahasa Aplikasi';

  @override
  String get languageChanged => 'Bahasa telah ditukar.';

  @override
  String get languageSessionOnly =>
      'Bahasa ditukar untuk sesi ini. Pilihan anda tidak dapat disimpan.';

  @override
  String get home => 'Utama';

  @override
  String get explore => 'Teroka';

  @override
  String get community => 'Komuniti';

  @override
  String get recognize => 'Kenal Pasti';

  @override
  String get plan => 'Rancang';

  @override
  String get ai => 'AI';

  @override
  String get back => 'Kembali';

  @override
  String get cancel => 'Batal';

  @override
  String get save => 'Simpan';

  @override
  String get delete => 'Padam';

  @override
  String get clear => 'Kosongkan';

  @override
  String get close => 'Tutup';

  @override
  String get done => 'Selesai';

  @override
  String get retry => 'Cuba Lagi';

  @override
  String get tryAgain => 'Cuba Lagi';

  @override
  String get ok => 'OK';

  @override
  String get gotIt => 'Faham';

  @override
  String get dismiss => 'Tutup';

  @override
  String get change => 'Tukar';

  @override
  String get details => 'Butiran';

  @override
  String get about => 'Tentang';

  @override
  String get placeDetailsTitle => 'Butiran tempat';

  @override
  String get placeDetailsAbout => 'Tentang tempat ini';

  @override
  String get placeDetailsCall => 'Telefon';

  @override
  String get placeDetailsOpenMaps => 'Buka dalam Maps';

  @override
  String get unavailable => 'Tidak tersedia';

  @override
  String get information => 'Maklumat';

  @override
  String get ready => 'Sedia';

  @override
  String get stop => 'Henti';

  @override
  String get open => 'Buka';

  @override
  String get all => 'Semua';

  @override
  String allValue(String arg0) {
    return 'Semua ($arg0)';
  }

  @override
  String get saveChanges => 'Simpan Perubahan';

  @override
  String get readMore => 'Baca lagi';

  @override
  String get readLess => 'Ringkaskan';

  @override
  String get viewAll => 'Lihat Semua';

  @override
  String get seeAll => 'Lihat Semua';

  @override
  String get viewOnMap => 'Lihat pada Peta';

  @override
  String get openInGoogleMaps => 'Buka dalam Google Maps';

  @override
  String get sharePlace => 'Kongsi tempat';

  @override
  String get copyAddress => 'Salin alamat';

  @override
  String get addressCopiedToClipboard => 'Alamat disalin!';

  @override
  String get address => 'Alamat';

  @override
  String get addressUnavailable => 'Alamat tidak tersedia';

  @override
  String get descriptionUnavailable => 'Penerangan tidak tersedia.';

  @override
  String get detailsUnavailable => 'Butiran tidak tersedia';

  @override
  String get placeDetailsAreUnavailable => 'Butiran tempat tidak tersedia.';

  @override
  String get nameUnavailable => 'Nama tidak tersedia';

  @override
  String get phone => 'Telefon';

  @override
  String get phoneUnavailable => 'Telefon tidak tersedia';

  @override
  String get website => 'Laman web';

  @override
  String get websiteUnavailable => 'Laman web tidak tersedia';

  @override
  String get rating => 'Penilaian';

  @override
  String get ratingUnavailable => 'Penilaian tidak tersedia';

  @override
  String get reviews => 'Ulasan';

  @override
  String get reviewCountUnavailable => 'Bilangan ulasan tidak tersedia';

  @override
  String get openingHours => 'Waktu operasi';

  @override
  String get openingHoursUnavailableCheckBeforeVisiting =>
      'Waktu operasi tidak tersedia. Semak sebelum melawat.';

  @override
  String get operatingHoursMayVaryDuringPublicHolidaysOrSpecialEvents =>
      'Waktu operasi mungkin berubah pada cuti umum atau acara khas.';

  @override
  String get hoursUnverified => 'Waktu belum disahkan';

  @override
  String get photoUnavailable => 'Foto tidak tersedia';

  @override
  String get loadPhoto => 'Muatkan foto';

  @override
  String get retryPhoto => 'Cuba semula foto';

  @override
  String photoValue(String arg0) {
    return 'Foto: $arg0';
  }

  @override
  String get source => 'Sumber';

  @override
  String get indoor => 'Dalam bangunan';

  @override
  String get outdoor => 'Luar bangunan';

  @override
  String get attraction => 'Tarikan';

  @override
  String get attractions => 'Tarikan';

  @override
  String get food => 'Makanan';

  @override
  String get shopping => 'Membeli-belah';

  @override
  String get culture => 'Budaya';

  @override
  String get nature => 'Alam Semula Jadi';

  @override
  String get adventure => 'Pengembaraan';

  @override
  String get family => 'Keluarga';

  @override
  String get museum => 'Muzium';

  @override
  String get sight => 'Tarikan';

  @override
  String get science => 'Sains';

  @override
  String get nightlife => 'Hiburan Malam';

  @override
  String get landmarks => 'Mercu Tanda';

  @override
  String get nearby => 'Berdekatan';

  @override
  String get popular => 'Popular';

  @override
  String get airConditioned => 'Berhawa dingin';

  @override
  String get comfortableFootwearAdvised =>
      'Disarankan memakai kasut yang selesa';

  @override
  String get welcomeBack => 'Selamat Kembali';

  @override
  String get selamatDatang => 'Selamat Datang!';

  @override
  String get smartTravelPlanning => 'Perancangan\nPelancongan Pintar';

  @override
  String get smartTravelPlanner => 'Perancang Pelancongan Pintar';

  @override
  String get smartTravelPlanning2 => 'Perancangan Pelancongan Pintar';

  @override
  String get yourSmartTravelCompanionInMalaysia =>
      'Teman Pelancongan Pintar Anda\ndi Malaysia';

  @override
  String get autoSmartScheduling => 'Penjadualan Pintar Automatik';

  @override
  String get planTheBestRouteForYou => 'Rancang laluan terbaik untuk anda';

  @override
  String get realTimeUpdates => 'Kemas Kini Masa Nyata';

  @override
  String get weatherTrafficOpeningHours => 'Cuaca, trafik dan waktu operasi';

  @override
  String get multiLanguageSupport => 'Sokongan Pelbagai Bahasa';

  @override
  String get getStarted => 'Mula';

  @override
  String get logInSignUp => 'Log Masuk / Daftar';

  @override
  String get logIn => 'Log Masuk';

  @override
  String get createAccount => 'Cipta Akaun';

  @override
  String get registerAccount => 'Daftar Akaun';

  @override
  String get logOut => 'Log Keluar';

  @override
  String get malaysiaTravelPortal => 'Portal Pelancongan Malaysia';

  @override
  String get accessAiItinerariesWeatherAlertsAndSmartRouteOptimization =>
      'Akses jadual perjalanan AI, amaran cuaca dan pengoptimuman laluan pintar.';

  @override
  String get signInToManageYourMalaysiaTravelPlans =>
      'Log masuk untuk mengurus rancangan perjalanan Malaysia anda.';

  @override
  String get registerAsANewTouristToPlanYourPersonalizedTripsInMalaysia =>
      'Daftar untuk merancang perjalanan peribadi anda di Malaysia.';

  @override
  String get emailAddress => 'Alamat E-mel';

  @override
  String get password => 'Kata Laluan';

  @override
  String get confirmPassword => 'Sahkan Kata Laluan';

  @override
  String get fullName => 'Nama Penuh';

  @override
  String get fullName2 => 'Nama penuh';

  @override
  String get enterYourPassword => 'Masukkan kata laluan anda';

  @override
  String get enterStrongPassword => 'Masukkan kata laluan kukuh';

  @override
  String get reEnterPassword => 'Masukkan semula kata laluan';

  @override
  String get eGAliBinAhmad => 'cth. Ali Bin Ahmad';

  @override
  String get eGTouristExampleCom => 'cth. tourist@example.com';

  @override
  String get pleaseEnterYourEmail => 'Sila masukkan e-mel anda';

  @override
  String get pleaseEnterAValidEmail => 'Sila masukkan e-mel yang sah';

  @override
  String get pleaseEnterYourPassword => 'Sila masukkan kata laluan anda';

  @override
  String get passwordMustBeAtLeast6Characters =>
      'Kata laluan mesti sekurang-kurangnya 6 aksara';

  @override
  String get passwordStrengthPolicyC3 => 'Syarat Kekuatan Kata Laluan (C3):';

  @override
  String get atLeast8Characters => 'Sekurang-kurangnya 8 aksara';

  @override
  String get oneLowercaseLetterAZ => 'Satu huruf kecil (a-z)';

  @override
  String get oneUppercaseLetterAZ => 'Satu huruf besar (A-Z)';

  @override
  String get oneNumber09 => 'Satu nombor (0-9)';

  @override
  String get oneSpecialCharacter => 'Satu aksara khas (!@#\$%^&*)';

  @override
  String get checkYourEmail => 'Semak e-mel anda';

  @override
  String
  get ifThisEmailCanBeRegisteredAConfirmationEmailWillBeSentOpenTheLinkInThatEmailThenReturnHere =>
      'Jika e-mel ini boleh didaftarkan, e-mel pengesahan akan dihantar. Buka pautan dalam e-mel itu, kemudian kembali untuk log masuk. Anda belum log masuk.';

  @override
  String get loggedInAsGuestTraveler => 'Log masuk sebagai Pelancong Tetamu!';

  @override
  String get successfullyLoggedOut => 'Berjaya log keluar.';

  @override
  String get myProfile => 'Profil Saya';

  @override
  String get noActiveProfileFound => 'Tiada profil aktif ditemui.';

  @override
  String get accountSettings => 'Tetapan Akaun';

  @override
  String get editProfile => 'Edit Profil';

  @override
  String get editProfile2 => 'Edit profil';

  @override
  String get changeYourFullName => 'Tukar nama penuh anda';

  @override
  String get areYouSureYouWantToLogOutOfYourTravelProfile =>
      'Adakah anda pasti mahu log keluar?';

  @override
  String get pushNotifications => 'Pemberitahuan Tolak';

  @override
  String get darkMode => 'Mod Gelap';

  @override
  String get darkModeIsNotSupportedInTheDemoVersion =>
      'Mod gelap tidak disokong dalam versi demo.';

  @override
  String get privacyTerms => 'Privasi & Terma';

  @override
  String get privacyPolicyTerms => 'Dasar Privasi & Terma';

  @override
  String get aboutApp => 'Tentang Aplikasi';

  @override
  String get aboutSmartTravelPlanner => 'Tentang Perancang Pelancongan Pintar';

  @override
  String get tripsPlanned => 'Perjalanan Dirancang';

  @override
  String get placesVisited => 'Tempat Dilawati';

  @override
  String get traveler => 'Pelancong';

  @override
  String get smartTourist => 'Pelancong Pintar';

  @override
  String get exploreMalaysia => 'Terokai Malaysia';

  @override
  String get discoverAttractionsPlaces => 'Temui tarikan dan tempat';

  @override
  String get imageRecognition => 'Pengecaman Imej';

  @override
  String get imageRecognition2 => 'Pengecaman imej';

  @override
  String get discoverMalaysiaThroughYourCamera =>
      'Terokai Malaysia melalui kamera anda';

  @override
  String get planYourTrip => 'Rancang Perjalanan Anda';

  @override
  String get tellUsYourPreferences => 'Beritahu kami pilihan anda';

  @override
  String get tripAssistant => 'Pembantu Pelancongan';

  @override
  String get aiHelpTranslationAndWeatherAlerts =>
      'Bantuan AI, terjemahan dan amaran cuaca';

  @override
  String helloValue(String arg0) {
    return 'Helo, $arg0!';
  }

  @override
  String welcomeBackValue(String arg0) {
    return 'Selamat kembali, $arg0!';
  }

  @override
  String get whereWouldYouLikeToExploreToday =>
      'Di mana anda ingin meneroka hari ini?';

  @override
  String get whereToNext => 'Ke mana seterusnya?';

  @override
  String get popularAttractions => 'Tarikan Popular';

  @override
  String get topMustVisitDestinationsInMalaysia =>
      'Destinasi wajib dilawati di Malaysia';

  @override
  String get browseAttractions => 'Lihat Tarikan';

  @override
  String get myTrips => 'Perjalanan Saya';

  @override
  String get viewSavedItinerariesAndYourCurrentPlan =>
      'Lihat jadual tersimpan dan rancangan semasa anda';

  @override
  String get viewItinerary => 'Lihat Jadual Perjalanan';

  @override
  String get viewNearby => 'Lihat Berdekatan';

  @override
  String get aiItinerary => 'Jadual perjalanan AI';

  @override
  String get routeOptimizer => 'Pengoptimum laluan';

  @override
  String get weatherUpdates => 'Kemas kini cuaca';

  @override
  String get budgetFilter => 'Penapis bajet';

  @override
  String get multiLanguage => 'Pelbagai bahasa';

  @override
  String get offlineMode => 'Mod luar talian';

  @override
  String get itineraryLabelsReadyInEnglishMalayAndChinese =>
      'Label jadual tersedia dalam bahasa Inggeris, Melayu dan Cina.';

  @override
  String get aTripThatFitsYou => 'Perjalanan yang sesuai untuk anda';

  @override
  String get whereAndWhenWouldYouLikeToGo =>
      'Ke mana dan bila anda ingin pergi?';

  @override
  String get chooseYourDatesDailyPaceAndFavouriteThingsToDo =>
      'Pilih tarikh, rentak harian dan aktiviti kegemaran anda.';

  @override
  String get destination => 'Destinasi';

  @override
  String get travelDates => 'Tarikh perjalanan';

  @override
  String get selectTravelDates => 'Pilih tarikh perjalanan';

  @override
  String get selectTravelDates2 => 'Pilih Tarikh Perjalanan';

  @override
  String get selectDestination => 'Pilih Destinasi';

  @override
  String get selectState => 'Pilih Negeri';

  @override
  String get yourDailyPace => 'Rentak harian anda';

  @override
  String get dailyStartTime => 'Waktu Mula Harian';

  @override
  String get dailyEndTime => 'Waktu Tamat Harian';

  @override
  String get selectTime => 'Pilih Masa';

  @override
  String get chooseASuggestedSchedule => 'Pilih jadual yang dicadangkan';

  @override
  String get setAsideTimeForAttractionsMealsAndGettingAround =>
      'Peruntukkan masa untuk tarikan, makanan dan perjalanan.';

  @override
  String get relaxed => 'Santai';

  @override
  String get standard => 'Biasa';

  @override
  String get full => 'Penuh';

  @override
  String get plannedDuration => 'Tempoh dirancang';

  @override
  String get makeItYourKindOfTrip => 'Rancang mengikut citarasa anda';

  @override
  String get interests => 'Minat';

  @override
  String get pickOneOrMoreInterestsWeLlUseTheseToFindPlacesForYou =>
      'Pilih satu atau lebih minat. Kami akan mencari tempat yang sesuai.';

  @override
  String get chooseYourDailyBudget => 'Pilih bajet harian anda';

  @override
  String get dailyBudget => 'Bajet harian';

  @override
  String get budget => 'Bajet';

  @override
  String get low => 'Rendah';

  @override
  String get medium => 'Sederhana';

  @override
  String get high => 'Tinggi';

  @override
  String get underRm150 => 'Bawah RM150';

  @override
  String get overRm300 => 'Lebih RM300';

  @override
  String get perPersonIncludingMealsAttractionTicketsAndLocalTransport =>
      'Seorang, termasuk makanan, tiket tarikan dan pengangkutan tempatan.';

  @override
  String get gettingAround => 'Pengangkutan';

  @override
  String get chooseHowYouWillTravelBetweenPlaces =>
      'Pilih cara perjalanan antara tempat.';

  @override
  String get driving => 'Memandu';

  @override
  String get walking => 'Berjalan Kaki';

  @override
  String get transit => 'Transit';

  @override
  String get publicTransport => 'Pengangkutan Awam';

  @override
  String get exploreFurtherByCarOrEHailing =>
      'Teroka lebih jauh dengan kereta atau e-hailing.';

  @override
  String get enjoyNearbyPlacesAtAWalkingPace =>
      'Nikmati tempat berdekatan dengan berjalan kaki.';

  @override
  String get generateMyItinerary => 'Jana Jadual Perjalanan Saya';

  @override
  String get generating => 'Sedang menjana…';

  @override
  String get buildingItineraryFromSavedPlaces =>
      'Membina jadual daripada tempat tersimpan…';

  @override
  String get checkYourTripPreferences => 'Semak pilihan perjalanan anda';

  @override
  String get chooseADestination => 'Pilih destinasi.';

  @override
  String get chooseYourTravelDates => 'Pilih tarikh perjalanan anda.';

  @override
  String get chooseATime => 'Pilih masa.';

  @override
  String get chooseAtLeastOneInterest => 'Pilih sekurang-kurangnya satu minat.';

  @override
  String get chooseADailyBudget => 'Pilih bajet harian.';

  @override
  String get chooseATravelMode => 'Pilih cara perjalanan.';

  @override
  String
  get transitPlanningIsNotAvailableYetChooseDrivingOrWalkingToGenerateYourTrip =>
      'Perancangan transit belum tersedia. Pilih memandu atau berjalan kaki.';

  @override
  String get itineraryGeneratedOpeningPreview =>
      'Jadual telah dijana — membuka pratonton.';

  @override
  String get myItinerary => 'Jadual Perjalanan Saya';

  @override
  String yourValueItineraryIsReady(String arg0) {
    return 'Jadual Perjalanan $arg0 Anda Sedia!';
  }

  @override
  String get saveItinerary => 'Simpan Jadual Perjalanan';

  @override
  String get tripDetails => 'Butiran Perjalanan';

  @override
  String get tripDetails2 => 'Butiran perjalanan';

  @override
  String get travelTime => 'Masa Perjalanan';

  @override
  String get estCost => 'Anggaran Kos';

  @override
  String get estDistance => 'Anggaran Jarak';

  @override
  String get estVisit => 'Anggaran Lawatan';

  @override
  String dayValue(String arg0) {
    return 'Hari $arg0';
  }

  @override
  String dayValueTheme(String arg0) {
    return 'Tema Hari $arg0';
  }

  @override
  String get dayRoute => 'Laluan Harian';

  @override
  String get day1Plan => 'Rancangan Hari 1';

  @override
  String editDayValue(String arg0) {
    return 'Edit Hari $arg0';
  }

  @override
  String editDayValueSchedule(String arg0) {
    return 'Edit Jadual Hari $arg0';
  }

  @override
  String get regenerate => 'Jana Semula';

  @override
  String get regenerateItinerary => 'Jana semula jadual perjalanan';

  @override
  String get regenerateItinerary2 => 'Jana semula jadual perjalanan?';

  @override
  String
  get yourCurrentUnsavedChangesWillBeReplacedSavedTripsWillRemainAvailable =>
      'Perubahan yang belum disimpan akan diganti. Perjalanan tersimpan kekal tersedia.';

  @override
  String get completeTripPreferencesInPlanBeforeRegenerating =>
      'Lengkapkan pilihan perjalanan dalam Rancang sebelum menjana semula.';

  @override
  String get deleteItinerary => 'Padam Jadual Perjalanan?';

  @override
  String areYouSureYouWantToDeleteValue(String arg0) {
    return 'Adakah anda pasti mahu memadam \"$arg0\"?';
  }

  @override
  String get deleteOrClearItinerary => 'Padam atau kosongkan jadual';

  @override
  String get unableToDeleteThisItinerary => 'Tidak dapat memadam jadual ini.';

  @override
  String get unableToSaveItineraryChangesOnThisDevice =>
      'Tidak dapat menyimpan perubahan pada peranti ini.';

  @override
  String get noItinerariesYet => 'Belum Ada Jadual Perjalanan';

  @override
  String get noActiveTripPlanned => 'Tiada Perjalanan Aktif';

  @override
  String
  get youHaveNoActiveOrSavedTripsSetYourTravelPreferencesToGenerateASmartDayByDaySchedule =>
      'Anda tiada perjalanan aktif atau tersimpan. Tetapkan pilihan untuk menjana jadual harian pintar.';

  @override
  String get tapToPlanYourSmartSchedule =>
      'Ketik untuk merancang jadual pintar';

  @override
  String get tapToViewScheduleDetails =>
      'Ketik untuk melihat jadual dan butiran';

  @override
  String get activeGeneratedPlan => 'Rancangan Aktif Dijana';

  @override
  String get activePlannedTrip => 'Perjalanan Aktif Dirancang';

  @override
  String get activeItinerary => 'Jadual aktif';

  @override
  String get activeTripPlanCleared => 'Rancangan perjalanan aktif dikosongkan';

  @override
  String get clearActivePlan => 'Kosongkan Rancangan Aktif?';

  @override
  String
  get areYouSureYouWantToClearYourCurrentGeneratedTripAndResetToDefault =>
      'Adakah anda pasti mahu mengosongkan perjalanan semasa dan menetapkan semula?';

  @override
  String get addStop => 'Tambah Hentian';

  @override
  String get addStopToDaySchedule => 'Tambah Hentian pada Jadual Harian';

  @override
  String get addToPlan => 'Tambah ke Rancangan';

  @override
  String get addToMyItinerary => 'Tambah ke Jadual Saya';

  @override
  String get addToTravelPlan => 'Tambah ke Rancangan Perjalanan';

  @override
  String get addToWishlist => 'Tambah ke Senarai Hajat';

  @override
  String get selectAnAttractionToAppendToYourDayRoute =>
      'Pilih tarikan untuk ditambah pada laluan harian';

  @override
  String get removeStop => 'Buang hentian';

  @override
  String get swapAttraction => 'Tukar Tarikan';

  @override
  String get swapAttraction2 => 'Tukar tarikan';

  @override
  String get dragItemsByTheHandleToReorderTapSwapToReplaceWithIndoorPlaces =>
      'Seret pemegang untuk menyusun semula. Ketik Tukar untuk menggantikan dengan tempat dalam bangunan.';

  @override
  String get anItineraryDayMustHaveAtLeast1Stop =>
      'Setiap hari mesti mempunyai sekurang-kurangnya 1 hentian.';

  @override
  String get duplicateStopToday => 'Hentian berulang hari ini';

  @override
  String get inOtherDay => 'Pada hari lain';

  @override
  String get duplicateAttractionsDetectedTodayPleaseRemoveOrSwapThemToSave =>
      'Tarikan berulang dikesan hari ini. Buang atau tukar untuk menyimpan.';

  @override
  String
  get cannotSaveThisOrderExceedsDailyHoursOpeningHoursBudgetOrWeatherConstraints =>
      'Tidak dapat menyimpan: susunan ini melanggar had masa harian, waktu operasi, bajet atau cuaca.';

  @override
  String
  cannotSaveValueAppearsMultipleTimesTodayPleaseRemoveOrSwapTheDuplicateStop(
    String arg0,
  ) {
    return 'Tidak dapat menyimpan: \"$arg0\" berulang hari ini. Buang atau tukar hentian itu.';
  }

  @override
  String cannotSaveValueIsAlreadyScheduledOnAnotherDayOfThisItinerary(
    String arg0,
  ) {
    return 'Tidak dapat menyimpan: \"$arg0\" telah dijadualkan pada hari lain.';
  }

  @override
  String get connectToRefreshGooglePlaceLocationsBeforeSavingScheduleChanges =>
      'Sambung ke Internet untuk mengemas kini lokasi Google sebelum menyimpan perubahan.';

  @override
  String get stopReorderedScheduleTimesAutomaticallyAdjusted =>
      'Hentian disusun semula. Masa jadual dilaras secara automatik.';

  @override
  String removedValueTimesUpdated(String arg0) {
    return '\"$arg0\" dibuang. Masa dikemas kini.';
  }

  @override
  String addedValueToDayValue(String arg0, String arg1) {
    return '$arg0 ditambah pada Hari $arg1';
  }

  @override
  String swappedValueWithValue(String arg0, String arg1) {
    return '\"$arg0\" ditukar dengan \"$arg1\"';
  }

  @override
  String dayValuePlanUpdatedValueStops(String arg0, String arg1) {
    return 'Rancangan Hari $arg0 dikemas kini ($arg1 hentian)';
  }

  @override
  String replacingValueValue(String arg0, String arg1) {
    return 'Menggantikan \"$arg0\" ($arg1)';
  }

  @override
  String get rainForecastedTodaySwappingToAnIndoorAttractionIsRecommended =>
      'Hujan diramal hari ini. Disarankan menukar kepada tarikan dalam bangunan.';

  @override
  String get goodWeatherTodayYouCanKeepItIndoorOrSwapToAnOutdoorSight =>
      'Cuaca baik hari ini! Kekalkan aktiviti dalam bangunan atau tukar ke luar.';

  @override
  String get scheduledTime => 'Masa dijadualkan';

  @override
  String get scheduledVisit => 'Lawatan dijadualkan';

  @override
  String get suggestedTime => 'Masa dicadangkan';

  @override
  String get indoorActivity => 'Aktiviti dalam bangunan';

  @override
  String get outdoorSight => 'Tarikan luar bangunan';

  @override
  String get indoorAttractionWeatherSafe =>
      'Tarikan dalam bangunan • Selamat daripada cuaca';

  @override
  String get outdoorSightseeing => 'Bersiar-siar di luar';

  @override
  String get rainProofBackup => 'Pilihan sandaran ketika hujan';

  @override
  String valueDays(String arg0) {
    return '$arg0 Hari';
  }

  @override
  String valueDaysItinerary(String arg0) {
    return 'Jadual $arg0 hari';
  }

  @override
  String valueHoursOfSightseeingPerDay(String arg0) {
    return '$arg0 jam bersiar-siar sehari';
  }

  @override
  String valueHoursValueMinutesOfSightseeingPerDay(String arg0, String arg1) {
    return '$arg0 jam $arg1 minit bersiar-siar sehari';
  }

  @override
  String valueMin(String arg0) {
    return '$arg0 min';
  }

  @override
  String valueH(String arg0) {
    return '$arg0 j';
  }

  @override
  String valueHValueMin(String arg0, String arg1) {
    return '$arg0 j $arg1 min';
  }

  @override
  String valueStopsRmValueEstimated(String arg0, String arg1) {
    return '$arg0 hentian • Anggaran RM $arg1';
  }

  @override
  String aboveRmvalueTotal(String arg0) {
    return 'Jumlah melebihi ~RM$arg0';
  }

  @override
  String upToRmvalueTotal(String arg0) {
    return 'Jumlah sehingga ~RM$arg0';
  }

  @override
  String rmvalueRmvalueTotal(String arg0, String arg1) {
    return 'Jumlah ~RM$arg0 – RM$arg1';
  }

  @override
  String get routeMap => 'Peta Laluan';

  @override
  String get mapView => 'Paparan Peta';

  @override
  String get reCenter => 'Pusatkan semula';

  @override
  String get optimizeRoute => 'Optimumkan Laluan';

  @override
  String get optimizedOrder => 'Susunan optimum';

  @override
  String get optimizingRoute => 'Mengoptimumkan laluan…';

  @override
  String get calculatingRouteEstimate => 'Mengira anggaran laluan...';

  @override
  String get tapMapPinsToViewPlaceDetails =>
      'Ketik pin peta untuk melihat butiran tempat';

  @override
  String get select25LocationsToDrawARoute =>
      'Pilih 2–5 lokasi untuk melukis laluan';

  @override
  String get mapCenteredOnYourCurrentLocation =>
      'Peta dipusatkan pada lokasi semasa anda.';

  @override
  String get unableToOpenGoogleMaps => 'Tidak dapat membuka Google Maps.';

  @override
  String get unableToOpenThisLink => 'Tidak dapat membuka pautan ini.';

  @override
  String
  get googleMapsIsNotConfiguredForThisPlatformYetYourSavedPlacesRemainAvailableInTheList =>
      'Google Maps belum dikonfigurasi untuk platform ini. Tempat tersimpan masih tersedia dalam senarai.';

  @override
  String valueKmValueStops(String arg0, String arg1) {
    return '$arg0 km • $arg1 hentian';
  }

  @override
  String valueKmValueStops2(String arg0, String arg1) {
    return '~$arg0 km • $arg1 hentian';
  }

  @override
  String valueKmAway(String arg0) {
    return '$arg0 km jauhnya';
  }

  @override
  String valueMAway(String arg0) {
    return '$arg0 m jauhnya';
  }

  @override
  String valueKmValueMinWalk(String arg0, String arg1) {
    return '$arg0 km • ~$arg1 min berjalan';
  }

  @override
  String routeEstValueKmValueMinDriving(String arg0, String arg1) {
    return 'Anggaran laluan: $arg0 km • ~$arg1 min memandu';
  }

  @override
  String get searchCityDestination => 'Cari Bandar / Destinasi';

  @override
  String get searchAttractionsFoodCulture => 'Cari tarikan, makanan, budaya...';

  @override
  String get searchResults => 'Hasil Carian';

  @override
  String get searchInThisArea => 'Cari di kawasan ini';

  @override
  String get chooseState => 'Pilih Negeri';

  @override
  String get chooseAreaCity => 'Pilih Kawasan / Bandar';

  @override
  String get exploreNewLocation => 'Terokai Lokasi Baharu';

  @override
  String get currentDestination => 'DESTINASI SEMASA';

  @override
  String get resetSearchFilters => 'Tetapkan Semula Carian & Penapis';

  @override
  String get noPlacesFound => 'Tiada Tempat Ditemui';

  @override
  String get noSavedPlacesYet => 'Belum Ada Tempat Tersimpan';

  @override
  String noAttractionsMatchValueTryCheckingForTyposOrSearchingABroaderTerm(
    String arg0,
  ) {
    return 'Tiada tarikan sepadan dengan \"$arg0\". Semak ejaan atau cuba carian lebih umum.';
  }

  @override
  String get noAttractionsMatchThisFilterInThisCity =>
      'Tiada tarikan sepadan dengan penapis ini di bandar ini.';

  @override
  String
  noSpotsFoundInThisCategoryNearValueTryChoosingAnotherCategoryOrSelectingANewLocation(
    String arg0,
  ) {
    return 'Tiada tempat dalam kategori ini berhampiran $arg0. Cuba kategori atau lokasi lain.';
  }

  @override
  String get unableToLoadAttractionsPleaseTryAgain =>
      'Tidak dapat memuatkan tarikan. Sila cuba lagi.';

  @override
  String get unableToLoadDetailsRetry =>
      'Tidak dapat memuatkan butiran. Cuba lagi.';

  @override
  String get saved => 'Disimpan';

  @override
  String get savedAttractions => 'Tarikan Tersimpan';

  @override
  String get yourSavedPlaces => 'Tempat Tersimpan';

  @override
  String get saveAttraction => 'Simpan tarikan';

  @override
  String get removeFromSaved => 'Buang daripada simpanan';

  @override
  String get savedListCanHoldUpTo10Attractions =>
      'Senarai simpanan boleh memuatkan sehingga 10 tarikan.';

  @override
  String savedValueToYourList(String arg0) {
    return '\"$arg0\" disimpan dalam senarai anda.';
  }

  @override
  String removedValueFromSaved(String arg0) {
    return '\"$arg0\" dibuang daripada simpanan.';
  }

  @override
  String get removedFromSavedPlaces => 'Dibuang daripada tempat tersimpan';

  @override
  String get savedToFavoritePlaces => 'Disimpan ke tempat kegemaran';

  @override
  String
  browseAttractionsInValueAndTapSaveToBuildYourPersonalizedTravelWishlist(
    String arg0,
  ) {
    return 'Lihat tarikan di $arg0 dan ketik \"Simpan\" untuk membina senarai hajat perjalanan anda.';
  }

  @override
  String
  get savedPlacesCanBeViewedOnTheMapTabToSeeOptimalDrivingPathsOrVisitThePlanTabToAutomaticallyS =>
      'Lihat tempat tersimpan pada tab Peta untuk laluan memandu, atau gunakan tab Rancang untuk jadual berbilang hari.';

  @override
  String topIconicSpotsInValue(String arg0) {
    return 'Tempat ikonik terbaik di $arg0';
  }

  @override
  String get topMalaysianAttraction => 'Tarikan Utama Malaysia';

  @override
  String get malaysianIconicAttraction => 'Tarikan Ikonik Malaysia';

  @override
  String get mustVisitHighlights => 'Tarikan Wajib Dilawati';

  @override
  String get travelerTipsGoodToKnow => 'Tip Pelancong & Maklumat Berguna';

  @override
  String get helpfulTips => 'Tip Berguna';

  @override
  String get activityStatus => 'Status Aktiviti';

  @override
  String get entry => 'Kemasukan';

  @override
  String get curatedSpotsWithin5Km => 'Tempat pilihan dalam 5 km';

  @override
  String get text5KmRadius => 'Jejari 5 km';

  @override
  String get exploreSpot => 'Terokai tempat';

  @override
  String get viewPlaceDetails => 'Lihat butiran tempat';

  @override
  String get liveGoogleInformation => 'Maklumat Google langsung';

  @override
  String get livePlaceDetailsUnavailable =>
      'Butiran tempat langsung tidak tersedia.';

  @override
  String get showingAvailablePlaceInformation =>
      'Memaparkan maklumat tempat yang tersedia.';

  @override
  String get googlePlacesUnavailable => 'Google Places tidak tersedia';

  @override
  String get attractionDetailsMapLinkCopiedToClipboard =>
      'Butiran tarikan dan pautan peta disalin!';

  @override
  String valueReviews(String arg0) {
    return '($arg0 ulasan)';
  }

  @override
  String valueReviews2(String arg0) {
    return '$arg0 ulasan';
  }

  @override
  String ratingValue5(String arg0) {
    return 'Penilaian: $arg0 / 5';
  }

  @override
  String valuePlaces(String arg0) {
    return '$arg0 tempat';
  }

  @override
  String get text0Places => '0 tempat';

  @override
  String valueSpots(String arg0) {
    return '$arg0 tempat';
  }

  @override
  String valueItems(String arg0) {
    return '$arg0 item';
  }

  @override
  String valueItems2(String arg0) {
    return '$arg0 Item';
  }

  @override
  String matchingValue(String arg0) {
    return 'Sepadan dengan \"$arg0\"';
  }

  @override
  String get askPlacesFoodWeatherOrPlans =>
      'Tanya tentang tempat, makanan, cuaca atau rancangan...';

  @override
  String get sendPrompt => 'Hantar Soalan';

  @override
  String get geminiIsThinking => 'Gemini sedang berfikir...';

  @override
  String get gemini15FlashMalaysianTravelAi =>
      'Gemini 1.5 Flash • AI Pelancongan Malaysia';

  @override
  String get assistantResponseLanguage => 'Bahasa jawapan pembantu';

  @override
  String get selectLanguage => 'Pilih Bahasa';

  @override
  String assistantLanguageSetToValue(String arg0) {
    return 'Bahasa pembantu ditetapkan kepada $arg0.';
  }

  @override
  String get clearChatHistory => 'Kosongkan Sejarah Sembang?';

  @override
  String get thisWillResetYourConversationWithTheTravelAssistant =>
      'Ini akan menetapkan semula perbualan anda dengan pembantu pelancongan.';

  @override
  String get chatHistoryCleared => 'Sejarah sembang dikosongkan.';

  @override
  String get resetConversation => 'Tetapkan Semula Perbualan';

  @override
  String get voiceSearch => 'Carian Suara';

  @override
  String get voiceTravelAssistant => 'Pembantu Pelancongan Suara';

  @override
  String get trySpokenQuery => 'Cuba Soalan Suara';

  @override
  String get isItGoingToRainInKlToday => '🌧️ Adakah hujan di KL hari ini?';

  @override
  String get bestHalalFoodNearBukitBintang =>
      '🍜 Makanan halal terbaik dekat Bukit Bintang';

  @override
  String get culturalEtiquetteForBatuCaves => '🏛️ Etika budaya di Batu Caves';

  @override
  String get howToGetFromKlSentralToKlcc =>
      '🚇 Cara pergi dari KL Sentral ke KLCC';

  @override
  String get usefulMalayTravelPhrases =>
      '🗣️ Frasa perjalanan bahasa Melayu berguna';

  @override
  String get topIndoorShoppingAndMuseums =>
      '🛍️ Tempat membeli-belah dan muzium dalam bangunan terbaik';

  @override
  String valueRain(String arg0) {
    return '$arg0% Hujan';
  }

  @override
  String get scanner => 'Pengimbas';

  @override
  String get history => 'Sejarah';

  @override
  String historyValue(String arg0) {
    return 'Sejarah ($arg0)';
  }

  @override
  String get demoResults => 'Hasil Demo';

  @override
  String get discoverALandmarkOrALocalDish =>
      'Kenali mercu tanda atau hidangan tempatan';

  @override
  String get chooseAPhotoReviewItThenIdentifyWhatYouSee =>
      'Pilih foto, semak, kemudian kenal pasti kandungannya.';

  @override
  String get takePhoto => 'Ambil Foto';

  @override
  String get uploadFromGallery => 'Muat Naik dari Galeri';

  @override
  String get launchYourCameraToCaptureALandmarkOrFood =>
      'Buka kamera untuk mengambil foto mercu tanda atau makanan';

  @override
  String get selectAPhotoFromYourPhotoLibrary =>
      'Pilih foto daripada galeri anda';

  @override
  String get yourPhotoIsReady => 'Foto anda sedia';

  @override
  String get photoPreview => 'PRATONTON FOTO';

  @override
  String get samplePreview => 'PRATONTON SAMPEL';

  @override
  String get photoPreviewUnavailable => 'Pratonton foto tidak tersedia';

  @override
  String get recognizePhoto => 'Kenal pasti foto';

  @override
  String get recognizingPhoto => 'Mengecam foto…';

  @override
  String get retakePhoto => 'Ambil Semula Foto';

  @override
  String get chooseAnother => 'Pilih Lain';

  @override
  String get readyToDiscoverWhatYouFound =>
      'Sedia untuk mengenali penemuan anda?';

  @override
  String
  get forTheBestResultUseOneClearLandmarkOrDishKeepItCentredAndAvoidBlurryOrVeryDarkPhotos =>
      'Untuk hasil terbaik, gunakan satu mercu tanda atau hidangan yang jelas di tengah foto. Elakkan foto kabur atau gelap.';

  @override
  String get forBetterAccuracyKeepTheLandmarkOrFoodDishWellLitAndCentered =>
      'Untuk ketepatan lebih baik, pastikan pencahayaan baik dan subjek di tengah.';

  @override
  String
  get sampleScansWorkOfflineLiveRecognitionAndTranslationRequireAnOnlineAccount =>
      'Imbasan sampel berfungsi di luar talian. Pengecaman langsung dan terjemahan memerlukan akaun dalam talian.';

  @override
  String
  get onlyResultTextIsSavedInYourLocalHistoryThePhotoIsNotStoredByTheApp =>
      'Hanya teks hasil disimpan dalam sejarah setempat; aplikasi tidak menyimpan foto.';

  @override
  String get recognizeSendsThisPhotoToGoogleVisionThroughOurSecureService =>
      'Pengecaman menghantar foto ini ke Google Vision melalui perkhidmatan selamat kami. ';

  @override
  String get scanCameraAccessError =>
      'Kamera atau galeri tidak tersedia. Semak kebenaran dalam Tetapan.';

  @override
  String get restartTheAppToEnableTheCameraAndPhotoLibrary =>
      'Mulakan semula aplikasi untuk mengaktifkan kamera dan galeri.';

  @override
  String get scanOpenPhotoError =>
      'Foto ini tidak dapat dibuka. Cuba foto lain.';

  @override
  String get chooseAPhotoSmallerThan4Mb =>
      'Pilih foto lebih kecil daripada 4 MB.';

  @override
  String get scanRecognitionUnavailable =>
      'Pengecaman imej tidak tersedia buat sementara. Cuba lagi nanti.';

  @override
  String get recentScans => 'Imbasan Terkini';

  @override
  String get noScansYet => 'Belum ada imbasan';

  @override
  String
  get yourCompletedRecognitionResultsWillAppearHereDemoResultsStaySeparateHistoryIsCurrentlyStor =>
      'Hasil pengecaman anda akan dipaparkan di sini. Hasil demo diasingkan. Sejarah disimpan pada peranti ini.';

  @override
  String get clearHistory => 'Kosongkan sejarah';

  @override
  String get clearScanHistory => 'Kosongkan sejarah imbasan?';

  @override
  String get removeAllScanResultsSavedOnThisDeviceThisCannotBeUndone =>
      'Padam semua hasil imbasan pada peranti ini? Tindakan ini tidak boleh dibatalkan.';

  @override
  String get goToScanner => 'Pergi ke Pengimbas';

  @override
  String get tryPreparedRecognitionResults => 'Cuba hasil pengecaman sampel';

  @override
  String
  get browsePreparedLandmarkAndFoodResultsToUnderstandWhatTheFinishedRecognitionScreenWillShow =>
      'Lihat hasil mercu tanda dan makanan sampel untuk memahami paparan pengecaman.';

  @override
  String
  get thisIsAPreparedDemoResultItHasNotAnalysedYourUploadedPhotoAndIsNotAddedToScanHistory =>
      'Ini hasil demo yang disediakan. Foto anda tidak dianalisis dan hasil ini tidak ditambah ke sejarah.';

  @override
  String get noPreparedTestResultIsAvailableYet =>
      'Belum ada hasil ujian sampel.';

  @override
  String get runTestRecognition => 'Jalankan pengecaman ujian';

  @override
  String get testRecognitionUsesPreparedCatalogResultsToPreviewTheFlow =>
      'Pengecaman ujian menggunakan hasil katalog sampel untuk pratonton aliran.';

  @override
  String get viewDemoResult => 'Lihat hasil demo';

  @override
  String get viewDemoResults => 'Lihat hasil demo';

  @override
  String get exploreThisResult => 'Terokai hasil ini';

  @override
  String get detectedLabels => 'Label dikesan';

  @override
  String get referenceScanSource => 'Imbasan foto · Foto rujukan';

  @override
  String get scanTryAnotherPhoto => 'Cuba foto lain';

  @override
  String get scanAnotherPhotoHelp =>
      'Kami tidak dapat mengenal pasti mercu tanda tertentu daripada foto ini. Ambil semula foto atau pilih imej yang lebih jelas daripada galeri.';

  @override
  String get scanIdentifyLandmark => 'Imbas tempat atau hidangan';

  @override
  String get scanPhotoIntro =>
      'Ambil gambar mercu tanda Malaysia, papan tanda restoran atau hidangan tempatan, atau pilih foto daripada galeri.';

  @override
  String scanListedPlaceDescription(
    String name,
    String category,
    String address,
  ) {
    return '$name disenaraikan sebagai $category di $address. Semak penyenaraian tempat untuk maklumat lanjut.';
  }

  @override
  String scanPlaceDescriptionPending(String name) {
    return 'Maklumat lanjut tentang $name belum disahkan. Semak penyenaraian tempat sebelum melawat.';
  }

  @override
  String get scanPhotoTips => 'Petua untuk foto yang lebih jelas';

  @override
  String get scanTipLight => 'Gunakan pencahayaan yang baik';

  @override
  String get scanTipLightDetail =>
      'Pegang kamera dengan stabil dan ketik mercu tanda untuk memfokus. Elakkan gambar kabur, silau dan bayang yang gelap.';

  @override
  String get scanTipFrame => 'Rakam keseluruhan mercu tanda';

  @override
  String get scanTipFrameDetail =>
      'Undur sedikit supaya bentuk dan ciri khasnya kelihatan. Jika boleh, elakkan kenderaan dan orang ramai menghalang pandangan.';

  @override
  String get scanTipSign => 'Sertakan papan tanda yang jelas';

  @override
  String get scanTipSignDetail =>
      'Jika bangunan sukar dikenal pasti, ambil gambar pintu masuk atau papan nama supaya tulisannya dapat dibaca.';

  @override
  String get scanNeedsClue => 'Belum ada padanan yang jelas';

  @override
  String get scanRetakePhoto => 'Ambil semula foto';

  @override
  String get scanUploadAnotherPhoto => 'Muat naik foto lain';

  @override
  String get scanPhotoClues => 'Petunjuk daripada foto anda';

  @override
  String get scanAboutLandmark => 'Tentang mercu tanda ini';

  @override
  String get scanNearbyPlaces => 'Tarikan dan makanan berdekatan';

  @override
  String scanNearbyDistance(String place) {
    return 'Jarak dari $place dalam panduan ialah anggaran garis lurus.';
  }

  @override
  String scanNearbyArea(String place) {
    return 'Tempat sekitar $place';
  }

  @override
  String get scanNearbyNoLocation =>
      'Lokasi belum disahkan. Gunakan Peta untuk meneroka kawasan sekitar anda.';

  @override
  String get scanGuideDishVenues =>
      'Tempat dalam panduan perjalanan yang menyebut hidangan ini';

  @override
  String get scanDishVenuesHelp =>
      'Restoran yang sepadan dengan carian hidangan ini. Semak menu sebelum berkunjung.';

  @override
  String scanDishAreaFallback(String area) {
    return 'Memaparkan restoran di sekitar $area. Aktifkan lokasi untuk hasil berdekatan anda.';
  }

  @override
  String get scanFoodAndCafes => 'Makanan dan Kafe';

  @override
  String get scanFindAttractions => 'Cari tarikan';

  @override
  String get scanFindingNearby => 'Mencari tempat berdekatan…';

  @override
  String get scanNoNearbyListings =>
      'Tiada penyenaraian tersedia di sini. Anda juga boleh mencari dalam Peta.';

  @override
  String get scanTakeAnotherPhoto => 'Ambil foto lain';

  @override
  String get scanAreaOnly => 'Kawasan dikenal pasti';

  @override
  String get scanPlacesInArea => 'Tempat di kawasan ini';

  @override
  String get scanChooseAreaPlace =>
      'Tempat ini berada dalam kawasan yang dikenal pasti. Pilih jika anda mengenalinya, atau ambil foto lain.';

  @override
  String scanSuggestedArea(String area) {
    return 'Petunjuk kawasan: $area';
  }

  @override
  String get scanOpenMaps => 'Buka dalam Google Maps';

  @override
  String get scanWebMatchFound => 'Disokong oleh padanan imej web';

  @override
  String get scanSignClue => 'Teks dalam foto memberikan petunjuk';

  @override
  String get scanWebSource => 'Imbasan foto · Padanan web';

  @override
  String get scanSignSource => 'Imbasan foto · Petunjuk teks';

  @override
  String get scanSelectedSource => 'Imbasan foto · Pilihan anda';

  @override
  String get scanPlaceListingSource => 'Imbasan foto · Penyenaraian tempat';

  @override
  String get scanCheckingPlaceDetails => 'Menyemak butiran tempat…';

  @override
  String get scanCheckPlaceDetails => 'Semak butiran tempat';

  @override
  String get scanVisualClueSource => 'Imbasan foto · Petunjuk visual';

  @override
  String get scanHoursVaryByVenue => 'Waktu berbeza mengikut premis.';

  @override
  String get scanHoursSource => 'Semak waktu yang diterbitkan';

  @override
  String get referenceMatchFound => 'Padanan kukuh dengan foto rujukan';

  @override
  String get referenceMatchSelected => 'Pilihan anda';

  @override
  String get referenceMatchUncertain => 'Padanan memerlukan pengesahan';

  @override
  String get referencePossibleMatches => 'Padanan yang mungkin';

  @override
  String get referenceChooseSubject =>
      'Pilih subjek jika anda mengenalinya. Jika tiada padanan, cari tempat itu.';

  @override
  String visionConfidenceValue(String arg0) {
    return 'Keyakinan Vision $arg0%';
  }

  @override
  String
  get identificationUsesVisionDetectionsGuideDescriptionsComeFromTheAppSCuratedCatalog =>
      'Pengecaman menggunakan pengesanan Vision. Penerangan panduan daripada katalog pilihan aplikasi.';

  @override
  String get resultLanguage => 'Bahasa hasil';

  @override
  String get translating => 'Menterjemah…';

  @override
  String get machineTranslatedTextTheOriginalEnglishResultStaysInYourHistory =>
      'Teks terjemahan mesin. Hasil asal bahasa Inggeris kekal dalam sejarah.';

  @override
  String get translationIsUnavailableYourOriginalResultIsStillAvailable =>
      'Terjemahan tidak tersedia. Hasil asal masih tersedia.';

  @override
  String get findRestaurants => 'Cari restoran';

  @override
  String get chooseARestaurantBeforeAddingThisDishToYourTravelPlan =>
      'Pilih restoran sebelum menambah hidangan ini ke rancangan perjalanan.';

  @override
  String
  get theseActionsWillBeAvailableWhenLiveRecognitionAndTourismDetailsAreConnected =>
      'Tindakan ini tersedia apabila pengecaman langsung dan butiran pelancongan disambungkan.';

  @override
  String get availableAfterSetup => 'Tersedia selepas persediaan';

  @override
  String
  get afterLiveRecognitionIsConnectedSuccessfulScansWillBeSavedHereAutomatically =>
      'Selepas pengecaman langsung disambungkan, imbasan berjaya akan disimpan di sini.';

  @override
  String get adults => 'Dewasa';

  @override
  String get children => 'Kanak-kanak';

  @override
  String get seniors => 'Warga Emas';

  @override
  String get travelers => 'Pelancong';

  @override
  String get addTravelers => 'Tambah pelancong';

  @override
  String get addMore => 'Tambah Lagi';

  @override
  String get selectPlannedItinerary => 'Pilih Jadual Dirancang';

  @override
  String get switchBetweenYourActiveTripsAndCustomGeneratedPlans =>
      'Tukar antara perjalanan aktif dan rancangan tersuai';

  @override
  String get smartScheduleDailyStops => 'Jadual pintar dan hentian harian';

  @override
  String get autoSmartSchedulingForTouristsInMalaysia =>
      'Penjadualan pintar automatik untuk pelancong di Malaysia';

  @override
  String get smartItineraryScheduling => 'Penjadualan Perjalanan Pintar';

  @override
  String valueAdultvalue(String arg0, String arg1) {
    return '$arg0 Dewasa$arg1';
  }

  @override
  String valueChildvalue(String arg0, String arg1) {
    return '$arg0 Kanak-kanak$arg1';
  }

  @override
  String valueSeniorvalue(String arg0, String arg1) {
    return '$arg0 Warga Emas$arg1';
  }

  @override
  String valueAddedToYourPlanDraft(String arg0) {
    return '$arg0 ditambah ke draf rancangan anda!';
  }

  @override
  String valueAddedToYourDay2ScheduleDraft(String arg0) {
    return '$arg0 ditambah ke draf jadual Hari 2!';
  }

  @override
  String showingDayValuePlanForValue(String arg0, String arg1) {
    return 'Memaparkan Rancangan Hari $arg0 untuk $arg1';
  }

  @override
  String switchedToValueValueDays(String arg0, String arg1) {
    return 'Ditukar kepada $arg0 ($arg1 Hari)';
  }

  @override
  String swapToIndoorValue(String arg0) {
    return 'Tukar ke dalam bangunan: $arg0';
  }

  @override
  String rainSafeScheduleAppliedValueSwappedInForAfternoon(String arg0) {
    return 'Jadual selamat hujan digunakan: $arg0 menggantikan aktiviti petang.';
  }

  @override
  String get builtA3DayKlPlanWithFoodAndShoppingStops =>
      'Rancangan KL 3 hari dengan makanan dan membeli-belah telah dibina.';

  @override
  String get reorderedStopsToSaveAbout45MinutesOfTravelTime =>
      'Hentian disusun semula untuk menjimatkan kira-kira 45 minit perjalanan.';

  @override
  String get rainAfter3PmIndoorBackupStopsAddedAutomatically =>
      'Hujan selepas 3 petang — hentian sandaran dalam bangunan ditambah secara automatik.';

  @override
  String get dailySpendKeptWithinYourRm150300MediumBudget =>
      'Perbelanjaan harian dalam bajet sederhana RM150–300.';

  @override
  String get mapsAndItineraryCachedForUseWithoutMobileData =>
      'Peta dan jadual dicache untuk kegunaan tanpa data mudah alih.';

  @override
  String get routeOptimizedTravelTimeReducedBy45Minutes =>
      'Laluan dioptimumkan — masa perjalanan dikurangkan 45 minit.';

  @override
  String get notifications => 'Pemberitahuan';

  @override
  String
  get thisAppIsAPrototypeDesignedForAFinalYearProjectToShowcaseAutomatedRouteSchedulingAndMapVis =>
      'Aplikasi ini ialah prototaip Projek Tahun Akhir untuk mempamerkan penjadualan laluan automatik dan visualisasi peta di Malaysia.';

  @override
  String get readOurTermsOfService => 'Baca terma perkhidmatan kami';

  @override
  String
  get byUsingThisAppYouAgreeToOurTermsOfServiceNoRealPersonalDataIsCollectedOrSentToAnyServer =>
      'Dengan menggunakan aplikasi ini, anda bersetuju dengan terma perkhidmatan kami. Tiada data peribadi sebenar dikumpulkan atau dihantar ke pelayan.';

  @override
  String get enterYourCredentialsToManageYourMalaysiaTrips =>
      'Masukkan maklumat log masuk untuk mengurus perjalanan Malaysia anda.';

  @override
  String get invalidEmailOrPasswordMin6Chars =>
      'E-mel atau kata laluan tidak sah (min 6 aksara)';

  @override
  String
  get listeningForVoiceCommandsInEnglishMalayOrChineseTapBelowToSendASampleSpokenQuery =>
      'Mendengar arahan suara dalam bahasa Inggeris, Melayu atau Cina...\n\nKetik di bawah untuk menghantar soalan suara sampel.';

  @override
  String get recommend2IndoorSpotsIfItRainsNearKlccThisAfternoon =>
      'Cadangkan 2 tempat dalam bangunan jika hujan dekat KLCC petang ini.';

  @override
  String get accountCreatedSuccessfullyRedirectingToHomepage =>
      'Akaun berjaya dicipta! Menghala ke halaman utama...';

  @override
  String get pleaseCompleteAllMandatoryRegistrationFields =>
      'Sila lengkapkan semua medan pendaftaran wajib.';

  @override
  String get pleaseEnterAValidEmailAddressEGUserExampleCom =>
      'Sila masukkan alamat e-mel yang sah (cth. user@example.com).';

  @override
  String
  get passwordMustContainAtLeast8CharactersIncluding1Uppercase1Lowercase1NumberAnd1SpecialCharac =>
      'Kata laluan mesti mengandungi sekurang-kurangnya 8 aksara, termasuk 1 huruf besar, 1 huruf kecil, 1 nombor dan 1 aksara khas.';

  @override
  String get passwordAndConfirmPasswordDoNotMatchPleaseReEnter =>
      'Kata laluan dan pengesahan tidak sepadan. Sila masukkan semula.';

  @override
  String
  get thisEmailAddressHasAlreadyBeenRegisteredPleaseLogInOrUseAnotherEmailAddress =>
      'Alamat e-mel ini telah didaftarkan. Sila log masuk atau gunakan e-mel lain.';

  @override
  String
  get registrationTimedOutCheckYourEmailForAConfirmationMessageBeforeTryingAgainAsYourAccountMay =>
      'Pendaftaran tamat masa. Semak e-mel pengesahan sebelum mencuba lagi kerana akaun anda mungkin telah dicipta.';

  @override
  String get loginSuccessfulRedirectingToHomepage =>
      'Log masuk berjaya. Menghala ke halaman utama...';

  @override
  String get pleaseEnterYourEmailAddressAndPassword =>
      'Sila masukkan alamat e-mel dan kata laluan anda.';

  @override
  String get pleaseEnterAValidEmailAddress =>
      'Sila masukkan alamat e-mel yang sah.';

  @override
  String get theEmailAddressOrPasswordIsIncorrectPleaseTryAgain =>
      'Alamat e-mel atau kata laluan tidak betul. Sila cuba lagi.';

  @override
  String get authenticationServiceIsCurrentlyUnavailablePleaseTryAgainLater =>
      'Perkhidmatan pengesahan tidak tersedia. Sila cuba lagi kemudian.';

  @override
  String get theLoginRequestTimedOutPleaseCheckYourNetworkAndTryAgain =>
      'Permintaan log masuk tamat masa. Semak rangkaian dan cuba lagi.';

  @override
  String get profileUpdatedSuccessfully => 'Profil berjaya dikemas kini!';

  @override
  String get fullNameFieldCannotBeEmptyPleaseEnterYourName =>
      'Nama Penuh tidak boleh kosong. Sila masukkan nama anda.';

  @override
  String get unableToSaveProfileChangesPleaseCheckYourNetworkAndTryAgain =>
      'Tidak dapat menyimpan perubahan profil. Semak rangkaian dan cuba lagi.';

  @override
  String get tripPreferencesRecordedSuccessfullyGeneratingYourItinerary =>
      'Pilihan perjalanan berjaya direkodkan. Menjana jadual anda.';

  @override
  String get pleaseCompleteAllMandatoryTripPreferenceFields =>
      'Sila lengkapkan semua medan pilihan perjalanan wajib.';

  @override
  String get pleaseEnterOrSelectAValidDestination =>
      'Sila masukkan atau pilih destinasi yang sah.';

  @override
  String get pleaseSelectAValidNumberOfTravelDays =>
      'Sila pilih bilangan hari perjalanan yang sah.';

  @override
  String get dailyEndTimeMustBeLaterThanDailyStartTime =>
      'Waktu tamat harian mesti selepas waktu mula harian.';

  @override
  String get pleaseSelectAtLeastOneTravelInterest =>
      'Sila pilih sekurang-kurangnya satu minat perjalanan.';

  @override
  String get pleaseSelectAValidEstimatedBudgetCategory =>
      'Sila pilih kategori anggaran bajet yang sah.';

  @override
  String get theSelectedTravelModeIsNotSupportedPleaseSelectDrivingOrWalking =>
      'Cara perjalanan tidak disokong. Pilih Memandu atau Berjalan Kaki.';

  @override
  String get authenticationRequiredPleaseLogInToSaveYourItinerary =>
      'Pengesahan diperlukan. Log masuk untuk menyimpan jadual anda.';

  @override
  String get deletedOnThisDeviceCloudSyncIsPending =>
      'Dipadam pada peranti ini. Penyegerakan awan menunggu.';

  @override
  String get adminDatabaseHub => 'Hab Pangkalan Data Pentadbir';

  @override
  String get adminHubAccess => 'Akses Hab Pentadbir';

  @override
  String get adminAccessTapToLogInAsAdmin =>
      'Akses pentadbir (Ketik untuk log masuk)';

  @override
  String get loginAsAdmin => 'Log Masuk sebagai Pentadbir';

  @override
  String get loggedInAsAdministratorChingKheat =>
      'Log masuk sebagai Pentadbir (Ching Kheat)';

  @override
  String
  get theAdminDatabaseHubRequiresAdministratorPrivilegesToFetchSyncAndImportPlacesFromGoogle =>
      'Hab ini memerlukan hak pentadbir untuk mengambil, menyegerak dan mengimport tempat Google.';

  @override
  String get secretDataSeederPortal => 'Portal Pengisian Data';

  @override
  String get secretPortalToFetchSyncPlaces =>
      'Portal untuk mengambil dan menyegerak tempat';

  @override
  String get signInAsAnAdministrator => 'Log masuk sebagai pentadbir.';

  @override
  String get signInAsAnAdministratorToImportGooglePlaceIds =>
      'Log masuk sebagai pentadbir untuk mengimport ID tempat Google.';

  @override
  String get text1SelectDestinationState => '1. Pilih Negeri Destinasi';

  @override
  String get discoverNewPlaces => 'Temui tempat baharu';

  @override
  String get discoveringMorePlaces => 'Mencari lebih banyak tempat…';

  @override
  String discoverMorePlacesInValue(String arg0) {
    return 'Temui Lebih Banyak Tempat di $arg0';
  }

  @override
  String
  get discoveringNewPlacesExistingRecordsArePreservedUseUpdateSavedPlacesToRefreshTheirDetails =>
      'Mencari tempat baharu. Rekod sedia ada dikekalkan; gunakan Kemas kini tempat tersimpan untuk butiran terkini.';

  @override
  String get updateSavedPlaces => 'Kemas kini tempat tersimpan';

  @override
  String updateSavedPlacesInValue(String arg0) {
    return 'Kemas kini tempat tersimpan di $arg0';
  }

  @override
  String get updateAllSavedPlaces => 'Kemas kini semua tempat tersimpan';

  @override
  String get startANewUpdateOfAllSavedPlaces =>
      'Mulakan kemas kini baharu semua tempat tersimpan';

  @override
  String
  get refreshHoursRatingsNamesAndLocationsForAllSavedPlacesDiscoverNewPlacesBelowOnlyAddsNewIds =>
      'Kemas kini waktu, penilaian, nama dan lokasi tempat tersimpan. Carian tempat baharu di bawah hanya menambah ID baharu.';

  @override
  String
  get updatesEverySavedGooglePlaceInThisStateIncludingOpeningHoursRatingsNameAndLocationYourCate =>
      'Mengemas kini setiap tempat Google tersimpan di negeri ini, termasuk waktu operasi, penilaian, nama dan lokasi. Kategori dan pilihan dalam/luar bangunan dikekalkan.';

  @override
  String
  get usesTheFullDetailsAllowanceKeepThisPageOpenLeavingPausesTheUpdateProgressIsSavedOnThisDevi =>
      'Menggunakan kuota butiran penuh. Kekalkan halaman ini terbuka. Keluar akan menjeda kemas kini; kemajuan disimpan pada peranti. Respons berjaya tanpa waktu operasi menandakannya sebagai tidak diketahui.';

  @override
  String get pauseUpdate => 'Jeda kemas kini';

  @override
  String get resumeUpdate => 'Sambung kemas kini';

  @override
  String get pausing => 'Menjeda…';

  @override
  String get updating => 'Mengemas kini…';

  @override
  String get retryPlacesWithIssues => 'Cuba semula tempat bermasalah';

  @override
  String get review => 'Semak';

  @override
  String get needsReview => 'Perlu semakan';

  @override
  String get placesNeedingReview => 'Tempat perlu semakan';

  @override
  String get reviewSavedPlace => 'Semak tempat tersimpan';

  @override
  String get reviewStoredDataLoadLiveDetails =>
      'Semak data tersimpan / muatkan butiran langsung';

  @override
  String get incompleteImportNeedsReview =>
      'Import tidak lengkap — perlu semakan';

  @override
  String get appCategory => 'Kategori aplikasi';

  @override
  String get setting => 'Persekitaran';

  @override
  String get confirmedSetting => 'Persekitaran disahkan';

  @override
  String get confirmAndSaveReview => 'Sahkan dan simpan semakan';

  @override
  String
  get onlyAppCategoryAndSettingAreSavedExistingGoogleDetailsAreNotStored =>
      'Hanya kategori aplikasi dan persekitaran disimpan. Butiran Google sedia ada tidak disimpan.';

  @override
  String get loadRetryLiveDetails => 'Muatkan / cuba semula butiran langsung';

  @override
  String get loadLiveDetailsToSeeTheNameAndAddress =>
      'Muatkan butiran langsung untuk melihat nama dan alamat.';

  @override
  String googleTypeValue(String arg0) {
    return 'Jenis Google: $arg0';
  }

  @override
  String settingSuggestionValueConfirmUsingYourKnowledgeThisIsNotVerified(
    String arg0,
  ) {
    return 'Cadangan persekitaran: $arg0 — sahkan dengan pengetahuan anda; ini belum disahkan.';
  }

  @override
  String get howToReviewCategoriesAndSettings =>
      'Cara menyemak kategori dan persekitaran';

  @override
  String
  get openReviewOnASavedPlaceLoadLiveDetailsCheckTheSuggestionThenConfirmItsCategoryAndSettingNo =>
      'Buka Semak pada tempat tersimpan. Muatkan butiran langsung, semak cadangan, kemudian sahkan kategori dan persekitaran. Tiada perubahan pukal.';

  @override
  String get savedPlacesInspector => 'Pemeriksa Tempat Tersimpan';

  @override
  String get viewAdminSyncedPlacesInspectSavedData =>
      'Lihat tempat disegerak pentadbir dan data tersimpan';

  @override
  String get storedDatabaseInformation => 'Maklumat pangkalan data tersimpan';

  @override
  String get databaseUnavailableReconnectToCheckYourSavedPlaces =>
      'Pangkalan data tidak tersedia. Sambung semula untuk menyemak tempat tersimpan.';

  @override
  String
  get unableToReadSavedPlacesRefreshTheDatabaseListBeforeStartingAnotherImport =>
      'Tidak dapat membaca tempat tersimpan. Muat semula senarai sebelum import lain.';

  @override
  String get savedPlacesAreUnavailableTryAgainLater =>
      'Tempat tersimpan tidak tersedia. Cuba lagi kemudian.';

  @override
  String get savedPlaceIdsAndAppCategoriesGoogleDetailsWereNotStored =>
      'ID tempat dan kategori aplikasi disimpan. Butiran Google tidak disimpan.';

  @override
  String get savedGooglePlace => 'Tempat Google tersimpan';

  @override
  String placesInDatabaseValue(String arg0) {
    return 'Tempat dalam Pangkalan Data ($arg0)';
  }

  @override
  String placesInValue(String arg0) {
    return 'Tempat di $arg0';
  }

  @override
  String noPlacesStoredForValueYet(String arg0) {
    return 'Belum ada tempat disimpan untuk $arg0.';
  }

  @override
  String noSavedPlacesFoundInValue(String arg0) {
    return 'Tiada tempat tersimpan di $arg0.';
  }

  @override
  String databaseCountForValue(String arg0) {
    return 'Bilangan Pangkalan Data untuk $arg0:';
  }

  @override
  String get checkingDatabaseSchema => 'Menyemak skema pangkalan data...';

  @override
  String get readingSavedDatabase => 'Membaca pangkalan data tersimpan...';

  @override
  String refreshingTheValueDatabaseList(String arg0) {
    return 'Memuat semula senarai pangkalan data $arg0';
  }

  @override
  String valueDatabaseListRefreshed(String arg0) {
    return 'Senarai pangkalan data $arg0 dimuat semula';
  }

  @override
  String checkingSyncHistoryForValue(String arg0) {
    return 'Menyemak sejarah penyegerakan $arg0…';
  }

  @override
  String get checkingVerifiedGoogleAllowance =>
      'Menyemak kuota Google yang disahkan…';

  @override
  String get checking => 'Menyemak…';

  @override
  String get keepExistingData => 'Kekalkan data sedia ada';

  @override
  String get syncAgain => 'Segerak semula';

  @override
  String syncValueAgain(String arg0) {
    return 'Segerak $arg0 semula?';
  }

  @override
  String get syncingPlaces => 'Menyegerak tempat...';

  @override
  String get syncing => 'Menyegerak...';

  @override
  String
  lastSuccessfulSyncValueValueSyncingAgainWillUseGoogleApiQuotaYouCanKeepTheExistingDataInst(
    String arg0,
    String arg1,
  ) {
    return 'Penyegerakan terakhir berjaya: $arg0 ($arg1).\n\nPenyegerakan semula menggunakan kuota Google API. Anda boleh mengekalkan data sedia ada.';
  }

  @override
  String
  get thisStateAlreadyHasStoredPlacesButItsPreviousSyncTimeWasNotRecordedSyncingAgainWillUseGoog =>
      'Negeri ini mempunyai tempat tersimpan tetapi masa penyegerakan tidak direkodkan. Penyegerakan semula menggunakan kuota Google API.';

  @override
  String get thisStateHasNoSavedRecordsSyncingItWillUseGoogleApiQuota =>
      'Negeri ini tiada rekod tersimpan. Penyegerakan menggunakan kuota Google API.';

  @override
  String
  get olderImportsHaveNoRecordedDateCheckTheExistingPlacesBeforeSyncingAgain =>
      'Import lama tiada tarikh direkodkan. Semak tempat sedia ada sebelum menyegerak semula.';

  @override
  String
  get someOlderImportsHaveUnverifiedCountriesOrStatesTheseAreMarkedForReviewRepeatingTheFullSync =>
      'Sesetengah import lama mempunyai negara atau negeri belum disahkan. Rekod ditanda untuk semakan; penyegerakan penuh tidak akan membaikinya.';

  @override
  String get showingSavedHistoryCloudHistoryIsUnavailable =>
      'Memaparkan sejarah tersimpan; sejarah awan tidak tersedia.';

  @override
  String get timestampSavedOnThisDeviceOnly =>
      'Cap masa disimpan pada peranti ini sahaja.';

  @override
  String
  get fetchSyncIsBlockedUntilTheCurrentGoogleAllowanceIsVerifiedWithAtLeast48RequestsRemainingSa =>
      'Ambil & Segerak disekat sehingga kuota Google disahkan dengan sekurang-kurangnya 48 permintaan berbaki. ID dan jadual tersimpan kekal tersedia.';

  @override
  String get pendingSyncTapFetchAndSave =>
      'Menunggu penyegerakan — ketik Ambil dan simpan';

  @override
  String get fetchAndSaveThisPage => 'Ambil dan simpan halaman ini';

  @override
  String fetchSaveFailedValue(String arg0) {
    return 'Ambil/simpan gagal: $arg0';
  }

  @override
  String get fetching => 'Mengambil...';

  @override
  String get loadingNames => 'Memuatkan nama…';

  @override
  String get loadsUpTo20NamesFromGoogleUsingTheCurrentAllowance =>
      'Memuatkan sehingga 20 nama Google menggunakan kuota semasa.';

  @override
  String get previous20 => '20 Sebelumnya';

  @override
  String get next20 => '20 Seterusnya';

  @override
  String get importStopped => 'Import dihentikan';

  @override
  String
  get manuallyDiscoverGooglePlacesForTheSelectedStateSaveIdsAndAppCategoriesLoadCurrentDetailsWh =>
      'Cari tempat Google secara manual untuk negeri dipilih. Simpan ID dan kategori; muatkan butiran semasa apabila perlu.';

  @override
  String queryingTopPlacesInValue(String arg0) {
    return 'Mencari tempat terbaik di $arg0…';
  }

  @override
  String searchingGoogleForValue(String arg0) {
    return 'Mencari $arg0 di Google';
  }

  @override
  String clearValuePlaces(String arg0) {
    return 'Kosongkan Tempat $arg0?';
  }

  @override
  String thisWillDeleteAllCachedPlacesForValueFromTheSupabaseDatabase(
    String arg0,
  ) {
    return 'Ini akan memadam semua tempat dicache untuk $arg0 daripada pangkalan data Supabase.';
  }

  @override
  String clearingPlacesForValue(String arg0) {
    return 'Mengosongkan tempat untuk $arg0...';
  }

  @override
  String get deletingRecordsFromSupabase => 'Memadam rekod daripada Supabase';

  @override
  String allCachedPlacesForValueRemoved(String arg0) {
    return 'Semua tempat dicache untuk $arg0 dibuang';
  }

  @override
  String get errorDeletingPlaces => 'Ralat memadam tempat';

  @override
  String errorLoadingPlacesValue(String arg0) {
    return 'Ralat memuatkan tempat: $arg0';
  }

  @override
  String get batchCacheRealPhotos => 'Cache Foto Sebenar Secara Pukal';

  @override
  String get cacheTop30Photos => 'Cache 30 Foto Teratas';

  @override
  String get cachingPhotos => 'Mengcache foto…';

  @override
  String cachingRealPhotos0Value(String arg0) {
    return 'Mengcache foto sebenar (0/$arg0)…';
  }

  @override
  String cachedValueOfValueInspectedValueTarget(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return 'Dicache $arg0 daripada $arg1 diperiksa (sasaran $arg2)…';
  }

  @override
  String finishedValueRealPhotosCachedToSupabaseStorage(String arg0) {
    return 'Selesai! $arg0 foto sebenar dicache ke Supabase Storage.';
  }

  @override
  String pausedPhotoCachingCachedValuePhotos(String arg0) {
    return 'Cache foto dijeda. $arg0 foto dicache.';
  }

  @override
  String photoCachingFailedValue(String arg0) {
    return 'Cache foto gagal: $arg0';
  }

  @override
  String
  get downloadsOfficialGooglePhotosForTopPlacesAndSavesThemToSupabaseStoragePlacesAlreadyCachedA =>
      'Memuat turun foto rasmi Google untuk tempat teratas ke Supabase Storage. Tempat yang sudah dicache dilangkau untuk menjimatkan kuota API.';

  @override
  String get autoSaveTop5Highlights => 'Simpan Automatik 5 Sorotan Teratas';

  @override
  String savedValueTopHighlightsToYourList(String arg0) {
    return '$arg0 sorotan teratas disimpan dalam senarai anda!';
  }

  @override
  String get retrieve => 'Ambil';

  @override
  String get retrievedPlaces => 'Tempat Diperoleh';

  @override
  String get noPlacesRetrievedYet => 'Belum ada tempat diperoleh.';

  @override
  String get liveGooglePlacesApiActiveForMalaysia =>
      'Google Places API langsung aktif untuk Malaysia';

  @override
  String get rawJsonOutput => 'Output JSON Mentah';

  @override
  String get hideRawLogs => 'Sembunyikan Log Mentah';

  @override
  String viewRawTerminalLogsValueLines(String arg0) {
    return 'Lihat Log Terminal Mentah ($arg0 baris)';
  }

  @override
  String get selectADestinationInMalaysiaOrSimulateGpsPositions =>
      'Pilih destinasi di Malaysia atau simulasikan kedudukan GPS.';

  @override
  String get mockDeviceCoordinatesInMalaysia =>
      'Koordinat peranti simulasi di Malaysia';

  @override
  String detectedStateValue(String arg0) {
    return 'Negeri dikesan: $arg0';
  }

  @override
  String get text13StatesKl => '13 Negeri + KL';

  @override
  String get simulateGps => '📍 Simulasikan GPS';

  @override
  String get browseStates => '🗺️ Lihat Negeri';

  @override
  String get indoor2 => '🏠 Dalam bangunan';

  @override
  String get indoor3 => '🏢 Dalam bangunan';

  @override
  String get outdoor2 => '☀️ Luar bangunan';

  @override
  String get topRated => 'Penilaian tertinggi';

  @override
  String get sights => 'Tarikan';

  @override
  String get nature2 => 'Alam Semula Jadi';

  @override
  String get food2 => 'Makanan';

  @override
  String get cafes => 'Kafe';

  @override
  String get shops => 'Kedai';

  @override
  String get admin => '👑 Pentadbir';

  @override
  String get review2 => '❓ Semak';

  @override
  String indoorValue(String arg0) {
    return '🏛️ Dalam bangunan ($arg0)';
  }

  @override
  String outdoorValue(String arg0) {
    return '🏞️ Luar bangunan ($arg0)';
  }

  @override
  String valueUpdatedValueNeedReviewValueRemaining(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '$arg0 dikemas kini · $arg1 perlu semakan · $arg2 berbaki';
  }

  @override
  String get uc100FlowTestingTools => 'Alat Ujian Aliran UC100';

  @override
  String get uc200FlowTestingTools => 'Alat Ujian Aliran UC200';

  @override
  String get uc300FlowTestingTools => 'Alat Ujian Aliran UC300';

  @override
  String get quicklyTestMessagesM1M6AlternativeFlowsA1A3 =>
      'Uji mesej M1–M6 dan aliran alternatif A1–A3';

  @override
  String get quicklyTestMessagesM1M6AlternativeFlowsA1A5 =>
      'Uji mesej M1–M6 dan aliran alternatif A1–A5';

  @override
  String get quicklyTestMessagesM1M8AlternativeFlowsA1A7 =>
      'Uji mesej M1–M8 dan aliran alternatif A1–A7';

  @override
  String get fillValidCredentials => 'Isi Maklumat Log Masuk Sah';

  @override
  String get fillValidForm => 'Isi Borang Sah';

  @override
  String get testA1EmptyFields => 'Uji A1 (Medan Kosong)';

  @override
  String get testA2BadDestination => 'Uji A2 (Destinasi Tidak Sah)';

  @override
  String get testA2InvalidEmail => 'Uji A2 (E-mel Tidak Sah)';

  @override
  String get testA3InvalidDays => 'Uji A3 (Hari Tidak Sah)';

  @override
  String get testA3NoAccount => 'Uji A3 (Tiada Akaun)';

  @override
  String get testA3WeakPwd => 'Uji A3 (Kata Laluan Lemah)';

  @override
  String get testA3WrongPassword => 'Uji A3 (Kata Laluan Salah)';

  @override
  String get testA4BadTimeRange => 'Uji A4 (Julat Masa Tidak Sah)';

  @override
  String get testA4Mismatch => 'Uji A4 (Tidak Sepadan)';

  @override
  String get testA5EmailExists => 'Uji A5 (E-mel Wujud)';

  @override
  String get testA5NoInterests => 'Uji A5 (Tiada Minat)';

  @override
  String get testA7Transit => 'Uji A7 (Transit)';

  @override
  String
  get recognizeSendsThisPhotoToGoogleVisionThroughOurSecureServiceOnlyResultTextIsSavedInYourLoc =>
      'Pengecaman menghantar foto ini ke Google Vision melalui perkhidmatan selamat kami. Hanya teks hasil disimpan dalam sejarah setempat; aplikasi tidak menyimpan foto.';

  @override
  String skipPlaceValueAndContinue(String arg0) {
    return 'Langkau tempat ($arg0) dan teruskan';
  }

  @override
  String valueTopPicks(String arg0) {
    return '$arg0 Pilihan Utama';
  }

  @override
  String valueCustomSchedule(String arg0) {
    return 'Jadual Tersuai $arg0';
  }

  @override
  String valueSmartSchedule(String arg0) {
    return 'Jadual Pintar $arg0';
  }

  @override
  String valueDayValueHighlights(String arg0, String arg1) {
    return 'Sorotan Hari $arg1 di $arg0';
  }

  @override
  String valueYourScheduledTimeRemainsSaved(String arg0) {
    return '$arg0 Masa yang dijadualkan kekal tersimpan.';
  }

  @override
  String valueKmValueMinvalue(String arg0, String arg1, String arg2) {
    return '$arg0 km • $arg1 min$arg2';
  }

  @override
  String valueLastSyncedValue(String arg0, String arg1) {
    return '$arg0 — kali terakhir disegerak $arg1';
  }

  @override
  String valueSyncTimeNotRecorded(String arg0) {
    return '$arg0 — masa penyegerakan tidak direkodkan';
  }

  @override
  String valueValueSavedInValue(String arg0, String arg1, String arg2) {
    return '$arg0 $arg1 disimpan di $arg2';
  }

  @override
  String
  valueValuePlacesFoundValueSearchRequestsInThatSyncReviewTheExistingPlacesBeforeUsingMoreAp(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '$arg0\n$arg1 tempat ditemui · $arg2 permintaan carian dalam penyegerakan itu.\nSemak tempat sedia ada sebelum menggunakan lebih banyak kuota API.';
  }

  @override
  String valueValueOfValue(String arg0, String arg1, String arg2) {
    return '$arg0–$arg1 daripada $arg2';
  }

  @override
  String categoryValueLocationValueValue(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return 'Kategori: $arg0\nLokasi: ($arg1, $arg2)';
  }

  @override
  String get alreadyRanItTapToRefreshDismiss =>
      'Sudah Jalankan? Ketik untuk Muat Semula & Tutup';

  @override
  String get demoInfoTapLogInToSignInWithPreFilledTestUser =>
      'Maklumat Demo: Ketik Log Masuk untuk menggunakan pengguna ujian yang diisi.';

  @override
  String get missingReviewCountColumnInSupabase =>
      'Lajur Bilangan Ulasan Tiada dalam Supabase';

  @override
  String
  placesInValueAreCurrentlySavedWithoutReviewCountsToRankByPopularityScoreAndDisplayReviewsE(
    String arg0,
  ) {
    return 'Tempat di $arg0 disimpan tanpa bilangan ulasan. Untuk menyusun mengikut populariti dan memaparkan ulasan (cth. 12.4k), jalankan ini dalam Supabase SQL Editor kemudian ketik Ambil & Segerak semula:';
  }

  @override
  String get sqlCommandCopiedToClipboard => 'Arahan SQL disalin!';

  @override
  String get supabaseRowLevelSecurityRlsLocked =>
      'Keselamatan Peringkat Baris (RLS) Supabase Dikunci';

  @override
  String get toAllowSavingPlacesRunThis1LineCommandInYourSupabaseSqlEditor =>
      'Untuk membenarkan simpanan tempat, jalankan arahan satu baris ini dalam Supabase SQL Editor:';

  @override
  String get text8Am10Pm => '8 pagi – 10 malam';

  @override
  String get text9Am6Pm => '9 pagi – 6 petang';

  @override
  String get text9Am9Pm => '9 pagi – 9 malam';

  @override
  String estimatedForValueDaysPerPerson(String arg0) {
    return 'Anggaran untuk $arg0 hari · seorang';
  }

  @override
  String get here => 'sini';

  @override
  String get thisArea => 'kawasan ini';

  @override
  String get forecastUnavailable => 'Ramalan tidak tersedia';

  @override
  String get outdoorFriendly => 'Sesuai untuk Luar Bangunan';

  @override
  String get highRainRiskIndoorRecommended =>
      'Risiko Hujan Tinggi (Disarankan Dalam Bangunan)';

  @override
  String get scatteredShowersCarryUmbrella => 'Hujan Berselerak (Bawa Payung)';

  @override
  String get partlyCloudy => 'Separa Mendung';

  @override
  String get noAdditionalPlacesFitThisDayTryFewerDaysOrWiderDailyHours =>
      'Tiada tempat tambahan sesuai untuk hari ini. Cuba kurangkan hari atau panjangkan waktu harian.';

  @override
  String get forecastUnavailableForThisDateWeatherFilteringWasNotApplied =>
      'Ramalan tarikh ini tidak tersedia; penapisan cuaca tidak digunakan.';

  @override
  String get travelTimesAreDistanceBasedEstimates =>
      'Masa perjalanan ialah anggaran berdasarkan jarak.';

  @override
  String get transferPastDailyEnd =>
      'Perjalanan ke destinasi seterusnya dijangka tamat selepas waktu yang anda tetapkan. Tiada lawatan dijadualkan.';

  @override
  String get transferNextDay => '(+1 hari)';

  @override
  String get someOpeningHoursAreUnverifiedConfirmBeforeVisiting =>
      'Sesetengah waktu operasi belum disahkan. Sahkan sebelum melawat.';

  @override
  String
  get costsArePlanningEstimatesExcludingAccommodationAndTravelToTheFirstStop =>
      'Kos ialah anggaran perancangan, tidak termasuk penginapan dan perjalanan ke hentian pertama.';

  @override
  String get itinerarySavedSuccessfullyToYourProfile =>
      'Jadual berjaya disimpan dalam profil anda!';

  @override
  String get savedOnThisDeviceCloudSyncIsPending =>
      'Disimpan pada peranti ini. Penyegerakan awan menunggu.';

  @override
  String get unableToSaveItineraryOnThisDevicePleaseTryAgain =>
      'Tidak dapat menyimpan jadual pada peranti ini. Sila cuba lagi.';

  @override
  String get savedItineraryLoadedSuccessfully =>
      'Jadual tersimpan berjaya dimuatkan.';

  @override
  String get youHaveNoSavedTripsYetTapPlanATripToGenerateYourFirstItinerary =>
      'Anda belum mempunyai perjalanan tersimpan. Ketik \"Rancang Perjalanan\" untuk menjana jadual pertama!';

  @override
  String get unableToLoadSavedTripsPleaseTryAgain =>
      'Tidak dapat memuatkan perjalanan tersimpan. Sila cuba lagi.';

  @override
  String get savedTripCouldNotBeFound => 'Perjalanan tersimpan tidak ditemui.';

  @override
  String get allSavedPlacesUpdated => 'Semua tempat tersimpan dikemas kini.';

  @override
  String get passFinishedWithIssuesRetryToReviewFailedPlaces =>
      'Pusingan selesai dengan isu. Cuba lagi untuk menyemak tempat gagal.';

  @override
  String get pausedResumeToContinueFromTheNextPlace =>
      'Dijeda. Sambung untuk meneruskan dari tempat seterusnya.';

  @override
  String get unableToSaveProgressStopAndRetryBeforeContinuing =>
      'Tidak dapat menyimpan kemajuan. Hentikan dan cuba lagi sebelum meneruskan.';

  @override
  String get skippedByAdministratorExistingDataPreserved =>
      'Dilangkau oleh pentadbir; data sedia ada dikekalkan.';

  @override
  String skippedValueResumeToContinueUpdatingPlacesInValue(
    String arg0,
    String arg1,
  ) {
    return '$arg0 dilangkau. Sambung untuk mengemas kini tempat di $arg1.';
  }

  @override
  String googlePlaceUnavailableValueExistingDataPreserved(String arg0) {
    return 'Tempat Google tidak tersedia ($arg0); data sedia ada dikekalkan.';
  }

  @override
  String valueResumeToRetryValue(String arg0, String arg1) {
    return '$arg0 Sambung untuk mencuba semula $arg1.';
  }

  @override
  String get thisStateIsAlreadyUpdating => 'Negeri ini sedang dikemas kini.';

  @override
  String get stoppedBeforeRefreshStarted =>
      'Dihentikan sebelum kemas kini bermula.';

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
    return 'Diterima $arg0 · negeri diterima $arg1 · unik $arg2 · negeri salah $arg3 · tidak sah $arg4 · semakan kategori $arg5';
  }

  @override
  String get landmark => 'mercu tanda';

  @override
  String get dish => 'hidangan';

  @override
  String get showPassword => 'Tunjukkan kata laluan';

  @override
  String get hidePassword => 'Sembunyikan kata laluan';

  @override
  String get pleaseEnterATravelQuestionOrTapASuggestion =>
      'Sila masukkan soalan perjalanan atau ketik cadangan.';

  @override
  String get promptIsTooShortPleaseBeMoreSpecific =>
      'Soalan terlalu pendek. Sila berikan butiran lanjut.';

  @override
  String get activeSmartItinerary => 'Jadual Pintar Aktif';

  @override
  String get text3DaysPersonalizedSchedule => 'Jadual peribadi 3 hari';

  @override
  String get text5DaysCulturalSchedule => 'Jadual budaya 5 hari';

  @override
  String get text7DaysIslandSchedule => 'Jadual pulau 7 hari';

  @override
  String get heritageStreetArtRoute => 'Laluan Warisan & Seni Jalanan';

  @override
  String get beachNatureExcursion => 'Lawatan Pantai & Alam Semula Jadi';

  @override
  String get estimatedFor1DayPerPerson => 'Anggaran untuk 1 hari · seorang';

  @override
  String get scan => 'Imbas';

  @override
  String get identifyMalaysianLandmarksAndLocalDishes =>
      'Kenal pasti mercu tanda dan hidangan tempatan Malaysia';

  @override
  String get scanningPhoto => 'Mengimbas foto…';

  @override
  String get cancelRecognition => 'Batalkan pengecaman';

  @override
  String get howToTakeAGoodPhoto => 'Cara mengambil foto yang baik';

  @override
  String get frameOneDishOrLandmarkSoItsEasyToIdentify =>
      'Bingkaikan satu hidangan atau mercu tanda supaya mudah dikenal pasti.';

  @override
  String get tipFoodCategory => '01  MAKANAN';

  @override
  String get centerTheSubject => 'Pusatkan subjek';

  @override
  String get shootFromAboveAndLeaveALittleSpaceAroundTheWholePlate =>
      'Ambil gambar dari atas dan tinggalkan sedikit ruang di sekeliling pinggan.';

  @override
  String get tipLandmarkCategory => '02  MERCU TANDA';

  @override
  String get includeTheKeyFeature => 'Sertakan ciri utama';

  @override
  String get stepBackToFitTheStatueAndStepsWaitForAClearView =>
      'Undur sedikit untuk memuatkan patung dan tangga. Tunggu pandangan yang jelas.';

  @override
  String get aPlateOfNasiLemakCenteredInTheFrame =>
      'Sepinggan nasi lemak di tengah bingkai';

  @override
  String get theGoldenStatueAndStepsAtBatuCaves =>
      'Patung emas dan tangga di Batu Caves';

  @override
  String get checkTheLightAndFocus => 'Semak pencahayaan dan fokus';

  @override
  String
  get useSoftLightFromTheFrontOrSideTapTheSubjectToFocusAndHoldYourPhoneSteady =>
      'Gunakan cahaya lembut dari hadapan atau sisi. Ketik subjek untuk fokus dan pegang telefon dengan stabil.';

  @override
  String get scanHistoryPhotoPrivacy =>
      'Foto yang dipilih dihantar kepada Google untuk pengecaman. Foto dan hasilnya disimpan dalam Sejarah pada peranti ini.';

  @override
  String get planPersonalize => 'Sesuaikan pilihan perjalanan';

  @override
  String get planArrival => 'Waktu ketibaan';

  @override
  String get planDeparture => 'Waktu berlepas';

  @override
  String get planAirport => 'Pelepasan lapangan terbang · peruntukkan 3 jam';

  @override
  String get planAccommodation => 'Titik mula harian (pilihan)';

  @override
  String get planOptionalDetails => 'Butiran perjalanan pilihan';

  @override
  String get planLocalTime => 'Waktu mengikut zon waktu destinasi anda.';

  @override
  String get planSetArrival => 'Belum ditetapkan';

  @override
  String get planSetDeparture => 'Belum ditetapkan';

  @override
  String get planChooseStartingPoint => 'Pilih lokasi';

  @override
  String get planClearStartingPoint => 'Kosongkan titik mula';

  @override
  String get planTransitMinutes => 'Minit antara persinggahan';

  @override
  String get planTransitMinutesHelp =>
      'Masukkan 1–240 minit, termasuk masa berjalan kaki, menunggu dan bertukar pengangkutan.';

  @override
  String get planTransitMinutesError =>
      'Masukkan nombor bulat dari 1 hingga 240.';

  @override
  String get planUndecided => 'Belum diputuskan';

  @override
  String get planTravelers => 'Jenis pengembara';

  @override
  String get planPace => 'Rentak lawatan';

  @override
  String get planDiet => 'Pilihan makanan';

  @override
  String get planMustVisit => 'Tarikan wajib dilawati (sehingga 3)';

  @override
  String get planFromSavedPlaces => 'Dari tempat tersimpan';

  @override
  String get planSearchAttractions => 'Cari semua';

  @override
  String get applyFromSavedPlaces => 'Gunakan dari tempat tersimpan';

  @override
  String get noSavedPlacesToApply =>
      'Tiada tempat tersimpan dijumpai lagi. Tanda buku tarikan di Teroka atau simpan tempat di Imbas untuk memilihnya di sini.';

  @override
  String get savedPlacesApplied =>
      'Tempat tersimpan telah digunakan pada tarikan wajib dilawati.';

  @override
  String get selectSavedPlaces => 'Pilih Tempat Tersimpan';

  @override
  String selectSavedPlacesHelp(String count) {
    return 'Pilih sehingga $count untuk ditambah sebagai tarikan wajib dilawati.';
  }

  @override
  String applySelectedPlaces(String count) {
    return 'Gunakan pilihan ($count)';
  }

  @override
  String get placeAlreadyAdded => 'Telah ditambah';

  @override
  String matchesDestination(String destination) {
    return 'Sepadan dengan $destination';
  }

  @override
  String get planPresets => 'Pratetap pantas';

  @override
  String get planClassic => 'Peneroka kali pertama · budaya dan mercu tanda KL';

  @override
  String get planFood =>
      'Peneroka makanan Malaysia · santai dan makanan jalanan';

  @override
  String get planFamily => 'Percutian keluarga · santai dan aktiviti keluarga';

  @override
  String get planSolo => 'Solo';

  @override
  String get planCouple => 'Pasangan';

  @override
  String get planFamilyType => 'Keluarga';

  @override
  String get planFriends => 'Rakan';

  @override
  String get planSeniors => 'Warga emas';

  @override
  String get planRelaxed => 'Santai (2–3 lawatan/hari)';

  @override
  String get planBalanced => 'Seimbang (3–4 lawatan/hari)';

  @override
  String get planPacked => 'Padat (5+ lawatan/hari)';

  @override
  String get planNoRestriction => 'Tiada sekatan';

  @override
  String get planHalal => 'Mesra halal';

  @override
  String get planVegetarian => 'Vegetarian';

  @override
  String get planStreetFood => 'Peminat makanan jalanan';

  @override
  String get planRail => 'Juga sedia menggunakan MRT / LRT';

  @override
  String get planWalk => 'Juga sedia berjalan kaki';

  @override
  String get planEditPreferences => 'Edit pilihan perjalanan';

  @override
  String get planSmartFill => 'Isi pintar';

  @override
  String get planDescribeTrip => 'Terangkan perjalanan yang anda inginkan';

  @override
  String get planSuggest => 'Cadangkan pilihan';

  @override
  String get planFillNoMatch =>
      'Tiada pilihan yang disokong ditemui. Isi borang di bawah.';

  @override
  String get planFillLocal =>
      'Cadangan setempat digunakan. Semak pilihan anda di bawah.';

  @override
  String get planFillReview =>
      'Cadangan Gemini digunakan. Semak pilihan anda di bawah.';

  @override
  String get planHailing => 'Grab / E-panggilan';

  @override
  String get planSearchOnline => 'Cari dalam talian dengan Google Places';

  @override
  String get planNoPlaces => 'Tiada tempat sepadan. Cuba carian lain.';

  @override
  String get planAddManualOrigin => 'Tambah titik mula secara manual';

  @override
  String get planUseCurrentLocation => 'Gunakan lokasi semasa';

  @override
  String get planPickOnMap => 'Pilih di peta';

  @override
  String get planMapPickerHelp =>
      'Gerakkan atau ketik peta untuk meletakkan pin di hotel atau titik mula anda.';

  @override
  String get planMapPickerDefaultName => 'Titik mula dipilih';

  @override
  String get planConfirmStartingPoint => 'Sahkan titik mula';

  @override
  String get planReturnToStartingPoint =>
      'Kembali ke titik mula pada akhir hari';

  @override
  String get planReturnToStartingPointHelp =>
      'Sertakan perjalanan pulang dalam bajet harian dan peta laluan anda.';

  @override
  String planStartingPointFarWarning(String originState, String destination) {
    return 'Titik mula ini di $originState, jauh dari $destination. Pilih lokasi di $destination untuk laluan harian yang lebih tepat.';
  }

  @override
  String planStartingPointForCity(String city) {
    return 'Titik mula di $city (pilihan)';
  }

  @override
  String planChoosePlaceInState(String state) {
    return 'Sila pilih lokasi di dalam $state.';
  }

  @override
  String get travelSuggestedApps => 'Aplikasi & pilihan disyorkan';

  @override
  String get travelOpenInGoogleMaps => 'Buka laluan di Google Maps';

  @override
  String get travelAskAiTips => 'Tanya AI untuk tip laluan & kos';

  @override
  String get planSelectDestinationToSearch =>
      'Pilih destinasi dahulu untuk mencari lokasi langsung, atau pilih di peta.';

  @override
  String get planRetrySearch => 'Cuba lagi';

  @override
  String get planCurrentLocation => 'Lokasi semasa';

  @override
  String get planCurrentLocationUnavailable =>
      'Lokasi anda tidak dapat dikesan. Cuba lagi atau pilih tempat.';

  @override
  String get planManualOriginHelp =>
      'Letakkan pin di lokasi hotel anda dalam aplikasi peta. Salin latitud dan longitudnya ke sini mengikut turutan itu.';

  @override
  String get planManualOriginName => 'Nama hotel atau tempat';

  @override
  String get planManualOriginNameRequired => 'Masukkan nama hotel atau tempat.';

  @override
  String get planManualOriginCoordinates => 'Koordinat';

  @override
  String get planManualOriginInvalidCoordinates =>
      'Masukkan latitud dan longitud yang sah.';

  @override
  String get planAirportTransfer =>
      'Anggaran masa perjalanan ke lapangan terbang';

  @override
  String get planBasics => 'Asas perjalanan';

  @override
  String get planTravelPace => 'Rentak perjalanan';

  @override
  String get planHighlightsInterests => 'Tarikan dan minat';

  @override
  String get planHalalBranchNote =>
      'Pilihan makan. Nando’s Malaysia menyatakan ia diperakui JAKIM. Semak status semasa cawangan sebelum berkunjung.';

  @override
  String get planHalalDirectoryNote =>
      'Semak status pensijilan premis makanan dalam direktori JAKIM.';

  @override
  String get planVegetarianBranchNote =>
      'Pilihan makan. Restoran menerbitkan menu vegetarian dan alamatnya.';

  @override
  String get planRestaurantSource => 'Laman restoran';

  @override
  String get planVerifyHalal => 'Semak direktori JAKIM';

  @override
  String get planContinueTravelPace => 'Terus ke rentak perjalanan';

  @override
  String get planTapToProceed =>
      'Ketik di bawah untuk terus ke langkah seterusnya';

  @override
  String get planUnlockDates =>
      'Pilih tarikh perjalanan di atas untuk meneruskan';

  @override
  String get planUnlockBasics =>
      'Sahkan maklumat asas perjalanan di atas dahulu';

  @override
  String get planUnlockHours =>
      'Tetapkan waktu bersiar-siar harian yang sah di atas';

  @override
  String get planUnlockMode => 'Pilih cara pengangkutan anda di atas';

  @override
  String get planUnlockBudget => 'Pilih bajet harian di atas untuk meneruskan';

  @override
  String get planUnlockInterests =>
      'Pilih sekurang-kurangnya satu minat di atas untuk meneruskan';

  @override
  String get planContinueHours => 'Terus ke waktu harian';

  @override
  String get planContinueBudget => 'Terus ke bajet';

  @override
  String get planLogisticsHelp =>
      'Tambah waktu dan titik mula untuk membantu merancang hari anda. Semua ruangan adalah pilihan.';

  @override
  String get planContinueHighlights => 'Terus ke tarikan dan minat';

  @override
  String get planPreviousSelectionTitle => 'Rancangan Perjalanan Terdahulu';

  @override
  String planPreviousSelectionMessage(String destination) {
    return 'Anda mempunyai rancangan perjalanan yang sedang berlangsung untuk $destination. Adakah anda ingin menyambung semula atau mula semula?';
  }

  @override
  String get planContinueExisting => 'Teruskan';

  @override
  String get planStartOver => 'Mula Semula';

  @override
  String get planResetConfirmation =>
      'Tetapkan semula rancangan ini? Semua pilihan semasa anda akan dipadamkan.';

  @override
  String get planResetSuccess =>
      'Rancangan ditetapkan semula. Anda boleh mula baharu.';

  @override
  String get profileTravelPreferences => 'Keutamaan Perjalanan';

  @override
  String get profilePace => 'Rentak Perjalanan';

  @override
  String get profileModerate => 'Sederhana';

  @override
  String get profileFastPaced => 'Pantas';

  @override
  String get profileBudgetTier => 'Tahap Bajet';

  @override
  String get profileBudget => 'Jimat';

  @override
  String get profileLuxury => 'Mewah';

  @override
  String get profileDiet => 'Keperluan Pemakanan';

  @override
  String get profileNone => 'Tiada';

  @override
  String get profileHalal => 'Disahkan Halal';

  @override
  String get profileVegetarian => 'Vegetarian';

  @override
  String get profileEditPreferences => 'Sunting keutamaan perjalanan';

  @override
  String get profileEdit => 'Sunting';

  @override
  String get profilePending =>
      'Disimpan pada peranti ini. Penyegerakan awan belum selesai.';

  @override
  String get profileSaveFailed =>
      'Tidak dapat menyimpan pada peranti ini. Cuba lagi.';

  @override
  String get profileRegions => 'Negeri dan wilayah';

  @override
  String get profileRegionsVisited => 'Negeri dan Wilayah yang Dilawati';

  @override
  String get profileCoverage =>
      'Malaysia mempunyai 13 negeri dan 3 wilayah persekutuan. Liputan dikira berdasarkan lawatan yang direkodkan dengan lokasi yang disahkan.';

  @override
  String get profileNoRegions =>
      'Belum ada rekod lawatan dengan negeri atau wilayah yang disahkan.';

  @override
  String get profileFootprint => 'Jejak Perjalanan';

  @override
  String get profileNoVisits =>
      'Belum ada lawatan direkodkan untuk perjalanan tersimpan. Tandakan tempat sebagai dilawati dalam Pelan Hari Ini untuk melihatnya di sini.';

  @override
  String get profileCurrency => 'Mata Wang Pilihan';

  @override
  String get profileMyr => 'Ringgit Malaysia';

  @override
  String get profileSgd => 'Dolar Singapura';

  @override
  String get profileUsd => 'Dolar AS';

  @override
  String get profileCny => 'Yuan China';

  @override
  String get profileEur => 'Euro';

  @override
  String get profileHotlines => 'Talian Kecemasan Pelancong';

  @override
  String get profileHotlinesSubtitle => 'Nombor kecemasan di Malaysia';

  @override
  String get profilePoliceAmbulance => 'Polis dan Ambulans';

  @override
  String get profilePoliceAmbulanceInfo =>
      'Nombor kecemasan kebangsaan Malaysia.';

  @override
  String get profileMobileEmergency => 'Kecemasan Telefon Bimbit';

  @override
  String get profileMobileEmergencyInfo =>
      'Nombor kecemasan alternatif melalui telefon bimbit.';

  @override
  String get profileTouristPolice => 'Balai Polis Pelancong MaTiC';

  @override
  String get profileTouristPoliceInfo =>
      'Hubungi balai di Kuala Lumpur untuk laporan polis dan bantuan pelancong.';

  @override
  String get profileCall => 'Hubungi';

  @override
  String get profileDialerError => 'Tidak dapat membuka pendail telefon.';

  @override
  String get profileAdminSignIn =>
      'Log keluar dan log masuk dengan akaun pentadbir untuk mengakses hab.';

  @override
  String get notificationMarkAllRead => 'Tandakan semua sebagai dibaca';

  @override
  String get notificationEmptyTitle =>
      'Anda sudah mengikuti perkembangan terkini!';

  @override
  String get notificationEmptyBody =>
      'Peringatan perjalanan dan komen pada hantaran anda akan dipaparkan di sini.';

  @override
  String get notificationTripReminder =>
      'Perjalanan akan bermula tidak lama lagi';

  @override
  String get notificationCommunityComment => 'Komen baharu';

  @override
  String notificationTripMessage(
    Object title,
    Object destination,
    Object date,
  ) {
    return '$title di $destination bermula pada $date.';
  }

  @override
  String notificationCommentMessage(Object comment) {
    return 'Seseorang mengulas: “$comment”';
  }

  @override
  String get notificationViewTrip => 'Lihat perjalanan';

  @override
  String get notificationViewPost => 'Lihat hantaran';

  @override
  String get notificationUnavailable =>
      'Perjalanan atau hantaran ini tiada lagi.';

  @override
  String get offlineEditTitle => 'Simpan tanpa semakan laluan?';

  @override
  String get offlineRemovalWarning =>
      'Lokasi tempat tidak tersedia. Masa hentian yang tinggal akan dikekalkan, tetapi masa perjalanan, jarak dan waktu operasi tidak dapat disahkan. Semak laluan apabila dalam talian.';

  @override
  String get offlineSaveAnyway => 'Tetap simpan';

  @override
  String get dietaryVerificationNotice =>
      'Kesesuaian diet tidak disahkan secara automatik. Restoran yang dikenal pasti dikecualikan daripada jadual; tempat lain mungkin masih menyajikan makanan. Sila semak sebelum berkunjung.';

  @override
  String get offlineRemovalRetainsTimes =>
      'Hentian dibuang. Masa yang tinggal kekal sehingga lokasi tersedia.';

  @override
  String get savedRouteNeedsVerification =>
      'Sesetengah lokasi tempat tidak tersedia. Masa dan jarak laluan mungkin tidak terkini. Muat semula butiran tempat dan semak laluan apabila dalam talian.';

  @override
  String get offlineReorderNeedsReview =>
      'Laluan tidak tersedia. Susunan perlu disemak apabila dalam talian.';

  @override
  String get offlineReorderWarning =>
      'Slot masa sedia ada akan diberikan kepada susunan baharu. Masa perjalanan, tempoh lawatan dan waktu operasi tidak dapat disahkan. Semak laluan dan jadual apabila dalam talian.';

  @override
  String get googleRouteReviewReminder =>
      'Semak laluan dan waktu operasi sebelum perjalanan, terutamanya selepas suntingan luar talian.';

  @override
  String get todayPlan => 'Rancangan hari ini';

  @override
  String get itineraryOpenTodaysPlan => 'Buka rancangan hari ini';

  @override
  String itineraryStopCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString hentian';
  }

  @override
  String get todayPlanEndPrompt => 'Tamatkan perjalanan hari ini?';

  @override
  String get todayPlanEnd => 'Tamatkan hari ini';

  @override
  String get todayPlanTripActions => 'Tindakan perjalanan';

  @override
  String get todayPlanPause => 'Jeda perjalanan';

  @override
  String get todayPlanSkip => 'Langkau hentian';

  @override
  String get todayPlanDelay => 'Lewatkan 15 min';

  @override
  String get todayPlanUpdating => 'Mengemas kini rancangan perjalanan';

  @override
  String get todayPlanTimeline => 'Jadual perjalanan';

  @override
  String get todayPlanMarkVisited => 'Tandakan sudah dilawati';

  @override
  String get todayPlanResume => 'Sambung perjalanan';

  @override
  String get todayPlanStart => 'Mulakan perjalanan';

  @override
  String get todayPlanEnded => 'Perjalanan hari ini telah ditamatkan';

  @override
  String get todayPlanComplete => 'Perjalanan hari ini selesai';

  @override
  String get todayPlanPaused => 'Perjalanan dijeda';

  @override
  String get todayPlanCurrentStop => 'Hentian semasa';

  @override
  String get todayPlanFirstStop => 'Hentian pertama';

  @override
  String todayPlanMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String todayPlanNext(String place, String time) {
    return 'Seterusnya · $place · $time';
  }

  @override
  String todayPlanProgress(int visited, int skipped, int remaining) {
    return '$visited dilawati · $skipped dilangkau · $remaining berbaki';
  }

  @override
  String get todayPlanDirections => 'Arah perjalanan';

  @override
  String get todayPlanPlanningEstimate => 'Anggaran perancangan';

  @override
  String get todayPlanRouteEstimate => 'Anggaran laluan';

  @override
  String todayPlanTravel(int minutes) {
    return 'Perjalanan · $minutes min';
  }

  @override
  String todayPlanDirectionsTo(String place) {
    return 'Arah ke $place';
  }

  @override
  String get todayPlanVisited => 'Sudah dilawati';

  @override
  String get todayPlanSkipped => 'Dilangkau';

  @override
  String get todayPlanBackToItinerary => 'Kembali ke jadual perjalanan';

  @override
  String get todayPlanCompletedSubtitle =>
      'Semua lawatan hari ini telah selesai.';

  @override
  String get todayPlanExploring => 'Melawat';

  @override
  String get todayPlanTransit => 'Perjalanan';

  @override
  String get todayPlanReopenDay => 'Tetapkan semula kemajuan hari';

  @override
  String get todayPlanReopenPrompt =>
      'Tetapkan semula kemajuan dan mulakan semula pelan hari ini?';

  @override
  String get todayPlanReset => 'Tetapkan semula';

  @override
  String get viewRoute => 'Lihat laluan';

  @override
  String get editVisitDuration => 'Edit tempoh lawatan';

  @override
  String get openFullscreenMap => 'Buka peta skrin penuh';

  @override
  String get resumePageScrolling => 'Sambung tatal halaman';

  @override
  String get enableMapPanning => 'Aktifkan pergerakan peta';

  @override
  String get recenterRoute => 'Pusatkan semula laluan';

  @override
  String get zoomInMap => 'Zum masuk';

  @override
  String get zoomOutMap => 'Zum keluar';

  @override
  String get journeySegments => 'Segmen perjalanan';

  @override
  String journeySegmentMetrics(String duration, String distance) {
    return '$duration · $distance km';
  }

  @override
  String journeySegmentLate(int minutes) {
    return 'Lewat $minutes min';
  }

  @override
  String journeySegmentBuffer(int minutes) {
    return '+$minutes min masa lapang';
  }

  @override
  String get journeySegmentLoading => 'Memuatkan laluan…';

  @override
  String get journeySegmentUnavailable => 'Laluan tidak tersedia';

  @override
  String get journeySegmentMissingCoordinates =>
      'Laluan tidak tersedia · Koordinat tiada';

  @override
  String journeySegmentDayOffset(String time, int days) {
    return '$time (+$days hari)';
  }

  @override
  String get leaveItineraryTitle => 'Tinggalkan jadual perjalanan ini?';

  @override
  String get leaveItineraryMessage =>
      'Simpan jadual perjalanan anda, simpan sebagai draf pada peranti ini, atau buangnya.';

  @override
  String get discardItinerary => 'Buang';

  @override
  String get decideLater => 'Tentukan kemudian';

  @override
  String get draftLabel => 'Draf';

  @override
  String get discardScheduleChangesTitle => 'Buang perubahan jadual?';

  @override
  String get discardScheduleChangesMessage =>
      'Perubahan anda belum disimpan. Buang perubahan dan kembali?';

  @override
  String get draftSavedOnDevice => 'Draf disimpan pada peranti ini.';

  @override
  String get westMalaysia => 'Malaysia Barat';

  @override
  String get eastMalaysia => 'Malaysia Timur';

  @override
  String get forgotPassword => 'Lupa kata laluan?';

  @override
  String get passwordRecoveryTitle => 'Tetapkan semula kata laluan';

  @override
  String get passwordRecoveryEmailHelp =>
      'Masukkan alamat e-mel yang anda gunakan untuk log masuk.';

  @override
  String get passwordRecoverySendCode => 'Hantar kod';

  @override
  String get passwordRecoveryCodeHelp =>
      'Jika alamat e-mel ini digunakan oleh akaun, anda akan menerima kod dalam masa terdekat. Semak folder spam jika perlu.';

  @override
  String get passwordRecoveryCode => 'Kod tetapan semula';

  @override
  String get passwordRecoveryVerifyCode => 'Sahkan kod';

  @override
  String get passwordRecoveryInvalidCode =>
      'Masukkan kod tetapan semula yang sah. Jika kod telah tamat tempoh, kembali dan minta kod baharu.';

  @override
  String get passwordRecoveryExpired =>
      'Sesi tetapan semula telah tamat tempoh. Minta kod baharu.';

  @override
  String get passwordRecoveryNewPassword => 'Kata laluan baharu';

  @override
  String get passwordRecoverySave => 'Simpan kata laluan baharu';

  @override
  String get passwordRecoverySamePassword => 'Pilih kata laluan yang berbeza.';

  @override
  String get passwordRecoveryUnavailable =>
      'Tetapan semula kata laluan tidak tersedia buat masa ini. Cuba lagi sebentar nanti.';

  @override
  String get passwordRecoverySuccess =>
      'Kata laluan telah dikemas kini. Log masuk dengan kata laluan baharu.';

  @override
  String get assistantPreviewStop => 'Pratonton persinggahan';

  @override
  String get assistantTrip => 'Perjalanan';

  @override
  String get assistantDay => 'Hari atau tarikh';

  @override
  String get assistantArrival => 'Waktu tiba';

  @override
  String get assistantDeparture => 'Waktu bertolak';

  @override
  String get assistantChoose => 'Pilih';

  @override
  String get assistantConfirmStop => 'Sahkan dan simpan';

  @override
  String get assistantNoTrips =>
      'Simpan perjalanan sebelum menambah persinggahan.';

  @override
  String get assistantTripUnavailable =>
      'Perjalanan atau hari ini tidak lagi tersedia.';

  @override
  String get assistantStopConflict =>
      'Waktu ini bertindih dengan persinggahan lain. Pilih waktu atau hari lain.';

  @override
  String get assistantInvalidTimes =>
      'Waktu bertolak mesti selepas waktu tiba.';

  @override
  String get assistantSaveFailed =>
      'Persinggahan tidak dapat disimpan. Sila cuba lagi.';

  @override
  String get assistantPendingSync =>
      'Disimpan pada peranti ini · Menunggu penyegerakan';

  @override
  String get assistantSynced => 'Disegerakkan';

  @override
  String get assistantNewChat => 'Sembang baharu';

  @override
  String get assistantChatOptions => 'Pilihan sembang';

  @override
  String get assistantStarterWeather => 'Semak cuaca';

  @override
  String get assistantStarterFood => 'Cari makanan';

  @override
  String get assistantStarterTransport => 'Dapatkan arah';

  @override
  String get assistantStarterItinerary => 'Bantuan itinerari';

  @override
  String get assistantPromptWeather =>
      'Bagaimanakah cuaca di Johor Bahru hari ini?';

  @override
  String get assistantPromptFood => 'Cadangkan pilihan makanan di Malaysia.';

  @override
  String get assistantPromptTransport =>
      'Bagaimanakah cara untuk ke KL Sentral dari KLIA?';

  @override
  String get assistantPromptItinerary =>
      'Bagaimanakah cara menambah persinggahan pada itinerari saya?';

  @override
  String get assistantChooseQuestion => 'Pilih soalan';

  @override
  String get assistantGreeting =>
      'Apakah yang ingin anda tahu tentang perjalanan anda?';

  @override
  String get assistantReviewStop =>
      'Semak butiran persinggahan sebelum menyimpan.';

  @override
  String get assistantItineraryInstructions =>
      'Beritahu saya tempat yang ingin ditambah atau pilih Tambah pada pelan pada kad tempat. Dalam pratonton, pilih perjalanan, hari dan waktu lawatan, kemudian sahkan.';

  @override
  String get spotlightHeading => 'Ke manakah anda ingin meneroka?';

  @override
  String get spotlightSubtitle =>
      'Pilih satu atau lebih destinasi Malaysia untuk membina laluan anda.';

  @override
  String get spotlightChooseDestinations => 'Pilih destinasi';

  @override
  String get spotlightDismissLabel => 'Tutup sorotan destinasi';

  @override
  String get spotlightPickerSubtitle =>
      'Pilih satu destinasi untuk perjalanan tunggal, atau dua atau lebih untuk laluan berbilang bandar. Pilihan pertama anda menentukan hab permulaan.';

  @override
  String get spotlightContinueToPlanner => 'Teruskan ke perancang';

  @override
  String spotlightSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count destinasi dipilih',
      one: '1 destinasi dipilih',
      zero: 'Tiada destinasi dipilih',
    );
    return '$_temp0';
  }

  @override
  String get spotlightStartBadge => 'Mula';

  @override
  String spotlightStopOrder(int order) {
    return 'Hentian $order';
  }

  @override
  String spotlightSelectedSemantics(String place, String region) {
    return '$place, $region, dipilih';
  }

  @override
  String spotlightNotSelectedSemantics(String place, String region) {
    return '$place, $region, belum dipilih';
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
  String get spotlightRegionPenang => 'Pulau Pinang';

  @override
  String get spotlightRegionKedah => 'Kedah';

  @override
  String get spotlightRegionJohor => 'Johor';

  @override
  String get spotlightDraftConflictTitle => 'Gantikan draf semasa?';

  @override
  String spotlightDraftConflictMessage(String summary) {
    return 'Anda sudah mempunyai draf perjalanan dalam Pelan ($summary). Kekalkan draf ini atau mulakan draf baharu dengan destinasi pilihan anda?';
  }

  @override
  String get spotlightKeepCurrentDraft => 'Kekalkan draf semasa';

  @override
  String get spotlightStartNewDraft => 'Mulakan draf baharu';

  @override
  String get plannerProposedRouteTitle => 'Cadangan laluan berbilang bandar';

  @override
  String get plannerRouteAutoOrdered => 'Disusun dari hab permulaan anda';

  @override
  String get plannerEditRoute => 'Sunting laluan';

  @override
  String plannerRemoveDestinationTooltip(String destination) {
    return 'Buang $destination';
  }

  @override
  String plannerDaysAllocatedShort(int days) {
    return '${days}h';
  }

  @override
  String get plannerDurationConflictTitle =>
      'Lebih banyak destinasi daripada hari perjalanan';

  @override
  String plannerDurationConflictMessage(int hubCount, int dayCount) {
    return 'Anda memilih $hubCount destinasi untuk perjalanan $dayCount hari. Lanjutkan tarikh perjalanan atau buang satu destinasi sebelum menjana jadual.';
  }

  @override
  String get plannerExtendTripDates => 'Lanjutkan tarikh';

  @override
  String get spotlightSearchHint =>
      'Cari bandar atau negeri (cth. Ipoh, Sabah)';

  @override
  String get spotlightShuffle => 'Rawak';

  @override
  String get spotlightNoMatchingHubs => 'Tiada destinasi sepadan ditemui';

  @override
  String spotlightFeaturedSpot(String place) {
    return 'Pilihan · $place';
  }

  @override
  String get addToExistingTrip => 'Tambah ke perjalanan sedia ada';

  @override
  String get createNewTripWithPlaces =>
      'Cipta perjalanan baharu dengan tempat ini';

  @override
  String get chooseDayToAdd => 'Pilih hari untuk ditambah';

  @override
  String addedToTripDay(int day, String trip) {
    return 'Ditambah ke Hari $day dalam $trip';
  }

  @override
  String get scanPlacesAutoFilled =>
      'Destinasi & minat dipraisi daripada tempat yang diimbas.';

  @override
  String get planLeaveTitle => 'Tinggalkan perancang perjalanan?';

  @override
  String get planLeaveMessage =>
      'Anda mempunyai pilihan perjalanan yang belum disimpan. Simpan sebagai draf atau buang sebelum keluar?';

  @override
  String get planLeaveStay => 'Kekal';

  @override
  String get planLeaveKeepDraft => 'Simpan Draf & Keluar';

  @override
  String get planLeaveDiscard => 'Buang & Keluar';

  @override
  String get multiCityBestForDays => 'Terbaik untuk 4+ hari';

  @override
  String get multiCityShortTripTitle =>
      'Perjalanan singkat untuk pelbagai bandar?';

  @override
  String multiCityShortTripMessage(int days) {
    return 'Jelajah pelbagai bandar paling sesuai untuk 4+ hari. Dengan perjalanan $days hari, masa perjalanan antara bandar mungkin mengurangkan masa meneroka.';
  }

  @override
  String get multiCityChooseSingle => 'Pilih satu negeri';

  @override
  String get multiCityContinueAnyway => 'Teruskan pelbagai bandar';

  @override
  String get coverPhotoCredit => 'Kredit foto';

  @override
  String get coverChange => 'Tukar foto muka depan';

  @override
  String get coverAutomatic => 'Gunakan foto automatik';

  @override
  String get coverError =>
      'Foto gagal disimpan. Pilih JPEG, PNG atau WebP di bawah 2 MB dan cuba lagi.';

  @override
  String get coverCurrent => 'Perjalanan semasa';

  @override
  String get coverUpcoming => 'Akan datang';

  @override
  String get coverDrafts => 'Draf';

  @override
  String get coverContinue => 'Teruskan perjalanan';

  @override
  String get coverNoTrips => 'Tiada perjalanan dalam koleksi ini.';

  @override
  String get coverResume => 'Sambung perancangan';

  @override
  String get coverMemories => 'Lihat perjalanan lalu';

  @override
  String coverTripDays(int day, int total) {
    return 'Hari $day daripada $total';
  }
}
