import 'package:smart_travel_planner/l10n/localized_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:smart_travel_planner/core/theme/app_colors.dart';
import 'package:smart_travel_planner/features/assistant/screens/assistant_page.dart';
import 'package:smart_travel_planner/features/auth/services/auth_service.dart';
import 'package:smart_travel_planner/features/places/models/google_place_details.dart';
import 'package:smart_travel_planner/shared/models/travel_stop.dart';
import 'package:smart_travel_planner/features/places/services/google_places_service.dart';
import 'package:smart_travel_planner/features/places/services/place_wishlist_store.dart';
import 'package:smart_travel_planner/features/places/widgets/google_place_image.dart';
import 'package:smart_travel_planner/shared/utils/demo_feedback.dart';
import 'package:smart_travel_planner/shared/models/attraction.dart';

class PlaceDetailPage extends StatefulWidget {
  const PlaceDetailPage({
    super.key,
    required this.stop,
    this.visitDate,
    this.placesService,
    this.destinationState,
  });
  final TravelStop stop;
  final DateTime? visitDate;
  final GooglePlacesService? placesService;
  final String? destinationState;
  @override
  State<PlaceDetailPage> createState() => _PlaceDetailPageState();
}

class _PlaceDetailPageState extends State<PlaceDetailPage> {
  late TravelStop _stop;
  late final GooglePlacesService _service;
  late final String? _wishlistUser;
  Attraction? _wishlistPlace;
  bool _saved = false;
  bool _saving = false;
  bool _wishlistReady = false;
  bool _loading = false;
  String? _error;
  int _generation = 0;
  int _activePhotoIndex = 0;
  bool get _isScheduleEvent =>
      !_stop.isGooglePlace &&
      (_stop.category == 'Transit' || _stop.category == 'Starting Point');

  bool get _isInterCityTravel =>
      _stop.category == 'Transit' && _stop.title.startsWith('Travel:');

