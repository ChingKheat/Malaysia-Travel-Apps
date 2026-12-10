// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get categoryIllustration => '类别插画';

  @override
  String get profileCountry => '国家 / 地区';

  @override
  String get unscheduledSelectedPlaces => '未安排的已选景点';

  @override
  String get selectedPlacesHelp => '我们会尽量把这些景点排进行程。';

  @override
  String get profileChangePhoto => '更换照片';

  @override
  String get profilePhotoSaved => '头像已更新。';

  @override
  String get profilePhotoInvalid => '请选择小于 2 MB 的 JPEG、PNG 或 WebP 照片。';

  @override
  String get scanAddToItinerary => '添加到行程';

  @override
  String get scanAddedToPlan => '已加入规划';

  @override
  String get scanPlanPlaces => '为行程选定的地点';

  @override
  String get scanPlanOnePlace => '1 个地点';

  @override
  String get scanAddToWishlist => '加入已保存地点';

  @override
  String get scanWishlist => '愿望清单';

  @override
  String get scanWishlistAddToPlan => '加入规划';

  @override
  String get scanWishlistAddNote => '添加备注';

  @override
  String get scanWishlistNote => '你的备注';

  @override
  String get savedPlaceNoteLabel => '备注';

  @override
  String get scanWishlistNoteHint => '为什么想去这里？';

  @override
  String get scanWishlistNoteFailed => '无法保存备注，请重试。';

  @override
  String get scanWishlistNothingToPlan => '请选择有确定位置的地点加入规划。';

  @override
  String get scanWishlistOtherPlaces => '需要地点位置';

  @override
  String get scanWishlistLocationHelp => '需要准确的位置才能将此地点加入规划。';

  @override
  String get scanClearWishlist => '清空愿望清单';

  @override
  String get scanRemoveSelected => '移除所选项';

  @override
  String get scanClearAll => '清空全部';

  @override
  String get scanSelectAll => '全选';

  @override
  String get scanViewWishlist => '查看愿望清单';

  @override
  String get scanWishlistEmpty => '保存的地点会显示在这里。';

  @override
  String get scanOriginalPhoto => '原始照片';

  @override
  String get scanResult => '扫描结果';

  @override
  String get scanQuickLandmarks => '探索附近地标';

  @override
  String scanQuickLandmarksMap(String area) {
    return '$area附近的地标';
  }

  @override
  String get scanQuickLandmarksHint => '点击地点查看故事和详细信息。';

  @override
  String get scanScannedLandmark => '扫描的地标';

  @override
  String get scanMapLocation => '您的当前位置';

  @override
  String scanDistanceWalk(int minutes, String distance, String origin) {
    return '步行约 $minutes 分钟 · 距离$origin $distance';
  }

  @override
  String scanDistanceAway(String distance, String origin) {
    return '距离$origin $distance';
  }

  @override
  String get scanDistanceUnavailable => '获取位置后才能显示距离';

  @override
  String get scanMapSearchHelp => '在 Google 地图搜索更多地点';

  @override
  String get scanNoItinerary => '请先保存行程，然后选择要添加此地点的日期。';

  @override
  String get scanStopAlreadyAdded => '此地点已在当天的行程中。';

  @override
  String get scanStopLocationUnavailable => '暂时无法获取地点位置。请在地点详情加载后重试。';

  @override
  String get appLanguage => '应用语言';

  @override
  String get languageChanged => '语言已更改。';

  @override
  String get languageSessionOnly => '本次使用的语言已更改，但无法保存偏好设置。';

  @override
  String get home => '首页';

  @override
  String get explore => '探索';

  @override
  String get community => '社区';

  @override
  String get recognize => '识别';

  @override
  String get plan => '规划';

  @override
  String get ai => 'AI';

  @override
  String get back => '返回';

  @override
  String get cancel => '取消';

  @override
  String get save => '保存';

  @override
  String get delete => '删除';

  @override
  String get clear => '清除';

  @override
  String get close => '关闭';

  @override
  String get done => '完成';

  @override
  String get retry => '重试';

  @override
  String get tryAgain => '再试一次';

  @override
  String get ok => '确定';

  @override
  String get gotIt => '知道了';

  @override
  String get dismiss => '关闭';

  @override
  String get change => '更改';

  @override
  String get details => '详情';

  @override
  String get about => '简介';

  @override
  String get placeDetailsTitle => '地点详情';

  @override
  String get placeDetailsAbout => '地点简介';

  @override
  String get placeDetailsCall => '致电';

  @override
  String get placeDetailsOpenMaps => '在地图中打开';

  @override
  String get unavailable => '暂不可用';

  @override
  String get information => '信息';

  @override
  String get ready => '就绪';

  @override
  String get stop => '停止';

  @override
  String get open => '打开';

  @override
  String get all => '全部';

  @override
  String allValue(String arg0) {
    return '全部（$arg0）';
  }

  @override
  String get saveChanges => '保存更改';

  @override
  String get readMore => '展开';

  @override
  String get readLess => '收起';

  @override
  String get viewAll => '查看全部';

  @override
  String get seeAll => '查看全部';

  @override
  String get viewOnMap => '在地图上查看';

  @override
  String get openInGoogleMaps => '在 Google Maps 中打开';

  @override
  String get sharePlace => '分享地点';

  @override
  String get copyAddress => '复制地址';

  @override
  String get addressCopiedToClipboard => '地址已复制！';

  @override
  String get address => '地址';

  @override
  String get addressUnavailable => '暂无地址';

  @override
  String get descriptionUnavailable => '暂无介绍。';

  @override
  String get detailsUnavailable => '暂无详情';

  @override
  String get placeDetailsAreUnavailable => '地点详情暂不可用。';

  @override
  String get nameUnavailable => '暂无名称';

  @override
  String get phone => '电话';

  @override
  String get phoneUnavailable => '暂无电话';

  @override
  String get website => '网站';

  @override
  String get websiteUnavailable => '暂无网站';

  @override
  String get rating => '评分';

  @override
  String get ratingUnavailable => '暂无评分';

  @override
  String get reviews => '评价';

  @override
  String get reviewCountUnavailable => '暂无评价数量';

  @override
  String get openingHours => '营业时间';

  @override
  String get openingHoursUnavailableCheckBeforeVisiting => '暂无营业时间，请在到访前确认。';

  @override
  String get operatingHoursMayVaryDuringPublicHolidaysOrSpecialEvents =>
      '公共假期或特别活动期间，营业时间可能有所变动。';

  @override
  String get hoursUnverified => '营业时间未核实';

  @override
  String get photoUnavailable => '暂无照片';

  @override
  String get loadPhoto => '加载照片';

  @override
  String get retryPhoto => '重新加载照片';

  @override
  String photoValue(String arg0) {
    return '照片：$arg0';
  }

  @override
  String get source => '来源';

  @override
  String get indoor => '室内';

  @override
  String get outdoor => '室外';

  @override
  String get attraction => '景点';

  @override
  String get attractions => '景点';

  @override
  String get food => '美食';

  @override
  String get shopping => '购物';

  @override
  String get culture => '文化';

  @override
  String get nature => '自然';

  @override
  String get adventure => '探险';

  @override
  String get family => '亲子';

  @override
  String get museum => '博物馆';

  @override
  String get sight => '景观';

  @override
  String get science => '科学';

  @override
  String get nightlife => '夜生活';

  @override
  String get landmarks => '地标';

  @override
  String get nearby => '附近';

  @override
  String get popular => '热门';

  @override
  String get airConditioned => '有空调';

  @override
  String get comfortableFootwearAdvised => '建议穿舒适的鞋子';

  @override
  String get welcomeBack => '欢迎回来';

  @override
  String get selamatDatang => '欢迎！';

  @override
  String get smartTravelPlanning => '智能旅行\n规划';

  @override
  String get smartTravelPlanner => '智能旅行规划';

  @override
  String get smartTravelPlanning2 => '智能旅行规划';

  @override
  String get yourSmartTravelCompanionInMalaysia => '您在马来西亚的\n智能旅行伙伴';

  @override
  String get autoSmartScheduling => '自动智能排程';

  @override
  String get planTheBestRouteForYou => '为您规划最佳路线';

  @override
  String get realTimeUpdates => '实时更新';

  @override
  String get weatherTrafficOpeningHours => '天气、交通与营业时间';

  @override
  String get multiLanguageSupport => '多语言支持';

  @override
  String get getStarted => '开始探索';

  @override
  String get logInSignUp => '登录 / 注册';

  @override
  String get logIn => '登录';

  @override
  String get createAccount => '创建账户';

  @override
  String get registerAccount => '注册账户';

  @override
  String get logOut => '退出登录';

  @override
  String get malaysiaTravelPortal => '马来西亚旅游平台';

  @override
  String get accessAiItinerariesWeatherAlertsAndSmartRouteOptimization =>
      '使用 AI 行程、天气提醒和智能路线优化。';

  @override
  String get signInToManageYourMalaysiaTravelPlans => '登录以管理您的马来西亚旅行计划。';

  @override
  String get registerAsANewTouristToPlanYourPersonalizedTripsInMalaysia =>
      '注册账户，规划专属的马来西亚旅程。';

  @override
  String get emailAddress => '电子邮箱';

  @override
  String get password => '密码';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get fullName => '全名';

  @override
  String get fullName2 => '全名';

  @override
  String get enterYourPassword => '请输入密码';

  @override
  String get enterStrongPassword => '请输入高强度密码';

  @override
  String get reEnterPassword => '请再次输入密码';

  @override
  String get eGAliBinAhmad => '例如：Ali Bin Ahmad';

  @override
  String get eGTouristExampleCom => '例如：tourist@example.com';

  @override
  String get pleaseEnterYourEmail => '请输入电子邮箱';

  @override
  String get pleaseEnterAValidEmail => '请输入有效的电子邮箱';

  @override
  String get pleaseEnterYourPassword => '请输入密码';

  @override
  String get passwordMustBeAtLeast6Characters => '密码至少需要 6 个字符';

  @override
  String get passwordStrengthPolicyC3 => '密码强度要求（C3）：';

  @override
  String get atLeast8Characters => '至少 8 个字符';

  @override
  String get oneLowercaseLetterAZ => '一个小写字母（a-z）';

  @override
  String get oneUppercaseLetterAZ => '一个大写字母（A-Z）';

  @override
  String get oneNumber09 => '一个数字（0-9）';

  @override
  String get oneSpecialCharacter => '一个特殊字符（!@#\$%^&*）';

  @override
  String get checkYourEmail => '请查看邮箱';

  @override
  String
  get ifThisEmailCanBeRegisteredAConfirmationEmailWillBeSentOpenTheLinkInThatEmailThenReturnHere =>
      '若此邮箱可以注册，您将收到确认邮件。请打开邮件中的链接，再返回此处登录。您目前尚未登录。';

  @override
  String get loggedInAsGuestTraveler => '已作为访客登录！';

  @override
  String get successfullyLoggedOut => '已成功退出登录。';

  @override
  String get myProfile => '我的资料';

  @override
  String get noActiveProfileFound => '未找到当前用户资料。';

  @override
  String get accountSettings => '账户设置';

  @override
  String get editProfile => '编辑资料';

  @override
  String get editProfile2 => '编辑资料';

  @override
  String get changeYourFullName => '更改您的全名';

  @override
  String get areYouSureYouWantToLogOutOfYourTravelProfile => '确定要退出登录吗？';

  @override
  String get pushNotifications => '推送通知';

  @override
  String get darkMode => '深色模式';

  @override
  String get darkModeIsNotSupportedInTheDemoVersion => '演示版本暂不支持深色模式。';

  @override
  String get privacyTerms => '隐私与条款';

  @override
  String get privacyPolicyTerms => '隐私政策与条款';

  @override
  String get aboutApp => '关于应用';

  @override
  String get aboutSmartTravelPlanner => '关于智能旅行规划';

  @override
  String get tripsPlanned => '已规划行程';

  @override
  String get placesVisited => '已到访地点';

  @override
  String get traveler => '旅行者';

  @override
  String get smartTourist => '智能旅行者';

  @override
  String get exploreMalaysia => '探索马来西亚';

  @override
  String get discoverAttractionsPlaces => '发现景点与好去处';

  @override
  String get imageRecognition => '图像识别';

  @override
  String get imageRecognition2 => '图像识别';

  @override
  String get discoverMalaysiaThroughYourCamera => '通过镜头探索马来西亚';

  @override
  String get planYourTrip => '规划您的旅程';

  @override
  String get tellUsYourPreferences => '告诉我们您的偏好';

  @override
  String get tripAssistant => '旅行助手';

  @override
  String get aiHelpTranslationAndWeatherAlerts => 'AI 协助、翻译与天气提醒';

  @override
  String helloValue(String arg0) {
    return '您好，$arg0！';
  }

  @override
  String welcomeBackValue(String arg0) {
    return '欢迎回来，$arg0！';
  }

  @override
  String get whereWouldYouLikeToExploreToday => '今天想去哪里探索？';

  @override
  String get whereToNext => '下一站去哪里？';

  @override
  String get popularAttractions => '热门景点';

  @override
  String get topMustVisitDestinationsInMalaysia => '马来西亚必游目的地';

  @override
  String get browseAttractions => '浏览景点';

  @override
  String get myTrips => '我的行程';

  @override
  String get viewSavedItinerariesAndYourCurrentPlan => '查看已保存的行程与当前计划';

  @override
  String get viewItinerary => '查看行程';

  @override
  String get viewNearby => '查看附近';

  @override
  String get aiItinerary => 'AI 行程';

  @override
  String get routeOptimizer => '路线优化';

  @override
  String get weatherUpdates => '天气更新';

  @override
  String get budgetFilter => '预算筛选';

  @override
  String get multiLanguage => '多语言';

  @override
  String get offlineMode => '离线模式';

  @override
  String get itineraryLabelsReadyInEnglishMalayAndChinese => '行程标签支持英语、马来语和中文。';

  @override
  String get aTripThatFitsYou => '为您量身规划的旅程';

  @override
  String get whereAndWhenWouldYouLikeToGo => '您想何时去哪里？';

  @override
  String get chooseYourDatesDailyPaceAndFavouriteThingsToDo =>
      '选择日期、每日节奏和喜欢的活动。';

  @override
  String get destination => '目的地';

  @override
  String get travelDates => '旅行日期';

  @override
  String get selectTravelDates => '选择旅行日期';

  @override
  String get selectTravelDates2 => '选择旅行日期';

  @override
  String get selectDestination => '选择目的地';

  @override
  String get selectState => '选择州属';

  @override
  String get yourDailyPace => '您的每日节奏';

  @override
  String get dailyStartTime => '每日开始时间';

  @override
  String get dailyEndTime => '每日结束时间';

  @override
  String get selectTime => '选择时间';

  @override
  String get chooseASuggestedSchedule => '选择建议的时间安排';

  @override
  String get setAsideTimeForAttractionsMealsAndGettingAround =>
      '为景点、用餐与交通预留时间。';

  @override
  String get relaxed => '轻松';

  @override
  String get standard => '标准';

  @override
  String get full => '充实';

  @override
  String get plannedDuration => '计划时长';

  @override
  String get makeItYourKindOfTrip => '打造您的专属旅程';

  @override
  String get interests => '兴趣';

  @override
  String get pickOneOrMoreInterestsWeLlUseTheseToFindPlacesForYou =>
      '选择一项或多项兴趣，我们将为您推荐合适的地点。';

  @override
  String get chooseYourDailyBudget => '选择每日预算';

  @override
  String get dailyBudget => '每日预算';

  @override
  String get budget => '预算';

  @override
  String get low => '低';

  @override
  String get medium => '中';

  @override
  String get high => '高';

  @override
  String get underRm150 => '低于 RM150';

  @override
  String get overRm300 => '超过 RM300';

  @override
  String get perPersonIncludingMealsAttractionTicketsAndLocalTransport =>
      '每人预算，包括餐饮、景点门票与当地交通。';

  @override
  String get gettingAround => '出行方式';

  @override
  String get chooseHowYouWillTravelBetweenPlaces => '选择地点之间的出行方式。';

  @override
  String get driving => '驾车';

  @override
  String get walking => '步行';

  @override
  String get transit => '公共交通';

  @override
  String get publicTransport => '公共交通';

  @override
  String get exploreFurtherByCarOrEHailing => '驾车或乘坐网约车，探索更远的地方。';

  @override
  String get enjoyNearbyPlacesAtAWalkingPace => '以步行的节奏探索附近地点。';

  @override
  String get generateMyItinerary => '生成我的行程';

  @override
  String get generating => '正在生成…';

  @override
  String get buildingItineraryFromSavedPlaces => '正在根据已保存地点生成行程…';

  @override
  String get checkYourTripPreferences => '请检查旅行偏好';

  @override
  String get chooseADestination => '请选择目的地。';

  @override
  String get chooseYourTravelDates => '请选择旅行日期。';

  @override
  String get chooseATime => '请选择时间。';

  @override
  String get chooseAtLeastOneInterest => '请至少选择一项兴趣。';

  @override
  String get chooseADailyBudget => '请选择每日预算。';

  @override
  String get chooseATravelMode => '请选择出行方式。';

  @override
  String
  get transitPlanningIsNotAvailableYetChooseDrivingOrWalkingToGenerateYourTrip =>
      '公共交通规划暂不可用，请选择驾车或步行生成行程。';

  @override
  String get itineraryGeneratedOpeningPreview => '行程已生成，正在打开预览。';

  @override
  String get myItinerary => '我的行程';

  @override
  String yourValueItineraryIsReady(String arg0) {
    return '您的$arg0行程已准备好！';
  }

  @override
  String get saveItinerary => '保存行程';

  @override
  String get tripDetails => '行程详情';

  @override
  String get tripDetails2 => '行程详情';

  @override
  String get travelTime => '交通时间';

  @override
  String get estCost => '预计费用';

  @override
  String get estDistance => '预计距离';

  @override
  String get estVisit => '预计游览时间';

  @override
  String dayValue(String arg0) {
    return '第 $arg0 天';
  }

  @override
  String dayValueTheme(String arg0) {
    return '第 $arg0 天主题';
  }

  @override
  String get dayRoute => '当日路线';

  @override
  String get day1Plan => '第 1 天计划';

  @override
  String editDayValue(String arg0) {
    return '编辑第 $arg0 天';
  }

  @override
  String editDayValueSchedule(String arg0) {
    return '编辑第 $arg0 天行程';
  }

  @override
  String get regenerate => '重新生成';

  @override
  String get regenerateItinerary => '重新生成行程';

  @override
  String get regenerateItinerary2 => '重新生成行程？';

  @override
  String
  get yourCurrentUnsavedChangesWillBeReplacedSavedTripsWillRemainAvailable =>
      '当前未保存的更改将被替换，已保存的行程仍会保留。';

  @override
  String get completeTripPreferencesInPlanBeforeRegenerating =>
      '请先在规划页面完善旅行偏好，再重新生成。';

  @override
  String get deleteItinerary => '删除行程？';

  @override
  String areYouSureYouWantToDeleteValue(String arg0) {
    return '确定要删除“$arg0”吗？';
  }

  @override
  String get deleteOrClearItinerary => '删除或清空行程';

  @override
  String get unableToDeleteThisItinerary => '无法删除此行程。';

  @override
  String get unableToSaveItineraryChangesOnThisDevice => '无法在此设备上保存行程更改。';

  @override
  String get noItinerariesYet => '暂无行程';

  @override
  String get noActiveTripPlanned => '暂无当前旅行计划';

  @override
  String
  get youHaveNoActiveOrSavedTripsSetYourTravelPreferencesToGenerateASmartDayByDaySchedule =>
      '您还没有当前或已保存的行程，请设置旅行偏好来生成智能每日安排。';

  @override
  String get tapToPlanYourSmartSchedule => '点击规划智能行程';

  @override
  String get tapToViewScheduleDetails => '点击查看安排与详情';

  @override
  String get activeGeneratedPlan => '当前生成计划';

  @override
  String get activePlannedTrip => '当前旅行计划';

  @override
  String get activeItinerary => '当前行程';

  @override
  String get activeTripPlanCleared => '当前旅行计划已清除';

  @override
  String get clearActivePlan => '清除当前计划？';

  @override
  String
  get areYouSureYouWantToClearYourCurrentGeneratedTripAndResetToDefault =>
      '确定要清除当前生成的行程并恢复默认设置吗？';

  @override
  String get addStop => '添加地点';

  @override
  String get addStopToDaySchedule => '在当日行程中添加地点';

  @override
  String get addToPlan => '添加到计划';

  @override
  String get addToMyItinerary => '添加到我的行程';

  @override
  String get addToTravelPlan => '添加到旅行计划';

  @override
  String get addToWishlist => '添加到愿望清单';

  @override
  String get selectAnAttractionToAppendToYourDayRoute => '选择要添加到当日路线的景点';

  @override
  String get removeStop => '移除地点';

  @override
  String get swapAttraction => '替换景点';

  @override
  String get swapAttraction2 => '替换景点';

  @override
  String get dragItemsByTheHandleToReorderTapSwapToReplaceWithIndoorPlaces =>
      '拖动手柄调整顺序，点击替换以选择室内地点。';

  @override
  String get anItineraryDayMustHaveAtLeast1Stop => '每天的行程至少需要一个地点。';

  @override
  String get duplicateStopToday => '当日地点重复';

  @override
  String get inOtherDay => '已安排在其他日期';

  @override
  String get duplicateAttractionsDetectedTodayPleaseRemoveOrSwapThemToSave =>
      '当日存在重复景点，请移除或替换后保存。';

  @override
  String
  get cannotSaveThisOrderExceedsDailyHoursOpeningHoursBudgetOrWeatherConstraints =>
      '无法保存：此顺序不符合每日时长、营业时间、预算或天气限制。';

  @override
  String
  cannotSaveValueAppearsMultipleTimesTodayPleaseRemoveOrSwapTheDuplicateStop(
    String arg0,
  ) {
    return '无法保存：“$arg0”在当日重复，请移除或替换重复地点。';
  }

  @override
  String cannotSaveValueIsAlreadyScheduledOnAnotherDayOfThisItinerary(
    String arg0,
  ) {
    return '无法保存：“$arg0”已安排在此行程的其他日期。';
  }

  @override
  String get connectToRefreshGooglePlaceLocationsBeforeSavingScheduleChanges =>
      '请连接网络更新 Google 地点位置后，再保存行程更改。';

  @override
  String get stopReorderedScheduleTimesAutomaticallyAdjusted =>
      '地点顺序已调整，行程时间已自动更新。';

  @override
  String removedValueTimesUpdated(String arg0) {
    return '已移除“$arg0”，时间已更新。';
  }

  @override
  String addedValueToDayValue(String arg0, String arg1) {
    return '已将 $arg0 添加到第 $arg1 天';
  }

  @override
  String swappedValueWithValue(String arg0, String arg1) {
    return '已将“$arg0”替换为“$arg1”';
  }

  @override
  String dayValuePlanUpdatedValueStops(String arg0, String arg1) {
    return '第 $arg0 天计划已更新（$arg1 个地点）';
  }

  @override
  String replacingValueValue(String arg0, String arg1) {
    return '正在替换“$arg0”（$arg1）';
  }

  @override
  String get rainForecastedTodaySwappingToAnIndoorAttractionIsRecommended =>
      '今天预计有雨，建议替换为室内景点。';

  @override
  String get goodWeatherTodayYouCanKeepItIndoorOrSwapToAnOutdoorSight =>
      '今天天气不错！您可以保留室内活动，或换成室外景点。';

  @override
  String get scheduledTime => '计划时间';

  @override
  String get scheduledVisit => '计划游览';

  @override
  String get suggestedTime => '建议时间';

  @override
  String get indoorActivity => '室内活动';

  @override
  String get outdoorSight => '室外景点';

  @override
  String get indoorAttractionWeatherSafe => '室内景点 · 不受天气影响';

  @override
  String get outdoorSightseeing => '户外观光';

  @override
  String get rainProofBackup => '雨天备选';

  @override
  String valueDays(String arg0) {
    return '$arg0 天';
  }

  @override
  String valueDaysItinerary(String arg0) {
    return '$arg0 天行程';
  }

  @override
  String valueHoursOfSightseeingPerDay(String arg0) {
    return '每日游览 $arg0 小时';
  }

  @override
  String valueHoursValueMinutesOfSightseeingPerDay(String arg0, String arg1) {
    return '每日游览 $arg0 小时 $arg1 分钟';
  }

  @override
  String valueMin(String arg0) {
    return '$arg0 分钟';
  }

  @override
  String valueH(String arg0) {
    return '$arg0 小时';
  }

  @override
  String valueHValueMin(String arg0, String arg1) {
    return '$arg0 小时 $arg1 分钟';
  }

  @override
  String valueStopsRmValueEstimated(String arg0, String arg1) {
    return '$arg0 个地点 · 预计 RM $arg1';
  }

  @override
  String aboveRmvalueTotal(String arg0) {
    return '总计约 RM$arg0 以上';
  }

  @override
  String upToRmvalueTotal(String arg0) {
    return '总计最高约 RM$arg0';
  }

  @override
  String rmvalueRmvalueTotal(String arg0, String arg1) {
    return '总计约 RM$arg0 – RM$arg1';
  }

  @override
  String get routeMap => '路线地图';

  @override
  String get mapView => '地图视图';

  @override
  String get reCenter => '重新定位';

  @override
  String get optimizeRoute => '优化路线';

  @override
  String get optimizedOrder => '优化顺序';

  @override
  String get optimizingRoute => '正在优化路线…';

  @override
  String get calculatingRouteEstimate => '正在估算路线…';

  @override
  String get tapMapPinsToViewPlaceDetails => '点击地图标记查看地点详情';

  @override
  String get select25LocationsToDrawARoute => '选择 2–5 个地点绘制路线';

  @override
  String get mapCenteredOnYourCurrentLocation => '地图已定位到您的当前位置。';

  @override
  String get unableToOpenGoogleMaps => '无法打开 Google Maps。';

  @override
  String get unableToOpenThisLink => '无法打开此链接。';

  @override
  String
  get googleMapsIsNotConfiguredForThisPlatformYetYourSavedPlacesRemainAvailableInTheList =>
      '此平台尚未配置 Google Maps，已保存地点仍可在列表中查看。';

  @override
  String valueKmValueStops(String arg0, String arg1) {
    return '$arg0 公里 · $arg1 个地点';
  }

  @override
  String valueKmValueStops2(String arg0, String arg1) {
    return '约 $arg0 公里 · $arg1 个地点';
  }

  @override
  String valueKmAway(String arg0) {
    return '相距 $arg0 公里';
  }

  @override
  String valueMAway(String arg0) {
    return '相距 $arg0 米';
  }

  @override
  String valueKmValueMinWalk(String arg0, String arg1) {
    return '$arg0 公里 · 步行约 $arg1 分钟';
  }

  @override
  String routeEstValueKmValueMinDriving(String arg0, String arg1) {
    return '路线估计：$arg0 公里 · 驾车约 $arg1 分钟';
  }

  @override
  String get searchCityDestination => '搜索城市 / 目的地';

  @override
  String get searchAttractionsFoodCulture => '搜索景点、美食、文化…';

  @override
  String get searchResults => '搜索结果';

  @override
  String get searchInThisArea => '搜索此区域';

  @override
  String get chooseState => '选择州属';

  @override
  String get chooseAreaCity => '选择区域 / 城市';

  @override
  String get exploreNewLocation => '探索新地点';

  @override
  String get currentDestination => '当前目的地';

  @override
  String get resetSearchFilters => '重置搜索与筛选';

  @override
  String get noPlacesFound => '未找到地点';

  @override
  String get noSavedPlacesYet => '暂无已保存地点';

  @override
  String noAttractionsMatchValueTryCheckingForTyposOrSearchingABroaderTerm(
    String arg0,
  ) {
    return '没有符合“$arg0”的景点，请检查拼写或尝试更广泛的关键词。';
  }

  @override
  String get noAttractionsMatchThisFilterInThisCity => '此城市暂无符合筛选条件的景点。';

  @override
  String
  noSpotsFoundInThisCategoryNearValueTryChoosingAnotherCategoryOrSelectingANewLocation(
    String arg0,
  ) {
    return '$arg0 附近暂无此类地点，请选择其他类别或位置。';
  }

  @override
  String get unableToLoadAttractionsPleaseTryAgain => '无法加载景点，请重试。';

  @override
  String get unableToLoadDetailsRetry => '无法加载详情，请重试。';

  @override
  String get saved => '已保存';

  @override
  String get savedAttractions => '已保存景点';

  @override
  String get yourSavedPlaces => '已保存地点';

  @override
  String get saveAttraction => '保存景点';

  @override
  String get removeFromSaved => '取消保存';

  @override
  String get savedListCanHoldUpTo10Attractions => '最多可保存 10 个景点。';

  @override
  String savedValueToYourList(String arg0) {
    return '已将“$arg0”保存到列表。';
  }

  @override
  String removedValueFromSaved(String arg0) {
    return '已取消保存“$arg0”。';
  }

  @override
  String get removedFromSavedPlaces => '已取消保存地点';

  @override
  String get savedToFavoritePlaces => '已添加到收藏地点';

  @override
  String
  browseAttractionsInValueAndTapSaveToBuildYourPersonalizedTravelWishlist(
    String arg0,
  ) {
    return '浏览 $arg0 的景点，点击“保存”建立专属旅行愿望清单。';
  }

  @override
  String
  get savedPlacesCanBeViewedOnTheMapTabToSeeOptimalDrivingPathsOrVisitThePlanTabToAutomaticallyS =>
      '在地图页查看已保存地点的驾车路线，或前往规划页自动安排多日行程。';

  @override
  String topIconicSpotsInValue(String arg0) {
    return '$arg0 的标志性景点';
  }

  @override
  String get topMalaysianAttraction => '马来西亚热门景点';

  @override
  String get malaysianIconicAttraction => '马来西亚标志性景点';

  @override
  String get mustVisitHighlights => '必游亮点';

  @override
  String get travelerTipsGoodToKnow => '旅行贴士与须知';

  @override
  String get helpfulTips => '实用贴士';

  @override
  String get activityStatus => '活动状态';

  @override
  String get entry => '门票';

  @override
  String get curatedSpotsWithin5Km => '5 公里内的精选地点';

  @override
  String get text5KmRadius => '5 公里范围';

  @override
  String get exploreSpot => '探索地点';

  @override
  String get viewPlaceDetails => '查看地点详情';

  @override
  String get liveGoogleInformation => 'Google 实时信息';

  @override
  String get livePlaceDetailsUnavailable => '实时地点详情暂不可用。';

  @override
  String get showingAvailablePlaceInformation => '正在显示可用的地点信息。';

  @override
  String get googlePlacesUnavailable => 'Google Places 暂不可用';

  @override
  String get attractionDetailsMapLinkCopiedToClipboard => '景点详情与地图链接已复制！';

  @override
  String valueReviews(String arg0) {
    return '（$arg0 条评价）';
  }

  @override
  String valueReviews2(String arg0) {
    return '$arg0 条评价';
  }

  @override
  String ratingValue5(String arg0) {
    return '评分：$arg0 / 5';
  }

  @override
  String valuePlaces(String arg0) {
    return '$arg0 个地点';
  }

  @override
  String get text0Places => '0 个地点';

  @override
  String valueSpots(String arg0) {
    return '$arg0 个地点';
  }

  @override
  String valueItems(String arg0) {
    return '$arg0 项';
  }

  @override
  String valueItems2(String arg0) {
    return '$arg0 项';
  }

  @override
  String matchingValue(String arg0) {
    return '匹配“$arg0”';
  }

  @override
  String get askPlacesFoodWeatherOrPlans => '询问景点、美食、天气或计划…';

  @override
  String get sendPrompt => '发送问题';

  @override
  String get geminiIsThinking => 'Gemini 正在思考…';

  @override
  String get gemini15FlashMalaysianTravelAi => 'Gemini 1.5 Flash · 马来西亚旅行 AI';

  @override
  String get assistantResponseLanguage => '助手回复语言';

  @override
  String get selectLanguage => '选择语言';

  @override
  String assistantLanguageSetToValue(String arg0) {
    return '助手回复语言已设为 $arg0。';
  }

  @override
  String get clearChatHistory => '清除聊天记录？';

  @override
  String get thisWillResetYourConversationWithTheTravelAssistant =>
      '这将重置您与旅行助手的对话。';

  @override
  String get chatHistoryCleared => '聊天记录已清除。';

  @override
  String get resetConversation => '重置对话';

  @override
  String get voiceSearch => '语音搜索';

  @override
  String get voiceTravelAssistant => '语音旅行助手';

  @override
  String get trySpokenQuery => '尝试语音提问';

  @override
  String get isItGoingToRainInKlToday => '🌧️ 吉隆坡今天会下雨吗？';

  @override
  String get bestHalalFoodNearBukitBintang => '🍜 武吉免登附近有哪些清真美食？';

  @override
  String get culturalEtiquetteForBatuCaves => '🏛️ 参观黑风洞有哪些文化礼仪？';

  @override
  String get howToGetFromKlSentralToKlcc => '🚇 如何从 KL Sentral 前往 KLCC？';

  @override
  String get usefulMalayTravelPhrases => '🗣️ 实用马来语旅行用语';

  @override
  String get topIndoorShoppingAndMuseums => '🛍️ 推荐室内购物场所与博物馆';

  @override
  String valueRain(String arg0) {
    return '降雨概率 $arg0%';
  }

  @override
  String get scanner => '扫描';

  @override
  String get history => '历史';

  @override
  String historyValue(String arg0) {
    return '历史（$arg0）';
  }

  @override
  String get demoResults => '演示结果';

  @override
  String get discoverALandmarkOrALocalDish => '识别地标或当地美食';

  @override
  String get chooseAPhotoReviewItThenIdentifyWhatYouSee =>
      '选择照片并确认，然后识别照片中的内容。';

  @override
  String get takePhoto => '拍照';

  @override
  String get uploadFromGallery => '从相册上传';

  @override
  String get launchYourCameraToCaptureALandmarkOrFood => '打开相机拍摄地标或美食';

  @override
  String get selectAPhotoFromYourPhotoLibrary => '从相册选择照片';

  @override
  String get yourPhotoIsReady => '照片已准备好';

  @override
  String get photoPreview => '照片预览';

  @override
  String get samplePreview => '示例预览';

  @override
  String get photoPreviewUnavailable => '照片预览不可用';

  @override
  String get recognizePhoto => '识别照片';

  @override
  String get recognizingPhoto => '正在识别照片…';

  @override
  String get retakePhoto => '重新拍照';

  @override
  String get chooseAnother => '选择其他照片';

  @override
  String get readyToDiscoverWhatYouFound => '准备好探索您的发现了吗？';

  @override
  String
  get forTheBestResultUseOneClearLandmarkOrDishKeepItCentredAndAvoidBlurryOrVeryDarkPhotos =>
      '为获得最佳效果，请将一个清晰的地标或菜品放在画面中央，避免模糊或过暗的照片。';

  @override
  String get forBetterAccuracyKeepTheLandmarkOrFoodDishWellLitAndCentered =>
      '为提高准确率，请保持光线充足，并将地标或菜品置于画面中央。';

  @override
  String
  get sampleScansWorkOfflineLiveRecognitionAndTranslationRequireAnOnlineAccount =>
      '示例扫描可离线使用，实时识别与翻译需要在线账户。';

  @override
  String
  get onlyResultTextIsSavedInYourLocalHistoryThePhotoIsNotStoredByTheApp =>
      '本地历史仅保存结果文字，应用不会保存照片。';

  @override
  String get recognizeSendsThisPhotoToGoogleVisionThroughOurSecureService =>
      '识别时会通过我们的安全服务将此照片发送至 Google Vision。';

  @override
  String get scanCameraAccessError => '相机或相册不可用，请在设置中检查权限。';

  @override
  String get restartTheAppToEnableTheCameraAndPhotoLibrary => '请重启应用以启用相机与相册。';

  @override
  String get scanOpenPhotoError => '无法打开此照片，请选择其他照片。';

  @override
  String get chooseAPhotoSmallerThan4Mb => '请选择小于 4 MB 的照片。';

  @override
  String get scanRecognitionUnavailable => '图像识别暂不可用，请稍后再试。';

  @override
  String get recentScans => '最近识别';

  @override
  String get noScansYet => '暂无识别记录';

  @override
  String
  get yourCompletedRecognitionResultsWillAppearHereDemoResultsStaySeparateHistoryIsCurrentlyStor =>
      '完成的识别结果会显示在这里，演示结果单独展示。历史记录目前保存在此设备上。';

  @override
  String get clearHistory => '清除历史';

  @override
  String get clearScanHistory => '清除识别历史？';

  @override
  String get removeAllScanResultsSavedOnThisDeviceThisCannotBeUndone =>
      '删除此设备上保存的所有识别结果？此操作无法撤销。';

  @override
  String get goToScanner => '前往扫描';

  @override
  String get tryPreparedRecognitionResults => '尝试预设识别结果';

  @override
  String
  get browsePreparedLandmarkAndFoodResultsToUnderstandWhatTheFinishedRecognitionScreenWillShow =>
      '浏览预设地标和美食结果，了解识别结果的呈现方式。';

  @override
  String
  get thisIsAPreparedDemoResultItHasNotAnalysedYourUploadedPhotoAndIsNotAddedToScanHistory =>
      '这是预设演示结果，未分析您上传的照片，也不会加入识别历史。';

  @override
  String get noPreparedTestResultIsAvailableYet => '暂无预设测试结果。';

  @override
  String get runTestRecognition => '运行测试识别';

  @override
  String get testRecognitionUsesPreparedCatalogResultsToPreviewTheFlow =>
      '测试识别使用预设目录结果来演示流程。';

  @override
  String get viewDemoResult => '查看演示结果';

  @override
  String get viewDemoResults => '查看演示结果';

  @override
  String get exploreThisResult => '探索此结果';

  @override
  String get detectedLabels => '识别标签';

  @override
  String get referenceScanSource => '照片扫描 · 参考照片';

  @override
  String get scanTryAnotherPhoto => '试试另一张照片';

  @override
  String get scanAnotherPhotoHelp => '这张照片未能提供足够线索来识别具体地标。请重新拍摄，或从相册选择更清晰的图片。';

  @override
  String get scanIdentifyLandmark => '扫描地点或美食';

  @override
  String get scanPhotoIntro => '拍摄马来西亚地标、餐厅招牌或本地美食，或从相册选择照片。';

  @override
  String scanListedPlaceDescription(
    String name,
    String category,
    String address,
  ) {
    return '$name在$address被列为$category。更多信息请查看地点页面。';
  }

  @override
  String scanPlaceDescriptionPending(String name) {
    return '$name的更多信息尚未核实。到访前请查看地点页面。';
  }

  @override
  String get scanPhotoTips => '拍出更清晰照片的技巧';

  @override
  String get scanTipLight => '光线要充足';

  @override
  String get scanTipLightDetail => '拿稳相机，轻点地标对焦。避免模糊、眩光和过深的阴影。';

  @override
  String get scanTipFrame => '拍入地标全貌';

  @override
  String get scanTipFrameDetail => '后退一点，拍入轮廓和独特特征。尽量避开遮挡视线的车辆和人群。';

  @override
  String get scanTipSign => '拍入清晰可读的招牌';

  @override
  String get scanTipSignDetail => '如果建筑不容易辨认，请拍摄入口或名称牌，并确保文字清晰可读。';

  @override
  String get scanNeedsClue => '暂未找到明确匹配';

  @override
  String get scanRetakePhoto => '重新拍摄';

  @override
  String get scanUploadAnotherPhoto => '上传另一张照片';

  @override
  String get scanPhotoClues => '照片中的线索';

  @override
  String get scanAboutLandmark => '关于此地标';

  @override
  String get scanNearbyPlaces => '附近景点和美食';

  @override
  String scanNearbyDistance(String place) {
    return '指南显示的是从$place出发的直线距离估算。';
  }

  @override
  String scanNearbyArea(String place) {
    return '$place周边地点';
  }

  @override
  String get scanNearbyNoLocation => '这次扫描尚未确认地点。可使用地图探索你周边的地点。';

  @override
  String get scanGuideDishVenues => '旅行指南中提到这道菜的地点';

  @override
  String get scanDishVenuesHelp => '与这道菜相关的餐厅。到访前请先查看菜单。';

  @override
  String scanDishAreaFallback(String area) {
    return '显示$area附近的餐厅。开启定位以查看您附近的结果。';
  }

  @override
  String get scanFoodAndCafes => '美食和咖啡馆';

  @override
  String get scanFindAttractions => '查找景点';

  @override
  String get scanFindingNearby => '正在查找附近地点…';

  @override
  String get scanNoNearbyListings => '这里暂无地点列表，也可以在地图中搜索。';

  @override
  String get scanTakeAnotherPhoto => '再拍一张';

  @override
  String get scanAreaOnly => '已找到地区';

  @override
  String get scanPlacesInArea => '这个地区的地点';

  @override
  String get scanChooseAreaPlace => '这些地点位于识别到的地区。如果认出照片里的地点，可以点选，也可以再拍一张。';

  @override
  String scanSuggestedArea(String area) {
    return '地区线索：$area';
  }

  @override
  String get scanOpenMaps => '在 Google 地图中打开';

  @override
  String get scanWebMatchFound => '网页中的匹配图片支持此结果';

  @override
  String get scanSignClue => '照片中的文字提供了线索';

  @override
  String get scanWebSource => '照片扫描 · 网页匹配';

  @override
  String get scanSignSource => '照片扫描 · 文字线索';

  @override
  String get scanSelectedSource => '照片扫描 · 您的选择';

  @override
  String get scanPlaceListingSource => '照片扫描 · 地点列表';

  @override
  String get scanCheckingPlaceDetails => '正在查询地点详情…';

  @override
  String get scanCheckPlaceDetails => '查看地点详情';

  @override
  String get scanVisualClueSource => '照片扫描 · 视觉线索';

  @override
  String get scanHoursVaryByVenue => '营业时间因商家而异。';

  @override
  String get scanHoursSource => '查看公布的开放时间';

  @override
  String get referenceMatchFound => '与参考照片高度匹配';

  @override
  String get referenceMatchSelected => '您已选定';

  @override
  String get referenceMatchUncertain => '匹配结果仍需确认';

  @override
  String get referencePossibleMatches => '可能的匹配项';

  @override
  String get referenceChooseSubject => '如果认得照片中的主体，请选择对应项。若均不符合，可以搜索地点。';

  @override
  String visionConfidenceValue(String arg0) {
    return 'Vision 置信度 $arg0%';
  }

  @override
  String
  get identificationUsesVisionDetectionsGuideDescriptionsComeFromTheAppSCuratedCatalog =>
      '识别基于 Vision 检测，导览介绍来自应用的精选目录。';

  @override
  String get resultLanguage => '结果语言';

  @override
  String get translating => '正在翻译…';

  @override
  String get machineTranslatedTextTheOriginalEnglishResultStaysInYourHistory =>
      '此为机器翻译，英文原始结果仍保留在历史记录中。';

  @override
  String get translationIsUnavailableYourOriginalResultIsStillAvailable =>
      '翻译暂不可用，原始结果仍可查看。';

  @override
  String get findRestaurants => '查找餐厅';

  @override
  String get chooseARestaurantBeforeAddingThisDishToYourTravelPlan =>
      '请先选择餐厅，再将这道美食添加到旅行计划。';

  @override
  String
  get theseActionsWillBeAvailableWhenLiveRecognitionAndTourismDetailsAreConnected =>
      '连接实时识别与旅游详情后，即可使用这些操作。';

  @override
  String get availableAfterSetup => '设置完成后可用';

  @override
  String
  get afterLiveRecognitionIsConnectedSuccessfulScansWillBeSavedHereAutomatically =>
      '连接实时识别后，成功的识别结果将自动保存在这里。';

  @override
  String get adults => '成人';

  @override
  String get children => '儿童';

  @override
  String get seniors => '长者';

  @override
  String get travelers => '同行人数';

  @override
  String get addTravelers => '添加同行人员';

  @override
  String get addMore => '添加更多';

  @override
  String get selectPlannedItinerary => '选择已规划行程';

  @override
  String get switchBetweenYourActiveTripsAndCustomGeneratedPlans =>
      '切换当前行程与自定义生成计划';

  @override
  String get smartScheduleDailyStops => '智能行程与每日地点';

  @override
  String get autoSmartSchedulingForTouristsInMalaysia => '为马来西亚游客提供自动智能排程';

  @override
  String get smartItineraryScheduling => '智能行程安排';

  @override
  String valueAdultvalue(String arg0, String arg1) {
    return '$arg0 位成人$arg1';
  }

  @override
  String valueChildvalue(String arg0, String arg1) {
    return '$arg0 位儿童$arg1';
  }

  @override
  String valueSeniorvalue(String arg0, String arg1) {
    return '$arg0 位长者$arg1';
  }

  @override
  String valueAddedToYourPlanDraft(String arg0) {
    return '已将 $arg0 添加到计划草稿！';
  }

  @override
  String valueAddedToYourDay2ScheduleDraft(String arg0) {
    return '已将 $arg0 添加到第 2 天行程草稿！';
  }

  @override
  String showingDayValuePlanForValue(String arg0, String arg1) {
    return '正在显示 $arg1 的第 $arg0 天计划';
  }

  @override
  String switchedToValueValueDays(String arg0, String arg1) {
    return '已切换至 $arg0（$arg1 天）';
  }

  @override
  String swapToIndoorValue(String arg0) {
    return '替换为室内景点：$arg0';
  }

  @override
  String rainSafeScheduleAppliedValueSwappedInForAfternoon(String arg0) {
    return '已应用雨天行程：下午活动已替换为 $arg0。';
  }

  @override
  String get builtA3DayKlPlanWithFoodAndShoppingStops =>
      '已生成包含美食与购物地点的吉隆坡三日计划。';

  @override
  String get reorderedStopsToSaveAbout45MinutesOfTravelTime =>
      '已调整地点顺序，节省约 45 分钟交通时间。';

  @override
  String get rainAfter3PmIndoorBackupStopsAddedAutomatically =>
      '下午 3 点后有雨，已自动添加室内备选地点。';

  @override
  String get dailySpendKeptWithinYourRm150300MediumBudget =>
      '每日花费保持在 RM150–300 的中等预算内。';

  @override
  String get mapsAndItineraryCachedForUseWithoutMobileData =>
      '地图与行程已缓存，可在无移动数据时使用。';

  @override
  String get routeOptimizedTravelTimeReducedBy45Minutes =>
      '路线已优化，交通时间减少 45 分钟。';

  @override
  String get notifications => '通知';

  @override
  String
  get thisAppIsAPrototypeDesignedForAFinalYearProjectToShowcaseAutomatedRouteSchedulingAndMapVis =>
      '本应用是毕业设计原型，用于展示马来西亚旅行路线自动安排与地图可视化。';

  @override
  String get readOurTermsOfService => '阅读服务条款';

  @override
  String
  get byUsingThisAppYouAgreeToOurTermsOfServiceNoRealPersonalDataIsCollectedOrSentToAnyServer =>
      '使用本应用即表示您同意服务条款。不会收集真实个人数据或将其发送至服务器。';

  @override
  String get enterYourCredentialsToManageYourMalaysiaTrips =>
      '请输入登录信息，管理您的马来西亚行程。';

  @override
  String get invalidEmailOrPasswordMin6Chars => '邮箱或密码无效（至少 6 个字符）';

  @override
  String
  get listeningForVoiceCommandsInEnglishMalayOrChineseTapBelowToSendASampleSpokenQuery =>
      '正在聆听英语、马来语或中文语音指令…\n\n点击下方发送示例语音问题。';

  @override
  String get recommend2IndoorSpotsIfItRainsNearKlccThisAfternoon =>
      '如果今天下午 KLCC 附近下雨，请推荐两个室内地点。';

  @override
  String get accountCreatedSuccessfullyRedirectingToHomepage => '账户已创建！正在前往首页…';

  @override
  String get pleaseCompleteAllMandatoryRegistrationFields => '请填写所有必填注册信息。';

  @override
  String get pleaseEnterAValidEmailAddressEGUserExampleCom =>
      '请输入有效的电子邮箱（例如 user@example.com）。';

  @override
  String
  get passwordMustContainAtLeast8CharactersIncluding1Uppercase1Lowercase1NumberAnd1SpecialCharac =>
      '密码至少需要 8 个字符，包含一个大写字母、一个小写字母、一个数字和一个特殊字符。';

  @override
  String get passwordAndConfirmPasswordDoNotMatchPleaseReEnter =>
      '两次输入的密码不一致，请重新输入。';

  @override
  String
  get thisEmailAddressHasAlreadyBeenRegisteredPleaseLogInOrUseAnotherEmailAddress =>
      '此邮箱已注册，请登录或使用其他邮箱。';

  @override
  String
  get registrationTimedOutCheckYourEmailForAConfirmationMessageBeforeTryingAgainAsYourAccountMay =>
      '注册超时。账户可能已创建，请先检查确认邮件，再尝试注册。';

  @override
  String get loginSuccessfulRedirectingToHomepage => '登录成功，正在前往首页…';

  @override
  String get pleaseEnterYourEmailAddressAndPassword => '请输入邮箱和密码。';

  @override
  String get pleaseEnterAValidEmailAddress => '请输入有效的电子邮箱。';

  @override
  String get theEmailAddressOrPasswordIsIncorrectPleaseTryAgain =>
      '邮箱或密码不正确，请重试。';

  @override
  String get authenticationServiceIsCurrentlyUnavailablePleaseTryAgainLater =>
      '身份验证服务暂不可用，请稍后重试。';

  @override
  String get theLoginRequestTimedOutPleaseCheckYourNetworkAndTryAgain =>
      '登录请求超时，请检查网络后重试。';

  @override
  String get profileUpdatedSuccessfully => '资料已更新！';

  @override
  String get fullNameFieldCannotBeEmptyPleaseEnterYourName => '全名不能为空，请输入您的姓名。';

  @override
  String get unableToSaveProfileChangesPleaseCheckYourNetworkAndTryAgain =>
      '无法保存资料更改，请检查网络后重试。';

  @override
  String get tripPreferencesRecordedSuccessfullyGeneratingYourItinerary =>
      '旅行偏好已记录，正在生成行程。';

  @override
  String get pleaseCompleteAllMandatoryTripPreferenceFields => '请填写所有必填旅行偏好。';

  @override
  String get pleaseEnterOrSelectAValidDestination => '请输入或选择有效目的地。';

  @override
  String get pleaseSelectAValidNumberOfTravelDays => '请选择有效的旅行天数。';

  @override
  String get dailyEndTimeMustBeLaterThanDailyStartTime => '每日结束时间必须晚于开始时间。';

  @override
  String get pleaseSelectAtLeastOneTravelInterest => '请至少选择一项旅行兴趣。';

  @override
  String get pleaseSelectAValidEstimatedBudgetCategory => '请选择有效的预算类别。';

  @override
  String get theSelectedTravelModeIsNotSupportedPleaseSelectDrivingOrWalking =>
      '不支持所选出行方式，请选择驾车或步行。';

  @override
  String get authenticationRequiredPleaseLogInToSaveYourItinerary =>
      '请先登录，再保存行程。';

  @override
  String get deletedOnThisDeviceCloudSyncIsPending => '已从此设备删除，正在等待云端同步。';

  @override
  String get adminDatabaseHub => '管理员数据库中心';

  @override
  String get adminHubAccess => '管理员中心访问';

  @override
  String get adminAccessTapToLogInAsAdmin => '管理员入口（点击登录）';

  @override
  String get loginAsAdmin => '以管理员身份登录';

  @override
  String get loggedInAsAdministratorChingKheat => '已以管理员身份登录（Ching Kheat）';

  @override
  String
  get theAdminDatabaseHubRequiresAdministratorPrivilegesToFetchSyncAndImportPlacesFromGoogle =>
      '从 Google 获取、同步和导入地点需要管理员权限。';

  @override
  String get secretDataSeederPortal => '数据导入入口';

  @override
  String get secretPortalToFetchSyncPlaces => '获取与同步地点的入口';

  @override
  String get signInAsAnAdministrator => '请以管理员身份登录。';

  @override
  String get signInAsAnAdministratorToImportGooglePlaceIds =>
      '请以管理员身份登录以导入 Google 地点 ID。';

  @override
  String get text1SelectDestinationState => '1. 选择目的地州属';

  @override
  String get discoverNewPlaces => '发现新地点';

  @override
  String get discoveringMorePlaces => '正在发现更多地点…';

  @override
  String discoverMorePlacesInValue(String arg0) {
    return '发现 $arg0 的更多地点';
  }

  @override
  String
  get discoveringNewPlacesExistingRecordsArePreservedUseUpdateSavedPlacesToRefreshTheirDetails =>
      '正在发现新地点。现有记录会保留；请使用“更新已保存地点”刷新详情。';

  @override
  String get updateSavedPlaces => '更新已保存地点';

  @override
  String updateSavedPlacesInValue(String arg0) {
    return '更新 $arg0 的已保存地点';
  }

  @override
  String get updateAllSavedPlaces => '更新全部已保存地点';

  @override
  String get startANewUpdateOfAllSavedPlaces => '重新更新全部已保存地点';

  @override
  String
  get refreshHoursRatingsNamesAndLocationsForAllSavedPlacesDiscoverNewPlacesBelowOnlyAddsNewIds =>
      '刷新所有已保存地点的营业时间、评分、名称与位置。下方“发现新地点”仅添加新的 ID。';

  @override
  String
  get updatesEverySavedGooglePlaceInThisStateIncludingOpeningHoursRatingsNameAndLocationYourCate =>
      '更新此州属内所有已保存 Google 地点的营业时间、评分、名称与位置。类别及室内外设置保持不变。';

  @override
  String
  get usesTheFullDetailsAllowanceKeepThisPageOpenLeavingPausesTheUpdateProgressIsSavedOnThisDevi =>
      '使用完整详情配额。请保持此页面打开；离开将暂停更新，进度保存在此设备上。若成功响应未含营业时间，将标记为未知。';

  @override
  String get pauseUpdate => '暂停更新';

  @override
  String get resumeUpdate => '继续更新';

  @override
  String get pausing => '正在暂停…';

  @override
  String get updating => '正在更新…';

  @override
  String get retryPlacesWithIssues => '重试有问题的地点';

  @override
  String get review => '审核';

  @override
  String get needsReview => '需要审核';

  @override
  String get placesNeedingReview => '待审核地点';

  @override
  String get reviewSavedPlace => '审核已保存地点';

  @override
  String get reviewStoredDataLoadLiveDetails => '查看已存数据 / 加载实时详情';

  @override
  String get incompleteImportNeedsReview => '导入不完整，需要审核';

  @override
  String get appCategory => '应用类别';

  @override
  String get setting => '场所环境';

  @override
  String get confirmedSetting => '已确认环境';

  @override
  String get confirmAndSaveReview => '确认并保存审核';

  @override
  String
  get onlyAppCategoryAndSettingAreSavedExistingGoogleDetailsAreNotStored =>
      '仅保存应用类别与场所环境，不存储现有 Google 详情。';

  @override
  String get loadRetryLiveDetails => '加载 / 重试实时详情';

  @override
  String get loadLiveDetailsToSeeTheNameAndAddress => '加载实时详情以查看名称和地址。';

  @override
  String googleTypeValue(String arg0) {
    return 'Google 类型：$arg0';
  }

  @override
  String settingSuggestionValueConfirmUsingYourKnowledgeThisIsNotVerified(
    String arg0,
  ) {
    return '环境建议：$arg0，请根据实际情况确认，此建议尚未核实。';
  }

  @override
  String get howToReviewCategoriesAndSettings => '如何审核类别与环境';

  @override
  String
  get openReviewOnASavedPlaceLoadLiveDetailsCheckTheSuggestionThenConfirmItsCategoryAndSettingNo =>
      '打开已保存地点的审核页，加载实时详情，检查建议并确认类别与环境。不会进行批量更改。';

  @override
  String get savedPlacesInspector => '已保存地点查看器';

  @override
  String get viewAdminSyncedPlacesInspectSavedData => '查看管理员同步的地点与已存数据';

  @override
  String get storedDatabaseInformation => '数据库已存信息';

  @override
  String get databaseUnavailableReconnectToCheckYourSavedPlaces =>
      '数据库暂不可用，请重新连接以查看已保存地点。';

  @override
  String
  get unableToReadSavedPlacesRefreshTheDatabaseListBeforeStartingAnotherImport =>
      '无法读取已保存地点，请先刷新数据库列表，再开始新的导入。';

  @override
  String get savedPlacesAreUnavailableTryAgainLater => '已保存地点暂不可用，请稍后重试。';

  @override
  String get savedPlaceIdsAndAppCategoriesGoogleDetailsWereNotStored =>
      '已保存地点 ID 与应用类别，未存储 Google 详情。';

  @override
  String get savedGooglePlace => '已保存的 Google 地点';

  @override
  String placesInDatabaseValue(String arg0) {
    return '数据库地点（$arg0）';
  }

  @override
  String placesInValue(String arg0) {
    return '$arg0 的地点';
  }

  @override
  String noPlacesStoredForValueYet(String arg0) {
    return '尚未保存 $arg0 的地点。';
  }

  @override
  String noSavedPlacesFoundInValue(String arg0) {
    return '未找到 $arg0 的已保存地点。';
  }

  @override
  String databaseCountForValue(String arg0) {
    return '$arg0 的数据库数量：';
  }

  @override
  String get checkingDatabaseSchema => '正在检查数据库结构…';

  @override
  String get readingSavedDatabase => '正在读取已存数据库…';

  @override
  String refreshingTheValueDatabaseList(String arg0) {
    return '正在刷新 $arg0 的数据库列表';
  }

  @override
  String valueDatabaseListRefreshed(String arg0) {
    return '已刷新 $arg0 的数据库列表';
  }

  @override
  String checkingSyncHistoryForValue(String arg0) {
    return '正在检查 $arg0 的同步历史…';
  }

  @override
  String get checkingVerifiedGoogleAllowance => '正在检查已核实的 Google 配额…';

  @override
  String get checking => '正在检查…';

  @override
  String get keepExistingData => '保留现有数据';

  @override
  String get syncAgain => '再次同步';

  @override
  String syncValueAgain(String arg0) {
    return '再次同步 $arg0？';
  }

  @override
  String get syncingPlaces => '正在同步地点…';

  @override
  String get syncing => '正在同步…';

  @override
  String
  lastSuccessfulSyncValueValueSyncingAgainWillUseGoogleApiQuotaYouCanKeepTheExistingDataInst(
    String arg0,
    String arg1,
  ) {
    return '上次成功同步：$arg0（$arg1）。\n\n再次同步会消耗 Google API 配额，您也可以保留现有数据。';
  }

  @override
  String
  get thisStateAlreadyHasStoredPlacesButItsPreviousSyncTimeWasNotRecordedSyncingAgainWillUseGoog =>
      '此州属已有保存地点，但未记录上次同步时间。再次同步会消耗 Google API 配额。';

  @override
  String get thisStateHasNoSavedRecordsSyncingItWillUseGoogleApiQuota =>
      '此州属暂无保存记录，同步会消耗 Google API 配额。';

  @override
  String
  get olderImportsHaveNoRecordedDateCheckTheExistingPlacesBeforeSyncingAgain =>
      '旧导入记录没有日期，请在再次同步前检查现有地点。';

  @override
  String
  get someOlderImportsHaveUnverifiedCountriesOrStatesTheseAreMarkedForReviewRepeatingTheFullSync =>
      '部分旧导入记录的国家或州属未经核实，已标记待审核；重复完整同步无法修复它们。';

  @override
  String get showingSavedHistoryCloudHistoryIsUnavailable =>
      '正在显示已存历史，云端历史暂不可用。';

  @override
  String get timestampSavedOnThisDeviceOnly => '时间戳仅保存在此设备上。';

  @override
  String
  get fetchSyncIsBlockedUntilTheCurrentGoogleAllowanceIsVerifiedWithAtLeast48RequestsRemainingSa =>
      '需确认 Google 配额至少剩余 48 次请求，才能获取与同步。已保存的 ID 与行程仍可使用。';

  @override
  String get pendingSyncTapFetchAndSave => '等待同步，点击获取并保存';

  @override
  String get fetchAndSaveThisPage => '获取并保存此页';

  @override
  String fetchSaveFailedValue(String arg0) {
    return '获取或保存失败：$arg0';
  }

  @override
  String get fetching => '正在获取…';

  @override
  String get loadingNames => '正在加载名称…';

  @override
  String get loadsUpTo20NamesFromGoogleUsingTheCurrentAllowance =>
      '使用当前配额从 Google 加载最多 20 个名称。';

  @override
  String get previous20 => '前 20 个';

  @override
  String get next20 => '后 20 个';

  @override
  String get importStopped => '导入已停止';

  @override
  String
  get manuallyDiscoverGooglePlacesForTheSelectedStateSaveIdsAndAppCategoriesLoadCurrentDetailsWh =>
      '手动发现所选州属的 Google 地点，保存 ID 与应用类别，需要时加载最新详情。';

  @override
  String queryingTopPlacesInValue(String arg0) {
    return '正在查询 $arg0 的热门地点…';
  }

  @override
  String searchingGoogleForValue(String arg0) {
    return '正在通过 Google 搜索 $arg0';
  }

  @override
  String clearValuePlaces(String arg0) {
    return '清空 $arg0 的地点？';
  }

  @override
  String thisWillDeleteAllCachedPlacesForValueFromTheSupabaseDatabase(
    String arg0,
  ) {
    return '这将从 Supabase 数据库删除 $arg0 的所有缓存地点。';
  }

  @override
  String clearingPlacesForValue(String arg0) {
    return '正在清空 $arg0 的地点…';
  }

  @override
  String get deletingRecordsFromSupabase => '正在从 Supabase 删除记录';

  @override
  String allCachedPlacesForValueRemoved(String arg0) {
    return '已删除 $arg0 的全部缓存地点';
  }

  @override
  String get errorDeletingPlaces => '删除地点时出错';

  @override
  String errorLoadingPlacesValue(String arg0) {
    return '加载地点时出错：$arg0';
  }

  @override
  String get batchCacheRealPhotos => '批量缓存真实照片';

  @override
  String get cacheTop30Photos => '缓存前 30 张照片';

  @override
  String get cachingPhotos => '正在缓存照片…';

  @override
  String cachingRealPhotos0Value(String arg0) {
    return '正在缓存真实照片（0/$arg0）…';
  }

  @override
  String cachedValueOfValueInspectedValueTarget(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '已检查 $arg1 个并缓存 $arg0 个（目标 $arg2）…';
  }

  @override
  String finishedValueRealPhotosCachedToSupabaseStorage(String arg0) {
    return '完成！已将 $arg0 张真实照片缓存至 Supabase Storage。';
  }

  @override
  String pausedPhotoCachingCachedValuePhotos(String arg0) {
    return '照片缓存已暂停，已缓存 $arg0 张照片。';
  }

  @override
  String photoCachingFailedValue(String arg0) {
    return '照片缓存失败：$arg0';
  }

  @override
  String
  get downloadsOfficialGooglePhotosForTopPlacesAndSavesThemToSupabaseStoragePlacesAlreadyCachedA =>
      '下载热门地点的官方 Google 照片并保存至 Supabase Storage。已缓存地点会自动跳过，以节省 API 配额。';

  @override
  String get autoSaveTop5Highlights => '自动保存前 5 个精选地点';

  @override
  String savedValueTopHighlightsToYourList(String arg0) {
    return '已将 $arg0 个精选地点保存到列表！';
  }

  @override
  String get retrieve => '获取';

  @override
  String get retrievedPlaces => '已获取地点';

  @override
  String get noPlacesRetrievedYet => '尚未获取地点。';

  @override
  String get liveGooglePlacesApiActiveForMalaysia =>
      '马来西亚 Google Places API 已启用';

  @override
  String get rawJsonOutput => '原始 JSON 输出';

  @override
  String get hideRawLogs => '隐藏原始日志';

  @override
  String viewRawTerminalLogsValueLines(String arg0) {
    return '查看原始终端日志（$arg0 行）';
  }

  @override
  String get selectADestinationInMalaysiaOrSimulateGpsPositions =>
      '选择马来西亚目的地或模拟 GPS 位置。';

  @override
  String get mockDeviceCoordinatesInMalaysia => '马来西亚模拟设备坐标';

  @override
  String detectedStateValue(String arg0) {
    return '检测到州属：$arg0';
  }

  @override
  String get text13StatesKl => '13 个州属 + 吉隆坡';

  @override
  String get simulateGps => '📍 模拟 GPS';

  @override
  String get browseStates => '🗺️ 浏览州属';

  @override
  String get indoor2 => '🏠 室内';

  @override
  String get indoor3 => '🏢 室内';

  @override
  String get outdoor2 => '☀️ 室外';

  @override
  String get topRated => '高评分';

  @override
  String get sights => '景点';

  @override
  String get nature2 => '自然';

  @override
  String get food2 => '美食';

  @override
  String get cafes => '咖啡馆';

  @override
  String get shops => '购物';

  @override
  String get admin => '👑 管理员';

  @override
  String get review2 => '❓ 审核';

  @override
  String indoorValue(String arg0) {
    return '🏛️ 室内（$arg0）';
  }

  @override
  String outdoorValue(String arg0) {
    return '🏞️ 室外（$arg0）';
  }

  @override
  String valueUpdatedValueNeedReviewValueRemaining(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '已更新 $arg0 个 · 待审核 $arg1 个 · 剩余 $arg2 个';
  }

  @override
  String get uc100FlowTestingTools => 'UC100 流程测试工具';

  @override
  String get uc200FlowTestingTools => 'UC200 流程测试工具';

  @override
  String get uc300FlowTestingTools => 'UC300 流程测试工具';

  @override
  String get quicklyTestMessagesM1M6AlternativeFlowsA1A3 =>
      '快速测试消息 M1–M6 与备选流程 A1–A3';

  @override
  String get quicklyTestMessagesM1M6AlternativeFlowsA1A5 =>
      '快速测试消息 M1–M6 与备选流程 A1–A5';

  @override
  String get quicklyTestMessagesM1M8AlternativeFlowsA1A7 =>
      '快速测试消息 M1–M8 与备选流程 A1–A7';

  @override
  String get fillValidCredentials => '填入有效登录信息';

  @override
  String get fillValidForm => '填入有效表单';

  @override
  String get testA1EmptyFields => '测试 A1（空字段）';

  @override
  String get testA2BadDestination => '测试 A2（无效目的地）';

  @override
  String get testA2InvalidEmail => '测试 A2（无效邮箱）';

  @override
  String get testA3InvalidDays => '测试 A3（无效天数）';

  @override
  String get testA3NoAccount => '测试 A3（无账户）';

  @override
  String get testA3WeakPwd => '测试 A3（弱密码）';

  @override
  String get testA3WrongPassword => '测试 A3（错误密码）';

  @override
  String get testA4BadTimeRange => '测试 A4（无效时间范围）';

  @override
  String get testA4Mismatch => '测试 A4（不匹配）';

  @override
  String get testA5EmailExists => '测试 A5（邮箱已存在）';

  @override
  String get testA5NoInterests => '测试 A5（未选兴趣）';

  @override
  String get testA7Transit => '测试 A7（公共交通）';

  @override
  String
  get recognizeSendsThisPhotoToGoogleVisionThroughOurSecureServiceOnlyResultTextIsSavedInYourLoc =>
      '识别时会通过我们的安全服务将照片发送至 Google Vision。本地历史仅保存结果文字，应用不会保存照片。';

  @override
  String skipPlaceValueAndContinue(String arg0) {
    return '跳过地点（$arg0）并继续';
  }

  @override
  String valueTopPicks(String arg0) {
    return '$arg0 个精选地点';
  }

  @override
  String valueCustomSchedule(String arg0) {
    return '$arg0 自定义行程';
  }

  @override
  String valueSmartSchedule(String arg0) {
    return '$arg0 智能行程';
  }

  @override
  String valueDayValueHighlights(String arg0, String arg1) {
    return '$arg0 第 $arg1 天亮点';
  }

  @override
  String valueYourScheduledTimeRemainsSaved(String arg0) {
    return '$arg0 已安排的时间仍会保留。';
  }

  @override
  String valueKmValueMinvalue(String arg0, String arg1, String arg2) {
    return '$arg0 公里 · $arg1 分钟$arg2';
  }

  @override
  String valueLastSyncedValue(String arg0, String arg1) {
    return '$arg0 — 上次同步于 $arg1';
  }

  @override
  String valueSyncTimeNotRecorded(String arg0) {
    return '$arg0 — 未记录同步时间';
  }

  @override
  String valueValueSavedInValue(String arg0, String arg1, String arg2) {
    return '已在 $arg2 保存 $arg0 $arg1';
  }

  @override
  String
  valueValuePlacesFoundValueSearchRequestsInThatSyncReviewTheExistingPlacesBeforeUsingMoreAp(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '$arg0\n该次同步找到 $arg1 个地点，使用 $arg2 次搜索请求。\n消耗更多 API 配额前，请先检查现有地点。';
  }

  @override
  String valueValueOfValue(String arg0, String arg1, String arg2) {
    return '第 $arg0–$arg1 项，共 $arg2 项';
  }

  @override
  String categoryValueLocationValueValue(
    String arg0,
    String arg1,
    String arg2,
  ) {
    return '类别：$arg0\n位置：（$arg1，$arg2）';
  }

  @override
  String get alreadyRanItTapToRefreshDismiss => '已执行？点击刷新并关闭';

  @override
  String get demoInfoTapLogInToSignInWithPreFilledTestUser =>
      '演示信息：点击登录以使用预填的测试账户。';

  @override
  String get missingReviewCountColumnInSupabase => 'Supabase 缺少评价数量列';

  @override
  String
  placesInValueAreCurrentlySavedWithoutReviewCountsToRankByPopularityScoreAndDisplayReviewsE(
    String arg0,
  ) {
    return '$arg0 的地点尚未保存评价数量。要按热度排序并显示评价数（例如 12.4k），请在 Supabase SQL Editor 中执行此语句，然后再次点击获取与同步：';
  }

  @override
  String get sqlCommandCopiedToClipboard => 'SQL 命令已复制！';

  @override
  String get supabaseRowLevelSecurityRlsLocked => 'Supabase 行级安全（RLS）已锁定';

  @override
  String get toAllowSavingPlacesRunThis1LineCommandInYourSupabaseSqlEditor =>
      '要允许保存地点，请在 Supabase SQL Editor 中执行此单行命令：';

  @override
  String get text8Am10Pm => '上午 8 点至晚上 10 点';

  @override
  String get text9Am6Pm => '上午 9 点至下午 6 点';

  @override
  String get text9Am9Pm => '上午 9 点至晚上 9 点';

  @override
  String estimatedForValueDaysPerPerson(String arg0) {
    return '预计 $arg0 天 · 每人';
  }

  @override
  String get here => '这里';

  @override
  String get thisArea => '此区域';

  @override
  String get forecastUnavailable => '天气预报暂不可用';

  @override
  String get outdoorFriendly => '适合户外活动';

  @override
  String get highRainRiskIndoorRecommended => '降雨风险高（建议室内活动）';

  @override
  String get scatteredShowersCarryUmbrella => '局部阵雨（请带伞）';

  @override
  String get partlyCloudy => '局部多云';

  @override
  String get noAdditionalPlacesFitThisDayTryFewerDaysOrWiderDailyHours =>
      '当天没有更多符合条件的地点，请减少天数或延长每日活动时间。';

  @override
  String get forecastUnavailableForThisDateWeatherFilteringWasNotApplied =>
      '此日期暂无天气预报，未应用天气筛选。';

  @override
  String get travelTimesAreDistanceBasedEstimates => '交通时间为基于距离的估算。';

  @override
  String get transferPastDailyEnd => '前往下一站的行程预计会超过你设定的结束时间，因此没有安排游览活动。';

  @override
  String get transferNextDay => '（次日）';

  @override
  String get someOpeningHoursAreUnverifiedConfirmBeforeVisiting =>
      '部分营业时间尚未核实，请在到访前确认。';

  @override
  String
  get costsArePlanningEstimatesExcludingAccommodationAndTravelToTheFirstStop =>
      '费用为规划估算，不含住宿及前往首站的交通费。';

  @override
  String get itinerarySavedSuccessfullyToYourProfile => '行程已保存到您的账户！';

  @override
  String get savedOnThisDeviceCloudSyncIsPending => '已保存在此设备上，等待云端同步。';

  @override
  String get unableToSaveItineraryOnThisDevicePleaseTryAgain =>
      '无法在此设备保存行程，请重试。';

  @override
  String get savedItineraryLoadedSuccessfully => '已加载保存的行程。';

  @override
  String get youHaveNoSavedTripsYetTapPlanATripToGenerateYourFirstItinerary =>
      '您还没有已保存的行程，点击“规划旅行”生成第一份行程！';

  @override
  String get unableToLoadSavedTripsPleaseTryAgain => '无法加载已保存行程，请重试。';

  @override
  String get savedTripCouldNotBeFound => '未找到已保存的行程。';

  @override
  String get allSavedPlacesUpdated => '全部已保存地点已更新。';

  @override
  String get passFinishedWithIssuesRetryToReviewFailedPlaces =>
      '本轮已完成，但存在问题。请重试以检查失败的地点。';

  @override
  String get pausedResumeToContinueFromTheNextPlace => '已暂停，继续后将从下一个地点开始。';

  @override
  String get unableToSaveProgressStopAndRetryBeforeContinuing =>
      '无法保存进度，请停止并重试后再继续。';

  @override
  String get skippedByAdministratorExistingDataPreserved => '管理员已跳过，现有数据已保留。';

  @override
  String skippedValueResumeToContinueUpdatingPlacesInValue(
    String arg0,
    String arg1,
  ) {
    return '已跳过 $arg0，继续后将更新 $arg1 的地点。';
  }

  @override
  String googlePlaceUnavailableValueExistingDataPreserved(String arg0) {
    return 'Google 地点不可用（$arg0），现有数据已保留。';
  }

  @override
  String valueResumeToRetryValue(String arg0, String arg1) {
    return '$arg0 继续以重试 $arg1。';
  }

  @override
  String get thisStateIsAlreadyUpdating => '此州属正在更新中。';

  @override
  String get stoppedBeforeRefreshStarted => '已在更新开始前停止。';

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
    return '返回 $arg0 · 州属匹配 $arg1 · 唯一地点 $arg2 · 州属错误 $arg3 · 无效 $arg4 · 类别待审 $arg5';
  }

  @override
  String get landmark => '地标';

  @override
  String get dish => '菜品';

  @override
  String get showPassword => '显示密码';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get pleaseEnterATravelQuestionOrTapASuggestion => '请输入旅行问题，或点击建议。';

  @override
  String get promptIsTooShortPleaseBeMoreSpecific => '问题太短，请描述得更具体。';

  @override
  String get activeSmartItinerary => '当前智能行程';

  @override
  String get text3DaysPersonalizedSchedule => '3 天个性化行程';

  @override
  String get text5DaysCulturalSchedule => '5 天文化行程';

  @override
  String get text7DaysIslandSchedule => '7 天海岛行程';

  @override
  String get heritageStreetArtRoute => '文化遗产与街头艺术路线';

  @override
  String get beachNatureExcursion => '海滩与自然之旅';

  @override
  String get estimatedFor1DayPerPerson => '预计 1 天 · 每人';

  @override
  String get scan => '扫描';

  @override
  String get identifyMalaysianLandmarksAndLocalDishes => '识别马来西亚地标与地道美食';

  @override
  String get scanningPhoto => '正在扫描照片…';

  @override
  String get cancelRecognition => '取消识别';

  @override
  String get howToTakeAGoodPhoto => '如何拍出清晰好照片';

  @override
  String get frameOneDishOrLandmarkSoItsEasyToIdentify =>
      '画面中只对准一道美食或一个地标，更容易准确识别。';

  @override
  String get tipFoodCategory => '01  美食';

  @override
  String get centerTheSubject => '主体居中';

  @override
  String get shootFromAboveAndLeaveALittleSpaceAroundTheWholePlate =>
      '从上方拍摄，并在整盘美食周围留出少量空白。';

  @override
  String get tipLandmarkCategory => '02  地标';

  @override
  String get includeTheKeyFeature => '拍入关键特征';

  @override
  String get stepBackToFitTheStatueAndStepsWaitForAClearView =>
      '向后退几步，让雕像和台阶完整入镜，并等待视野清晰。';

  @override
  String get aPlateOfNasiLemakCenteredInTheFrame => '画面居中的一盘椰浆饭';

  @override
  String get theGoldenStatueAndStepsAtBatuCaves => '黑风洞的金色神像与台阶';

  @override
  String get checkTheLightAndFocus => '注意光线与对焦';

  @override
  String
  get useSoftLightFromTheFrontOrSideTapTheSubjectToFocusAndHoldYourPhoneSteady =>
      '使用来自正面或侧面的柔和光线，轻点主体对焦并稳住手机。';

  @override
  String get scanHistoryPhotoPrivacy =>
      '所选照片会发送给 Google 进行识别，照片和结果将保存在本设备的历史记录中。';

  @override
  String get planPersonalize => '自定义旅行偏好';

  @override
  String get planArrival => '抵达时间';

  @override
  String get planDeparture => '离开时间';

  @override
  String get planAirport => '机场出发 · 预留 3 小时';

  @override
  String get planAccommodation => '每日出发点（可选）';

  @override
  String get planOptionalDetails => '选填行程详情';

  @override
  String get planLocalTime => '时间以目的地当地时间为准。';

  @override
  String get planSetArrival => '未设置';

  @override
  String get planSetDeparture => '未设置';

  @override
  String get planChooseStartingPoint => '选择地点';

  @override
  String get planClearStartingPoint => '清除出发点';

  @override
  String get planTransitMinutes => '站点之间的时间（分钟）';

  @override
  String get planTransitMinutesHelp => '请输入 1 至 240 分钟，包括步行、等候和换乘时间。';

  @override
  String get planTransitMinutesError => '请输入 1 至 240 之间的整数。';

  @override
  String get planUndecided => '尚未决定';

  @override
  String get planTravelers => '旅客类型';

  @override
  String get planPace => '游览节奏';

  @override
  String get planDiet => '饮食偏好';

  @override
  String get planMustVisit => '必去景点（最多 3 个）';

  @override
  String get planFromSavedPlaces => '从已保存地点添加';

  @override
  String get planSearchAttractions => '搜索全部';

  @override
  String get applyFromSavedPlaces => '应用已保存地点';

  @override
  String get noSavedPlacesToApply => '暂无已保存地点。可在“探索”中收藏景点或在“扫描”中保存地点，以便在此快速选择。';

  @override
  String get savedPlacesApplied => '已将保存地点应用到必去景点。';

  @override
  String get selectSavedPlaces => '选择已保存地点';

  @override
  String selectSavedPlacesHelp(String count) {
    return '最多可选择 $count 个添加为必去景点。';
  }

  @override
  String applySelectedPlaces(String count) {
    return '应用所选 ($count)';
  }

  @override
  String get placeAlreadyAdded => '已添加';

  @override
  String matchesDestination(String destination) {
    return '与 $destination 匹配';
  }

  @override
  String get planPresets => '快速预设';

  @override
  String get planClassic => '首次探索 · 文化与吉隆坡地标';

  @override
  String get planFood => '马来西亚美食 · 轻松与街头小吃';

  @override
  String get planFamily => '家庭度假 · 轻松与亲子活动';

  @override
  String get planSolo => '独自旅行';

  @override
  String get planCouple => '情侣';

  @override
  String get planFamilyType => '家庭';

  @override
  String get planFriends => '朋友';

  @override
  String get planSeniors => '长者';

  @override
  String get planRelaxed => '轻松（每天 2–3 站）';

  @override
  String get planBalanced => '适中（每天 3–4 站）';

  @override
  String get planPacked => '紧凑（每天 5 站以上）';

  @override
  String get planNoRestriction => '无饮食限制';

  @override
  String get planHalal => '清真友好';

  @override
  String get planVegetarian => '素食';

  @override
  String get planStreetFood => '街头美食爱好者';

  @override
  String get planRail => '也可乘坐 MRT／LRT';

  @override
  String get planWalk => '也可步行';

  @override
  String get planEditPreferences => '编辑旅行偏好';

  @override
  String get planSmartFill => '智能填表';

  @override
  String get planDescribeTrip => '描述你想要的旅行';

  @override
  String get planSuggest => '推荐旅行偏好';

  @override
  String get planFillNoMatch => '未识别到可填写的偏好。你可以在下方填写。';

  @override
  String get planFillLocal => '已应用本地建议，请在下方核对偏好。';

  @override
  String get planFillReview => '已应用 Gemini 建议，请在下方核对偏好。';

  @override
  String get planHailing => 'Grab／网约车';

  @override
  String get planSearchOnline => '使用 Google Places 在线搜索';

  @override
  String get planNoPlaces => '未找到匹配地点，请尝试其他关键词。';

  @override
  String get planAddManualOrigin => '手动添加出发点';

  @override
  String get planUseCurrentLocation => '使用当前位置';

  @override
  String get planPickOnMap => '在地图上选择';

  @override
  String get planMapPickerHelp => '移动或点击地图，将图钉放在你的酒店或出发点。';

  @override
  String get planMapPickerDefaultName => '已选出发点';

  @override
  String get planConfirmStartingPoint => '确认出发点';

  @override
  String get planReturnToStartingPoint => '每天结束时返回出发点';

  @override
  String get planReturnToStartingPointHelp => '将返程计入每日预算和路线地图。';

  @override
  String planStartingPointFarWarning(String originState, String destination) {
    return '该出发点位于$originState，距离$destination较远。建议选择$destination内的地点以获得更准确的每日路线。';
  }

  @override
  String planStartingPointForCity(String city) {
    return '$city出发点（可选）';
  }

  @override
  String planChoosePlaceInState(String state) {
    return '请选择位于$state内的地点。';
  }

  @override
  String get travelSuggestedApps => '推荐应用与出行方式';

  @override
  String get travelOpenInGoogleMaps => '在 Google Maps 中打开路线';

  @override
  String get travelAskAiTips => '向 AI 咨询路线与费用建议';

  @override
  String get planSelectDestinationToSearch => '请先选择目的地以搜索实时地点，或在地图上选择。';

  @override
  String get planRetrySearch => '重试';

  @override
  String get planCurrentLocation => '当前位置';

  @override
  String get planCurrentLocationUnavailable => '无法获取你的位置。请重试或选择一个地点。';

  @override
  String get planManualOriginHelp => '在地图应用中标记酒店位置，然后按纬度、经度的顺序将坐标复制到这里。';

  @override
  String get planManualOriginName => '酒店或地点名称';

  @override
  String get planManualOriginNameRequired => '请输入酒店或地点名称。';

  @override
  String get planManualOriginCoordinates => '坐标';

  @override
  String get planManualOriginInvalidCoordinates => '请输入有效的纬度和经度。';

  @override
  String get planAirportTransfer => '预计前往机场的交通时间';

  @override
  String get planBasics => '行程基本信息';

  @override
  String get planTravelPace => '旅行节奏';

  @override
  String get planHighlightsInterests => '必去景点与兴趣';

  @override
  String get planHalalBranchNote =>
      '可选用餐地点。Nando’s 马来西亚称其门店获 JAKIM 认证，请在到访前核对该分店的当前状态。';

  @override
  String get planHalalDirectoryNote => '在 JAKIM 目录核对具体餐饮门店的当前认证。';

  @override
  String get planVegetarianBranchNote => '可选用餐地点。餐厅官网提供素食菜单和地址。';

  @override
  String get planRestaurantSource => '餐厅官网';

  @override
  String get planVerifyHalal => '查看 JAKIM 认证目录';

  @override
  String get planContinueTravelPace => '继续：旅行节奏';

  @override
  String get planTapToProceed => '点击下方继续下一步';

  @override
  String get planUnlockDates => '请在上方选择旅行日期以继续';

  @override
  String get planUnlockBasics => '请先在上方确认行程基本信息';

  @override
  String get planUnlockHours => '请在上方设置有效的每日游览时间';

  @override
  String get planUnlockMode => '请在上方选择出行交通方式';

  @override
  String get planUnlockBudget => '请在上方选择每日预算以继续';

  @override
  String get planUnlockInterests => '请在上方选择至少一个偏好以继续';

  @override
  String get planContinueHours => '继续：每日游览时间';

  @override
  String get planContinueBudget => '继续：预算';

  @override
  String get planLogisticsHelp => '添加时间和出发点，帮助规划每日行程。所有项目均可选填。';

  @override
  String get planContinueHighlights => '继续：必去景点与兴趣';

  @override
  String get planPreviousSelectionTitle => '之前的行程计划';

  @override
  String planPreviousSelectionMessage(String destination) {
    return '您有正在规划的 $destination 行程。您想从上次的地方继续，还是重新开始？';
  }

  @override
  String get planContinueExisting => '继续';

  @override
  String get planStartOver => '重新开始';

  @override
  String get planResetConfirmation => '重置此行程计划？您当前的所有选择将被清除。';

  @override
  String get planResetSuccess => '行程已重置，您可以重新开始规划。';

  @override
  String get profileTravelPreferences => '旅行偏好';

  @override
  String get profilePace => '旅行节奏';

  @override
  String get profileModerate => '适中';

  @override
  String get profileFastPaced => '紧凑';

  @override
  String get profileBudgetTier => '预算档次';

  @override
  String get profileBudget => '经济';

  @override
  String get profileLuxury => '豪华';

  @override
  String get profileDiet => '饮食要求';

  @override
  String get profileNone => '无';

  @override
  String get profileHalal => '清真认证';

  @override
  String get profileVegetarian => '素食';

  @override
  String get profileEditPreferences => '编辑旅行偏好';

  @override
  String get profileEdit => '编辑';

  @override
  String get profilePending => '已保存到此设备，等待云端同步。';

  @override
  String get profileSaveFailed => '无法保存到此设备，请重试。';

  @override
  String get profileRegions => '州与联邦直辖区';

  @override
  String get profileRegionsVisited => '已到访的州与联邦直辖区';

  @override
  String get profileCoverage => '马来西亚有 13 个州和 3 个联邦直辖区。覆盖范围仅统计地点已确认的到访记录。';

  @override
  String get profileNoRegions => '目前没有州或联邦直辖区归属已确认的到访记录。';

  @override
  String get profileFootprint => '旅行足迹';

  @override
  String get profileNoVisits => '已保存的行程暂无到访记录。在“今日计划”中将景点标记为已到访，即可在此查看。';

  @override
  String get profileCurrency => '首选货币';

  @override
  String get profileMyr => '马来西亚林吉特';

  @override
  String get profileSgd => '新加坡元';

  @override
  String get profileUsd => '美元';

  @override
  String get profileCny => '人民币';

  @override
  String get profileEur => '欧元';

  @override
  String get profileHotlines => '游客紧急联络电话';

  @override
  String get profileHotlinesSubtitle => '马来西亚紧急电话号码';

  @override
  String get profilePoliceAmbulance => '警察与救护车';

  @override
  String get profilePoliceAmbulanceInfo => '马来西亚全国紧急电话号码。';

  @override
  String get profileMobileEmergency => '手机紧急呼叫';

  @override
  String get profileMobileEmergencyInfo => '可从手机拨打的备用紧急号码。';

  @override
  String get profileTouristPolice => 'MaTiC 旅游警察局';

  @override
  String get profileTouristPoliceInfo => '吉隆坡旅游警察局联络电话，可用于报案和求助。';

  @override
  String get profileCall => '拨打';

  @override
  String get profileDialerError => '无法打开手机拨号器。';

  @override
  String get profileAdminSignIn => '请退出后使用管理员账户登录以访问管理中心。';

  @override
  String get notificationMarkAllRead => '全部标为已读';

  @override
  String get notificationEmptyTitle => '目前没有新通知！';

  @override
  String get notificationEmptyBody => '即将开始的行程提醒和帖子评论会显示在这里。';

  @override
  String get notificationTripReminder => '行程即将开始';

  @override
  String get notificationCommunityComment => '新评论';

  @override
  String notificationTripMessage(
    Object title,
    Object destination,
    Object date,
  ) {
    return '您的$destination行程“$title”将于$date开始。';
  }

  @override
  String notificationCommentMessage(Object comment) {
    return '有人评论了： “$comment”';
  }

  @override
  String get notificationViewTrip => '查看行程';

  @override
  String get notificationViewPost => '查看帖子';

  @override
  String get notificationUnavailable => '此行程或帖子已无法查看。';

  @override
  String get offlineEditTitle => '未检查路线，仍要保存吗？';

  @override
  String get offlineRemovalWarning =>
      '地点位置不可用。剩余停留时间将保持不变，但无法核实交通时间、距离和营业时间。请联网后检查路线。';

  @override
  String get offlineSaveAnyway => '仍然保存';

  @override
  String get dietaryVerificationNotice =>
      '系统不会自动核实饮食适宜性。已识别的餐厅不会排入日程；其他地点仍可能供应食物。请在前往前自行确认。';

  @override
  String get offlineRemovalRetainsTimes => '已移除停留点。地点位置可用之前，其余时间保持不变。';

  @override
  String get savedRouteNeedsVerification =>
      '部分地点位置不可用。路线时间和距离可能已过时。请联网后刷新地点详情并检查路线。';

  @override
  String get offlineReorderNeedsReview => '路线不可用。请联网后检查新的顺序。';

  @override
  String get offlineReorderWarning =>
      '现有时间段将按新顺序分配。无法核实交通时间、游览时长和营业时间。请联网后检查路线和行程。';

  @override
  String get googleRouteReviewReminder => '出发前请检查路线和营业时间，尤其是在离线编辑后。';

  @override
  String get todayPlan => '今日计划';

  @override
  String get itineraryOpenTodaysPlan => '打开今日计划';

  @override
  String itineraryStopCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString 站';
  }

  @override
  String get todayPlanEndPrompt => '结束今天的行程？';

  @override
  String get todayPlanEnd => '结束今日行程';

  @override
  String get todayPlanTripActions => '行程操作';

  @override
  String get todayPlanPause => '暂停行程';

  @override
  String get todayPlanSkip => '跳过此站';

  @override
  String get todayPlanDelay => '延后 15 分钟';

  @override
  String get todayPlanUpdating => '正在更新行程计划';

  @override
  String get todayPlanTimeline => '行程时间表';

  @override
  String get todayPlanMarkVisited => '标记为已到访';

  @override
  String get todayPlanResume => '继续行程';

  @override
  String get todayPlanStart => '开始行程';

  @override
  String get todayPlanEnded => '今日行程已结束';

  @override
  String get todayPlanComplete => '今日行程已完成';

  @override
  String get todayPlanPaused => '行程已暂停';

  @override
  String get todayPlanCurrentStop => '当前站点';

  @override
  String get todayPlanFirstStop => '第一站';

  @override
  String todayPlanMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String todayPlanNext(String place, String time) {
    return '下一站 · $place · $time';
  }

  @override
  String todayPlanProgress(int visited, int skipped, int remaining) {
    return '已到访 $visited 站 · 已跳过 $skipped 站 · 剩余 $remaining 站';
  }

  @override
  String get todayPlanDirections => '导航';

  @override
  String get todayPlanPlanningEstimate => '规划预估';

  @override
  String get todayPlanRouteEstimate => '路线预估';

  @override
  String todayPlanTravel(int minutes) {
    return '途中 · $minutes 分钟';
  }

  @override
  String todayPlanDirectionsTo(String place) {
    return '导航至$place';
  }

  @override
  String get todayPlanVisited => '已到访';

  @override
  String get todayPlanSkipped => '已跳过';

  @override
  String get todayPlanBackToItinerary => '返回行程';

  @override
  String get todayPlanCompletedSubtitle => '今日所有计划行程已完成。';

  @override
  String get todayPlanExploring => '游览';

  @override
  String get todayPlanTransit => '途中交通';

  @override
  String get todayPlanReopenDay => '重置今日进度';

  @override
  String get todayPlanReopenPrompt => '重置进度并重新开始今日行程？';

  @override
  String get todayPlanReset => '重置';

  @override
  String get viewRoute => '查看路线';

  @override
  String get editVisitDuration => '编辑参观时长';

  @override
  String get openFullscreenMap => '打开全屏地图';

  @override
  String get resumePageScrolling => '恢复页面滚动';

  @override
  String get enableMapPanning => '启用地图平移';

  @override
  String get recenterRoute => '重新居中路线';

  @override
  String get zoomInMap => '放大';

  @override
  String get zoomOutMap => '缩小';

  @override
  String get journeySegments => '行程路段';

  @override
  String journeySegmentMetrics(String duration, String distance) {
    return '$duration · $distance 公里';
  }

  @override
  String journeySegmentLate(int minutes) {
    return '迟到 $minutes 分钟';
  }

  @override
  String journeySegmentBuffer(int minutes) {
    return '+$minutes 分钟空档';
  }

  @override
  String get journeySegmentLoading => '正在加载路线…';

  @override
  String get journeySegmentUnavailable => '路线暂不可用';

  @override
  String get journeySegmentMissingCoordinates => '路线不可用 · 缺少坐标';

  @override
  String journeySegmentDayOffset(String time, int days) {
    return '$time（+$days 天）';
  }

  @override
  String get leaveItineraryTitle => '离开此行程？';

  @override
  String get leaveItineraryMessage => '保存行程、将其作为草稿保留在此设备上，或舍弃行程。';

  @override
  String get discardItinerary => '舍弃';

  @override
  String get decideLater => '稍后决定';

  @override
  String get draftLabel => '草稿';

  @override
  String get discardScheduleChangesTitle => '放弃日程更改？';

  @override
  String get discardScheduleChangesMessage => '您的更改尚未保存。要放弃更改并返回吗？';

  @override
  String get draftSavedOnDevice => '草稿已保存在此设备上。';

  @override
  String get westMalaysia => '马来西亚西部';

  @override
  String get eastMalaysia => '马来西亚东部';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get passwordRecoveryTitle => '重置密码';

  @override
  String get passwordRecoveryEmailHelp => '请输入您登录时使用的电子邮箱。';

  @override
  String get passwordRecoverySendCode => '发送验证码';

  @override
  String get passwordRecoveryCodeHelp =>
      '如果此邮箱已关联账户，您很快就会收到重置验证码。如有需要，请查看垃圾邮件文件夹。';

  @override
  String get passwordRecoveryCode => '重置验证码';

  @override
  String get passwordRecoveryVerifyCode => '验证验证码';

  @override
  String get passwordRecoveryInvalidCode => '请输入有效的重置验证码。如果验证码已过期，请返回并重新获取。';

  @override
  String get passwordRecoveryExpired => '本次重置会话已过期。请重新获取验证码。';

  @override
  String get passwordRecoveryNewPassword => '新密码';

  @override
  String get passwordRecoverySave => '保存新密码';

  @override
  String get passwordRecoverySamePassword => '请选择一个不同的密码。';

  @override
  String get passwordRecoveryUnavailable => '暂时无法重置密码，请稍后再试。';

  @override
  String get passwordRecoverySuccess => '密码已更新，请使用新密码登录。';

  @override
  String get assistantPreviewStop => '预览停靠点';

  @override
  String get assistantTrip => '行程';

  @override
  String get assistantDay => '天数或日期';

  @override
  String get assistantArrival => '到达时间';

  @override
  String get assistantDeparture => '离开时间';

  @override
  String get assistantChoose => '请选择';

  @override
  String get assistantConfirmStop => '确认并保存';

  @override
  String get assistantNoTrips => '请先保存行程，再添加停靠点。';

  @override
  String get assistantTripUnavailable => '此行程或日期已不可用。';

  @override
  String get assistantStopConflict => '所选时间与另一停靠点重叠。请选择其他时间或日期。';

  @override
  String get assistantInvalidTimes => '离开时间必须晚于到达时间。';

  @override
  String get assistantSaveFailed => '无法保存停靠点。请重试。';

  @override
  String get assistantPendingSync => '已保存到此设备 · 等待同步';

  @override
  String get assistantSynced => '已同步';

  @override
  String get assistantNewChat => '新对话';

  @override
  String get assistantChatOptions => '对话选项';

  @override
  String get assistantStarterWeather => '查天气';

  @override
  String get assistantStarterFood => '找美食';

  @override
  String get assistantStarterTransport => '查路线';

  @override
  String get assistantStarterItinerary => '行程帮助';

  @override
  String get assistantPromptWeather => '新山今天天气怎么样？';

  @override
  String get assistantPromptFood => '请推荐马来西亚的餐饮选项。';

  @override
  String get assistantPromptTransport => '从 KLIA 到 KL Sentral 怎么走？';

  @override
  String get assistantPromptItinerary => '如何在我的行程中添加停靠点？';

  @override
  String get assistantChooseQuestion => '选择问题';

  @override
  String get assistantGreeting => '关于这次旅行，你想了解什么？';

  @override
  String get assistantReviewStop => '请在保存前查看停靠点详情。';

  @override
  String get assistantItineraryInstructions =>
      '告诉我想添加的地点，或在地点卡片上选择添加到计划。在预览中选择行程、日期和游览时段，然后确认。';

  @override
  String get spotlightHeading => '您想去哪里探索？';

  @override
  String get spotlightSubtitle => '选择一个或多个马来西亚目的地来规划您的路线。';

  @override
  String get spotlightChooseDestinations => '选择目的地';

  @override
  String get spotlightDismissLabel => '关闭目的地推荐';

  @override
  String get spotlightPickerSubtitle =>
      '选择 1 个地点规划单城行程，或选择 2 个及以上地点开启多城路线。您最先选择的地点将作为起点。';

  @override
  String get spotlightContinueToPlanner => '继续前往行程规划';

  @override
  String spotlightSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选择 $count 个目的地',
      one: '已选择 1 个目的地',
      zero: '尚未选择目的地',
    );
    return '$_temp0';
  }

  @override
  String get spotlightStartBadge => '起点';

  @override
  String spotlightStopOrder(int order) {
    return '第 $order 站';
  }

  @override
  String spotlightSelectedSemantics(String place, String region) {
    return '$place，$region，已选择';
  }

  @override
  String spotlightNotSelectedSemantics(String place, String region) {
    return '$place，$region，未选择';
  }

  @override
  String get spotlightPlaceKualaLumpur => '吉隆坡';

  @override
  String get spotlightPlaceGeorgeTown => '乔治市';

  @override
  String get spotlightPlaceLangkawi => '兰卡威';

  @override
  String get spotlightPlaceJohorBahru => '新山';

  @override
  String get spotlightPlaceBatuCaves => '黑风洞';

  @override
  String get spotlightRegionKualaLumpur => '吉隆坡';

  @override
  String get spotlightRegionPenang => '槟城';

  @override
  String get spotlightRegionKedah => '吉打';

  @override
  String get spotlightRegionJohor => '柔佛';

  @override
  String get spotlightDraftConflictTitle => '替换当前草稿？';

  @override
  String spotlightDraftConflictMessage(String summary) {
    return '您在行程规划中已有草稿（$summary）。要保留当前草稿，还是使用所选目的地开始新草稿？';
  }

  @override
  String get spotlightKeepCurrentDraft => '保留当前草稿';

  @override
  String get spotlightStartNewDraft => '开始新草稿';

  @override
  String get plannerProposedRouteTitle => '建议的多城路线';

  @override
  String get plannerRouteAutoOrdered => '已从您的起点城市自动排序';

  @override
  String get plannerEditRoute => '编辑路线';

  @override
  String plannerRemoveDestinationTooltip(String destination) {
    return '移除$destination';
  }

  @override
  String plannerDaysAllocatedShort(int days) {
    return '$days天';
  }

  @override
  String get plannerDurationConflictTitle => '目的地数量超过行程天数';

  @override
  String plannerDurationConflictMessage(int hubCount, int dayCount) {
    return '您为 $dayCount 天的行程选择了 $hubCount 个目的地。请延长出行日期或移除一个目的地后再生成行程。';
  }

  @override
  String get plannerExtendTripDates => '延长行程';

  @override
  String get spotlightSearchHint => '搜索城市或州属（如怡保、沙巴）';

  @override
  String get spotlightShuffle => '换一批';

  @override
  String get spotlightNoMatchingHubs => '未找到匹配的目的地';

  @override
  String spotlightFeaturedSpot(String place) {
    return '精选 · $place';
  }

  @override
  String get addToExistingTrip => '添加到现有行程';

  @override
  String get createNewTripWithPlaces => '使用这些地点创建新行程';

  @override
  String get chooseDayToAdd => '选择要添加的日期';

  @override
  String addedToTripDay(int day, String trip) {
    return '已添加到「$trip」第 $day 天';
  }

  @override
  String get scanPlacesAutoFilled => '已根据您扫描的地点自动填写目的地和兴趣。';

  @override
  String get planLeaveTitle => '离开行程规划？';

  @override
  String get planLeaveMessage => '您有尚未保存的行程选择。离开前要保留为草稿还是放弃？';

  @override
  String get planLeaveStay => '留下';

  @override
  String get planLeaveKeepDraft => '保留草稿并离开';

  @override
  String get planLeaveDiscard => '放弃并离开';

  @override
  String get multiCityBestForDays => '建议 4 天以上';

  @override
  String get multiCityShortTripTitle => '天数较少，仍要多城市游？';

  @override
  String multiCityShortTripMessage(int days) {
    return '多城市行程建议安排 4 天以上。您当前选择了 $days 天，城市间交通可能会占用游玩时间。';
  }

  @override
  String get multiCityChooseSingle => '选择单个州属';

  @override
  String get multiCityContinueAnyway => '继续多城市';

  @override
  String get coverPhotoCredit => '照片来源';

  @override
  String get coverChange => '更换封面';

  @override
  String get coverAutomatic => '使用自动封面';

  @override
  String get coverError => '无法保存封面。请选择小于 2 MB 的 JPEG、PNG 或 WebP 后重试。';

  @override
  String get coverCurrent => '当前行程';

  @override
  String get coverUpcoming => '即将出发';

  @override
  String get coverDrafts => '草稿';

  @override
  String get coverContinue => '继续行程';

  @override
  String get coverNoTrips => '此分类中暂无行程。';

  @override
  String get coverResume => '继续规划';

  @override
  String get coverMemories => '查看过往行程';

  @override
  String coverTripDays(int day, int total) {
    return '第 $day 天，共 $total 天';
  }
}