  RoundedRectangleBorder _cardShape() => RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
    side: const BorderSide(color: AppColors.nightLine),
  );

  @override
  void initState() {
    super.initState();
    _stop = widget.stop;
    _service = widget.placesService ?? GooglePlacesService();
    _wishlistUser = AuthService().currentUser?.uid;
    final id = _stop.placeId?.trim();
    if (!_isScheduleEvent &&
        id != null &&
        id.isNotEmpty &&
        _wishlistUser != null) {
      _wishlistPlace = Attraction(
        xid: _stop.isGooglePlace && !id.startsWith('google_')
            ? 'google_$id'
            : id,
        name: _stop.title,
        latitude: _stop.latitude,
        longitude: _stop.longitude,
        category: _stop.category,
      );
      _loadSavedPlace();
    }
    if (!_isScheduleEvent &&
        (_stop.isGooglePlace || widget.destinationState != null)) {
      _refresh();
    }
  }

  Future<void> _loadSavedPlace() async {
    final places = await PlaceWishlistStore(_wishlistUser!).load();
    if (!mounted || AuthService().currentUser?.uid != _wishlistUser) return;
    setState(() {
      _saved = places.any((place) => place.xid == _wishlistPlace!.xid);
      _wishlistReady = true;
    });
  }

  Future<void> _toggleSavedPlace() async {
    final place = _wishlistPlace;
    final user = _wishlistUser;
    if (_saving ||
        !_wishlistReady ||
        place == null ||
        user == null ||
        AuthService().currentUser?.uid != user) {
      return;
    }
    setState(() => _saving = true);
    try {
      final places = await PlaceWishlistStore(user).toggle(place);
      if (!mounted || AuthService().currentUser?.uid != user) return;
      setState(() => _saved = places.any((saved) => saved.xid == place.xid));
    } catch (_) {
      if (mounted && AuthService().currentUser?.uid == user) {
        showDemoSnackBar(
          context,
          context.l10n.savedPlacesAreUnavailableTryAgainLater,
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _refresh() async {
    final id = widget.stop.placeId;
    if (widget.stop.isGooglePlace && id == null) return;
    final generation = ++_generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    final details = widget.stop.isGooglePlace
        ? await _service.fetchDetails(id!)
        : await _service.findDetailsForLocalStop(
            widget.stop,
            state: widget.destinationState!,
          );
    if (!mounted || generation != _generation) return;
    setState(() {
      _loading = false;
      if (details != null) {
        _stop = widget.stop.withGoogleDetails(details);
        if (_activePhotoIndex >= details.photos.length) {
          _activePhotoIndex = 0;
        }
      } else {
        _error = _service.lastError ?? context.l10n.livePlaceDetailsUnavailable;
      }
    });
  }

  Future<void> _open(String? value, {bool phone = false}) async {
    final uri = phone
        ? Uri(scheme: 'tel', path: value)
        : Uri.tryParse(value ?? '');
    if (uri == null || (!phone && !['https', 'http'].contains(uri.scheme))) {
      return;
    }
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) return;
    } catch (_) {}
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.unableToOpenThisLink)),
      );
    }
  }

  Widget _field(String label, String value, {VoidCallback? onTap}) => Card(
    color: AppColors.nightSurface,
    margin: EdgeInsets.zero,
    child: ListTile(
      title: Text(context.tr(label)),
      subtitle: Text(value),
      onTap: onTap,
      trailing: onTap == null ? null : const Icon(Icons.open_in_new, size: 18),
    ),
  );
  (String, String)? _interCityEndpoints() {
    final route = _stop.title.replaceFirst('Travel:', '').trim();
    final parts = route.split('→');
    if (parts.length != 2) return null;
    final origin = parts.first.trim();
    final dest = parts.last.trim();
    if (origin.isEmpty || dest.isEmpty) return null;
    return (origin, dest);
  }

  List<(IconData, String, String, String)> _travelSuggestions() {
    final endpoints = _interCityEndpoints();
    final dest = endpoints?.$2 ?? 'Kuala Lumpur';
    final wazeUrl = Uri.https('waze.com', '/ul', {
      'q': '$dest, Malaysia',
      'navigate': 'yes',
    }).toString();
    final note = _stop.note.toLowerCase();
    if (note.contains('flight')) {
      return [
        (
          Icons.flight_outlined,
          'AirAsia MOVE',
          'Book domestic flights and mobile boarding passes.',
          'https://www.airasia.com/',
        ),
        (
          Icons.flight_takeoff_outlined,
          'Malaysia Airlines / Firefly',
          'Check full-service and regional flight schedules.',
          'https://www.malaysiaairlines.com/',
        ),
        (
          Icons.local_taxi_outlined,
          'KLIA Ekspres / Grab',
          'Airport transfer between city centre and airport.',
          'https://www.kliaekspres.com/',
        ),
      ];
    }
    if (note.contains('train') || note.contains('ets')) {
      return [
        (
          Icons.train_outlined,
          'KTMB Mobile (KITS)',
          'Book ETS or KTM Komuter tickets and QR passes.',
          'https://online.ktmb.com.my/',
        ),
        (
          Icons.confirmation_number_outlined,
          'Easybook',
          'Compare train and coach schedules.',
          'https://www.easybook.com/',
        ),
        (
          Icons.local_taxi_outlined,
          'Grab',
          'Last-mile ride from the train station to your hotel.',
          'https://www.grab.com/my/',
        ),
      ];
    }
    if (note.contains('bus')) {
      return [
        (
          Icons.directions_bus_outlined,
          'redBus',
          'Compare coach times and book express bus seats.',
          'https://www.redbus.my/',
        ),
        (
          Icons.confirmation_number_outlined,
          'Easybook / BusOnlineTicket',
          'Alternative bus and terminal ticket booking.',
          'https://www.easybook.com/',
        ),
        (
          Icons.account_balance_wallet_outlined,
          "Touch 'n Go eWallet",
          'Pay terminal fees and get a ride with Grab.',
          'https://www.touchngo.com.my/',
        ),
      ];
    }
    if (note.contains('ferry')) {
      return [
        (
          Icons.directions_boat_outlined,
          'Easybook Ferry',
          'Check ferry schedules and book tickets in advance.',
          'https://www.easybook.com/',
        ),
        (
          Icons.local_taxi_outlined,
          'Grab',
          'Get to and from the jetty smoothly.',
          'https://www.grab.com/my/',
        ),
      ];
    }
    return [
      (
        Icons.navigation_outlined,
        'Waze',
        'Live highway traffic, rest stops (R&R), and ETA.',
        wazeUrl,
      ),
      (
        Icons.account_balance_wallet_outlined,
        "Touch 'n Go eWallet (RFID / SmartTAG)",
        'Required for PLUS highway tolls and most parking.',
        'https://www.touchngo.com.my/',
      ),
      (
        Icons.directions_bus_outlined,
        'redBus / KTMB Mobile',
        'Book an express bus or ETS train if you prefer not to drive.',
        'https://www.redbus.my/',
      ),
    ];
  }

  Uri? _interCityDirectionsUri() {
    final endpoints = _interCityEndpoints();
    if (endpoints == null) return null;
    return Uri.https('www.google.com', '/maps/dir/', {
      'api': '1',
      'origin': '${endpoints.$1}, Malaysia',
      'destination': '${endpoints.$2}, Malaysia',
    });
  }

  void _askAiForRoute(BuildContext context) {
    final endpoints = _interCityEndpoints();
    final routeLabel = endpoints == null
        ? _stop.title.replaceFirst('Travel:', '').trim()
        : '${endpoints.$1} to ${endpoints.$2}';
    final prompt =
        'What is the best way to travel from $routeLabel? '
        'Compare driving, express bus, and train with estimated cost and tips.';
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: AppBar(title: Text(context.l10n.tripAssistant)),
          body: AssistantPage(routeQuestion: prompt),
        ),
      ),
    );
  }

  Widget _travelSuggestionsCard(BuildContext context) {
    final suggestions = _travelSuggestions();
    final directionsUri = _interCityDirectionsUri();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.travelSuggestedApps,
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            for (final item in suggestions)
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => _open(item.$4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(item.$1, size: 20, color: AppColors.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.$2,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.$3,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.open_in_new,
                        size: 16,
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
            if (directionsUri != null) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _open(directionsUri.toString()),
                  icon: const Icon(Icons.directions_outlined),
                  label: Text(context.l10n.travelOpenInGoogleMaps),
                ),
              ),
              const SizedBox(height: 8),
            ],
            SizedBox(
              width: double.infinity,
              child: FilledButton.tonalIcon(
                onPressed: () => _askAiForRoute(context),
                icon: const Icon(Icons.smart_toy_outlined),
                label: Text(context.l10n.travelAskAiTips),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _openingHours() {
    final descriptions = _stop.operatingHours['weekdayDescriptions'];
    final rows =
        (descriptions is List
                ? descriptions.whereType<String>()
                : _stop.openingHours.split(';'))
            .map((row) => row.trim())
            .where((row) => row.isNotEmpty)
            .toList();
    if (rows.length < 2) {
      return Card(
        color: AppColors.nightSurface,
        margin: EdgeInsets.zero,
        shape: _cardShape(),
        child: ListTile(
          leading: const Icon(Icons.access_time, color: AppColors.primary),
          title: Text(context.l10n.openingHours),
          subtitle: Text(rows.firstOrNull ?? _stop.openingHours),
        ),
      );
    }

    final date = widget.visitDate;
    final weekday = date == null ? null : DateFormat.EEEE('en_US').format(date);
    final visitHours = weekday == null
        ? null
        : rows.where((row) => row.startsWith('$weekday:')).firstOrNull;
    return Card(
      color: AppColors.nightSurface,
      margin: EdgeInsets.zero,
      shape: _cardShape(),
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        leading: const Icon(Icons.access_time, color: AppColors.primary),
        title: Text(context.l10n.openingHours),
        subtitle: visitHours == null ? null : Text(visitHours),
        children: [
          for (final row in rows)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 16, 8),
                child: Text(row),
              ),
            ),
        ],
      ),
    );
  }

  Widget? _gallery(GooglePlaceDetails? details) {
    final photos = details?.photos ?? const <GooglePlacePhoto>[];
    final radius = BorderRadius.circular(12);
    if (details != null && photos.isNotEmpty) {
      return AspectRatio(
        aspectRatio: 2.05,
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            fit: StackFit.expand,
            children: [
              PageView.builder(
                key: ValueKey(details.id),
                allowImplicitScrolling: true,
                itemCount: photos.length,
                onPageChanged: (index) {
                  setState(() => _activePhotoIndex = index);
                },
                itemBuilder: (context, index) => GooglePlaceImage(
                  placeId: details.id,
                  photo: photos[index],
                  photoIndex: index,
                  service: _service,
                  autoLoad: true,
                  fill: true,
                  showGoogleMapsAttribution: true,
                ),
              ),
              if (photos.length > 1)
                PositionedDirectional(
                  top: 8,
                  end: 8,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.nightCanvas.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        child: Text(
                          '${context.localNumber(_activePhotoIndex + 1)} / ${context.localNumber(photos.length)}',
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: AppColors.ink),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    final url = _stop.primaryPhotoUrl;
    if (url == null) return null;
    return AspectRatio(
      aspectRatio: 2.05,
      child: ClipRRect(
        borderRadius: radius,
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) =>
              Center(child: Text(context.l10n.photoUnavailable)),
        ),
      ),
    );
  }

  Widget _schedule() {
    final stop = widget.stop;
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      color: AppColors.nightSurface,
      shape: _cardShape(),
      child: ListTile(
        leading: const Icon(
          Icons.calendar_today_outlined,
          color: AppColors.primary,
        ),
        title: Text(l10n.scheduledVisit),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(stop.time, style: theme.textTheme.titleMedium),
            if (stop.duration.trim().isNotEmpty ||
                (!_isScheduleEvent && stop.travelMinutes > 0))
              Text(
                [
                  if (stop.duration.trim().isNotEmpty) stop.duration,
                  if (!_isScheduleEvent && stop.travelMinutes > 0) ...[
                    l10n.travelTime,
                    l10n.valueMin(context.localNumber(stop.travelMinutes)),
                    if (stop.travelIsEstimated) l10n.todayPlanPlanningEstimate,
                  ],
                ].join(' · '),
              ),
          ],
        ),
      ),
    );
  }

  Widget _placeHeader(GooglePlaceDetails? details) {
    final theme = Theme.of(context);
    final l10n = context.l10n;
    final category = _stop.category.trim();
    final rating = details?.rating;
    final ratingLabel = rating == null
        ? null
        : context.localNumber(rating, decimals: 1);
    final reviewCount = details?.reviewCount;
    final components = details?.data['addressComponents'];
    final locality = <String, String>{};
    if (components is List) {
      for (final component in components.whereType<Map>()) {
        final types = component['types'];
        final name = component['longText'];
        if (types is! List || name is! String || name.trim().isEmpty) continue;
        for (final type in ['locality', 'country']) {
          if (types.contains(type)) locality[type] = name.trim();
        }
      }
    }
    final location = [
      locality['locality'],
      locality['country'],
    ].nonNulls.join(', ');
    final title = Semantics(
      header: true,
      child: Text(
        _stop.title,
        style: theme.textTheme.headlineSmall?.copyWith(
          fontWeight: FontWeight.w700,
          height: 1.15,
        ),
      ),
    );
    final badge = ratingLabel == null && reviewCount == null
        ? null
        : DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.nightAccentContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (ratingLabel != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          size: 18,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          ratingLabel,
                          semanticsLabel: l10n.ratingValue5(ratingLabel),
                        ),
                      ],
                    ),
                  if (reviewCount != null)
                    Text(
                      l10n.valueReviews2(context.localNumber(reviewCount)),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AppColors.muted,
                      ),
                    ),
                ],
              ),
            ),
          );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (!_isScheduleEvent && category.isNotEmpty) ...[
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.nightAccentContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Text(
                context.tr(category),
                style: theme.textTheme.labelMedium?.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (badge == null)
          title
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final largeText = MediaQuery.textScalerOf(context).scale(14) > 17;
              if (constraints.maxWidth < 304 || largeText) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [title, const SizedBox(height: 8), badge],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: title),
                  const SizedBox(width: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 120),
                    child: badge,
                  ),
                ],
              );
            },
          ),
        if (location.isNotEmpty) ...[
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on, size: 16, color: AppColors.primary),
              const SizedBox(width: 4),
              Expanded(
                child: Text(location, style: theme.textTheme.bodyMedium),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _address(String address) {
    return Card(
      color: AppColors.nightSurface,
      margin: EdgeInsets.zero,
      shape: _cardShape(),
      child: ListTile(
        leading: const Icon(
          Icons.location_on_outlined,
          color: AppColors.primary,
        ),
        title: Text(context.l10n.address),
        subtitle: Text(address),
        trailing: IconButton(
          tooltip: context.l10n.copyAddress,
          icon: const Icon(Icons.copy_outlined),
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: address));
            if (mounted) {
              showDemoSnackBar(context, context.l10n.addressCopiedToClipboard);
            }
          },
        ),
      ),
    );
  }

  Widget _placeActions({
    required String maps,
    required String phone,
    required String website,
    required bool canSave,
  }) {
    final l10n = context.l10n;
    final style = demoOutlinedButtonStyle().copyWith(
      foregroundColor: const WidgetStatePropertyAll(AppColors.ink),
      minimumSize: const WidgetStatePropertyAll(Size(0, 64)),
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      ),
    );
    Widget label(IconData icon, String text) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 22),
        const SizedBox(height: 4),
        Text(text, textAlign: TextAlign.center),
      ],
    );
    final actions = [
      if (maps.isNotEmpty)
        FilledButton(
          style: primaryFilledButtonStyle().copyWith(
            minimumSize: const WidgetStatePropertyAll(Size(0, 64)),
            padding: const WidgetStatePropertyAll(
              EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            ),
          ),
          onPressed: () => _open(maps),
          child: label(Icons.location_on_outlined, l10n.placeDetailsOpenMaps),
        ),
      if (phone.isNotEmpty)
        Tooltip(
          message: phone,
          child: OutlinedButton(
            style: style,
            onPressed: () => _open(phone, phone: true),
            child: label(Icons.call_outlined, l10n.placeDetailsCall),
          ),
        ),
      if (website.isNotEmpty)
        OutlinedButton(
          style: style,
          onPressed: () => _open(website),
          child: label(Icons.open_in_new, l10n.website),
        ),
      if (canSave)
        OutlinedButton(
          style: style,
          onPressed: _wishlistReady && !_saving ? _toggleSavedPlace : null,
          child: label(
            _saved ? Icons.bookmark : Icons.bookmark_border,
            _saved ? l10n.saved : l10n.save,
          ),
        ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final largeText = MediaQuery.textScalerOf(context).scale(14) > 17;
        final maxColumns = constraints.maxWidth < 304 || largeText ? 2 : 4;
        final columns = actions.length < maxColumns
            ? actions.length
            : maxColumns;
        final width = (constraints.maxWidth - 8 * (columns - 1)) / columns;
        return Column(
          children: [
            for (var start = 0; start < actions.length; start += columns) ...[
              if (start > 0) const SizedBox(height: 8),
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (index, action)
                        in actions.skip(start).take(columns).indexed) ...[
                      if (index > 0) const SizedBox(width: 8),
                      SizedBox(width: width, child: action),
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Future<void> _copyMapLink(String maps) async {
    final address = _stop.googleDetails?.address?.trim();
    await Clipboard.setData(
      ClipboardData(
        text: [
          _stop.title,
          if (address != null && address.isNotEmpty) address,
          maps,
        ].join('\n'),
      ),
    );
    if (mounted) {
      showDemoSnackBar(
        context,
        context.l10n.attractionDetailsMapLinkCopiedToClipboard,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = _stop.googleDetails;
    final photo = _gallery(details);
    final description = _stop.description.trim();
    final hasDescription =
        description.isNotEmpty &&
        description.replaceFirst(RegExp(r'\.$'), '') !=
            'Description unavailable';
    final hasSchedule = widget.stop.time.trim().isNotEmpty;
    final phone = details?.phone?.trim() ?? '';
    final website = details?.website?.trim() ?? '';
    final maps = details?.mapsUri?.trim() ?? '';
    final address = details?.address?.trim() ?? '';
    final canSave =
        _wishlistPlace != null &&
        AuthService().currentUser?.uid == _wishlistUser;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.nightCanvas,
      appBar: AppBar(
        backgroundColor: AppColors.nightCanvas,
        title: Text(l10n.placeDetailsTitle),
        actions: [
          if (maps.isNotEmpty)
            PopupMenuButton<String>(
              onSelected: _copyMapLink,
              itemBuilder: (context) => [
                PopupMenuItem(value: maps, child: Text(l10n.sharePlace)),
              ],
            ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                if (_loading) const LinearProgressIndicator(),
                if (photo != null) ...[photo, const SizedBox(height: 12)],
                _placeHeader(details),
                if (_stop.isGooglePlace) ...[
                  const SizedBox(height: 4),
                  const Text(
                    'Google Maps',
                    style: TextStyle(color: AppColors.muted),
                  ),
                ],
                if (maps.isNotEmpty ||
                    phone.isNotEmpty ||
                    website.isNotEmpty ||
                    canSave) ...[
                  const SizedBox(height: 12),
                  _placeActions(
                    maps: maps,
                    phone: phone,
                    website: website,
                    canSave: canSave,
                  ),
                ],
                if (_error case final error?)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          hasSchedule
                              ? l10n.valueYourScheduledTimeRemainsSaved(error)
                              : error,
                        ),
                        TextButton(
                          onPressed: _refresh,
                          child: Text(l10n.retry),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 12),
                if (hasSchedule) ...[_schedule(), const SizedBox(height: 8)],
                if (_isInterCityTravel)
                  _travelSuggestionsCard(context)
                else
                  _openingHours(),
                if (address.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _address(address),
                ],
                if (hasDescription) ...[
                  const SizedBox(height: 16),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.placeDetailsAbout,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(description),
                ],
                if (_stop.isGooglePlace) ...[
                  ...?details?.attributions.map(
                    (a) => _field(
                      'Source',
                      a['provider']?.toString() ?? 'Google Maps',
                      onTap: a['providerUri'] == null
                          ? null
                          : () => _open(a['providerUri'].toString()),
                    ),
                  ),
                ] else if (_stop.tips.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  ..._stop.tips.map(
                    (tip) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(tip),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
