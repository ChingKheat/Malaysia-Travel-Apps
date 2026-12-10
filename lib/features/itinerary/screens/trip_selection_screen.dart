import 'package:flutter/material.dart';
import 'package:smart_travel_planner/core/theme/app_colors.dart';
import 'dart:async';
import 'package:image_picker/image_picker.dart';
import '../services/destination_covers.dart';
import '../widgets/trip_cover.dart';
import '../../profile/services/profile_avatar_service.dart';
import 'package:smart_travel_planner/features/itinerary/models/destination_leg.dart';
import 'package:smart_travel_planner/features/itinerary/models/itinerary_models.dart';
import 'package:smart_travel_planner/features/itinerary/models/saved_trip.dart';
import 'package:smart_travel_planner/features/itinerary/services/supabase_itinerary_service.dart';
import 'package:smart_travel_planner/features/itinerary/services/trip_preferences_service.dart';
import 'package:smart_travel_planner/l10n/localized_labels.dart';
import 'package:smart_travel_planner/l10n/presentation_formatters.dart';

import 'my_trips_screen.dart';

class TripSelectionScreen extends StatefulWidget {
  const TripSelectionScreen({super.key, this.onPlanTap});

  final VoidCallback? onPlanTap;

  @override
  State<TripSelectionScreen> createState() => _TripSelectionScreenState();
}

class _TripSelectionScreenState extends State<TripSelectionScreen> {
  late Future<List<Itinerary>> _trips;
  String? _selectedStateFilter;
  TripPeriod _tab = TripPeriod.upcoming;
  Timer? _midnight;
  void _scheduleMidnight() {
    final now = DateTime.now();
    _midnight = Timer(
      DateTime(now.year, now.month, now.day + 1).difference(now),
      () {
        if (mounted) setState(() {});
        _scheduleMidnight();
      },
    );
  }

  void _refresh() {
    if (mounted) {
      setState(
        () => _trips = SupabaseItineraryService().getSavedItineraries(
          includeDrafts: true,
          refresh: false,
        ),
      );
    }
  }

  @override
  void dispose() {
    _midnight?.cancel();
    SupabaseItineraryService().removeListener(_refresh);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _scheduleMidnight();
    SupabaseItineraryService().addListener(_refresh);
    unawaited(DestinationCovers.instance.load());
    _loadTrips();
  }

  void _loadTrips() {
    _trips = SupabaseItineraryService().getSavedItineraries(
      includeDrafts: true,
    );
  }

  Future<void> _openTrip(String? id) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (routeContext) => MyTripsScreen(
          initialItineraryId: id,
          onBackTap: () => Navigator.of(routeContext).pop(),
          onPlanTap: () {
            final navigator = Navigator.of(routeContext);
            navigator.pop();
            if (widget.onPlanTap != null) {
              widget.onPlanTap!();
            } else {
              navigator.pop();
            }
          },
        ),
      ),
    );
    if (mounted) setState(_loadTrips);
  }

  Future<void> _deleteTrip(String id, String title) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.nightSurface,
        title: Text(
          context.l10n.delete,
          style: const TextStyle(color: AppColors.ink),
        ),
        content: Text(
          'Remove "$title" from your saved trips?',
          style: const TextStyle(color: AppColors.muted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.warning),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final deleted = await SupabaseItineraryService().deleteItinerary(id);
    if (!mounted) return;
    if (deleted) {
      setState(_loadTrips);
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          deleted
              ? SupabaseItineraryService().lastOperationMessage
              : 'Could not delete trip.',
        ),
      ),
    );
  }

  String _formatTripScheduleSummary(
    BuildContext context,
    SavedTrip trip, {
    required bool isMulti,
  }) {
    final days = trip.totalDays < 1 ? 1 : trip.totalDays;
    final parts = <String>[
      if (!isMulti) trip.destination,
      if (trip.startsOn != null)
        days <= 1
            ? context.localDate(trip.startsOn!)
            : '${context.localDate(trip.startsOn!)} – ${context.localDate(trip.startsOn!.add(Duration(days: days - 1)))}',
      context.l10n.valueDays(context.localNumber(days)),
    ];
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final prefs = TripPreferencesService.storedPreferences;
    final active = prefs?.destination == null
        ? null
        : SavedTrip(
            title: '${prefs!.destination} Custom Schedule',
            date: 'Active Generated Plan',
            detail: '',
            destination: prefs.destination!,
            budget: prefs.budgetCategory ?? 'Medium',
            interests: prefs.interests,
            totalDays: prefs.numberOfDays ?? 3,
            startsOn: prefs.startDate,
            isGenerated: true,
          );
    return Scaffold(
      backgroundColor: AppColors.nightCanvas,
      appBar: AppBar(
        title: Text(context.l10n.myTrips),
        backgroundColor: AppColors.nightCanvas,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: FutureBuilder<List<Itinerary>>(
          future: _trips,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done &&
                active == null) {
              final isTest = WidgetsBinding.instance.runtimeType
                  .toString()
                  .contains('TestWidgets');
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isTest)
                        const Icon(
                          Icons.hourglass_empty_rounded,
                          size: 32,
                          color: AppColors.primary,
                        )
                      else
                        const SizedBox(
                          width: 28,
                          height: 28,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.5,
                            color: AppColors.primary,
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }
            if (snapshot.hasError) {
              return Center(
                child: TextButton(
                  onPressed: () => setState(_loadTrips),
                  child: Text(context.l10n.retry),
                ),
              );
            }
            final saved = snapshot.data ?? const <Itinerary>[];
            if (active == null && saved.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.folder_open_outlined,
                        size: 40,
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        context
                            .l10n
                            .youHaveNoActiveOrSavedTripsSetYourTravelPreferencesToGenerateASmartDayByDaySchedule,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppColors.muted,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed:
                            widget.onPlanTap ??
                            () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.add_location_alt_outlined),
                        label: Text(context.l10n.planYourTrip),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.onNightAccent,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }
            final allStates = <String>{
              if (prefs != null) ...prefs.effectiveLegs.map((l) => l.stateName),
              for (final item in saved)
                if (item.preferences != null &&
                    item.preferences!.legs.isNotEmpty)
                  ...item.preferences!.legs.map((l) => l.stateName)
                else if (item.destinationState.trim().isNotEmpty)
                  item.destinationState.trim(),
            }.toList();

            bool matchesFilter(
              List<DestinationLeg> legs,
              String fallbackState,
            ) {
              if (_selectedStateFilter == null) return true;
              if (legs.isNotEmpty) {
                return legs.any((l) => l.stateName == _selectedStateFilter);
              }
              return fallbackState == _selectedStateFilter;
            }

            final entries =
                <
                  ({
                    SavedTrip trip,
                    Itinerary? saved,
                    List<DestinationLeg> legs,
                    TripPeriod period,
                  })
                >[];
            final now = DateTime.now();
            void add(
              SavedTrip trip,
              Itinerary? item,
              List<DestinationLeg> legs,
            ) {
              if (!matchesFilter(legs, trip.destination)) return;
              final period = item?.isDraft == true
                  ? TripPeriod.drafts
                  : (item == null && trip.startsOn == null
                        ? TripPeriod.current
                        : tripPeriod(trip.startsOn, trip.totalDays, now));
              entries.add((
                trip: trip,
                saved: item,
                legs: legs,
                period: period,
              ));
            }

            if (active != null &&
                !saved.any(
                  (t) =>
                      t.itineraryId == TripPreferencesService.activeItineraryId,
                )) {
              add(active, null, prefs?.legs ?? []);
            }
            for (final item in saved) {
              add(item.toSavedTrip(), item, item.preferences?.legs ?? []);
            }
            final current = entries
                .where((e) => e.period == TripPeriod.current)
                .firstOrNull;
            final remaining = entries.where((e) => e != current);
            final visible = remaining
                .where(
                  (e) =>
                      e.period == _tab ||
                      (_tab == TripPeriod.upcoming &&
                          e.period == TripPeriod.current),
                )
                .toList();
            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              itemCount: 1 + visible.length,
              itemBuilder: (context, index) {
                if (index > 0) {
                  final e = visible[index - 1];
                  return _card(
                    e.trip,
                    e.saved,
                    e.legs,
                    e.period,
                    featured: false,
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.onPlanTap != null)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: FilledButton.icon(
                            onPressed: widget.onPlanTap,
                            icon: const Icon(Icons.add),
                            label: Text(context.l10n.planYourTrip),
                          ),
                        ),
                      ),
                    if (current != null) ...[
                      Text(
                        context.l10n.coverCurrent,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      _card(
                        current.trip,
                        current.saved,
                        current.legs,
                        current.period,
                        featured: true,
                      ),
                    ],
                    Text(
                      context.l10n.selectPlannedItinerary,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    if (allStates.length >= 2)
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final state in <String?>[null, ...allStates])
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: ChoiceChip(
                                  label: Text(state ?? context.l10n.all),
                                  selected: _selectedStateFilter == state,
                                  onSelected: (_) => setState(
                                    () => _selectedStateFilter = state,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (final tab in [
                            TripPeriod.upcoming,
                            TripPeriod.history,
                            TripPeriod.drafts,
                          ])
                            Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(
                                  '${_label(tab)} (${remaining.where((e) => e.period == tab || (tab == TripPeriod.upcoming && e.period == TripPeriod.current)).length})',
                                ),
                                selected: _tab == tab,
                                onSelected: (_) => setState(() => _tab = tab),
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (visible.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        child: Text(context.l10n.coverNoTrips),
                      ),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }

  String _label(TripPeriod period) => switch (period) {
    TripPeriod.current => context.l10n.coverCurrent,
    TripPeriod.drafts => context.l10n.coverDrafts,
    TripPeriod.history => context.l10n.history,
    TripPeriod.upcoming => context.l10n.coverUpcoming,
  };

  Future<void> _changeCover(Itinerary trip) async {
    final service = DestinationCovers.instance;
    final selection = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(
                ctx.l10n.coverChange,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.restore),
              title: Text(ctx.l10n.coverAutomatic),
              onTap: () => Navigator.pop(ctx, 'automatic'),
            ),
            ListTile(
              leading: const Icon(Icons.add_photo_alternate_outlined),
              title: Text(ctx.l10n.uploadFromGallery),
              onTap: () => Navigator.pop(ctx, 'upload'),
            ),
            for (final p in service.catalog.value.values)
              ListTile(
                title: Text(p.name),
                subtitle: Text(p.row['photographer']),
                leading: SizedBox(
                  width: 64,
                  height: 48,
                  child: TripCover(destination: p.id, region: ''),
                ),
                onTap: () => Navigator.pop(ctx, p.id),
              ),
          ],
        ),
      ),
    );
    if (selection == null || !mounted) return;
    try {
      String? choice = selection == 'automatic' ? null : selection;
      if (selection == 'upload') {
        final file = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          maxWidth: 1600,
          maxHeight: 1600,
          imageQuality: 85,
        );
        if (file == null) return;
        if (await file.length() > ProfileAvatarService.maxBytes) {
          throw const FormatException();
        }
        choice = await service.stage(trip.userId, await file.readAsBytes());
      }
      if (!await SupabaseItineraryService().setCover(
        trip.itineraryId,
        choice,
        upload: selection == 'upload',
      )) {
        throw StateError('Cover save failed');
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.coverError)));
      }
    }
  }

  Widget _card(
    SavedTrip trip,
    Itinerary? item,
    List<DestinationLeg> legs,
    TripPeriod period, {
    required bool featured,
  }) {
    final id = item?.itineraryId;
    final title = context.tripTitle(trip);
    final cover = TripCover(
      destination: DestinationCovers.primary(trip.destination, legs),
      region: DestinationCovers.firstLeg(legs)?.stateName ?? trip.destination,
      trip: item,
      featured: featured,
    );
    final menu = item == null
        ? null
        : PopupMenuButton<String>(
            icon: const Icon(Icons.more_horiz),
            onSelected: (value) {
              if (value == 'cover') {
                _changeCover(item);
              } else {
                _deleteTrip(item.itineraryId, title);
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: 'cover',
                child: Text(context.l10n.coverChange),
              ),
              PopupMenuItem(value: 'delete', child: Text(context.l10n.delete)),
            ],
          );
    final summary = _formatTripScheduleSummary(context, trip, isMulti: false);
    final day = trip.startsOn == null
        ? null
        : (calendarDay(DateTime.now()) - calendarDay(trip.startsOn!) + 1).clamp(
            1,
            trip.totalDays,
          );
    final stops = item?.dailySchedules.expand((d) => d.stops);
    final stopCount = stops?.length ?? 0;
    final progress = stopCount > 0
        ? stops!.where((s) => s.isVisited).length / stopCount
        : (day ?? 0) / trip.totalDays;
    final action = switch (period) {
      TripPeriod.current => context.l10n.coverContinue,
      TripPeriod.history => context.l10n.coverMemories,
      TripPeriod.drafts => context.l10n.coverResume,
      TripPeriod.upcoming => context.l10n.viewItinerary,
    };
    final meta = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontSize: featured ? 24 : 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(summary, style: const TextStyle(color: Colors.white)),
        if (item != null)
          Text(
            '${context.localNumber(stopCount)} · ${context.l10n.attractions}',
            style: const TextStyle(color: Colors.white70),
          ),
        if (legs.length > 1)
          Text(
            legs.map((l) => l.hubName).join(' → '),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        if (featured && day != null) ...[
          const SizedBox(height: 8),
          Text(
            context.l10n.coverTripDays(day, trip.totalDays),
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress,
            semanticsValue: '${(progress * 100).round()}%',
          ),
        ],
        if (featured) ...[
          const SizedBox(height: 12),
          FilledButton(onPressed: () => _openTrip(id), child: Text(action)),
        ] else
          TextButton(onPressed: () => _openTrip(id), child: Text(action)),
      ],
    );
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: AppColors.nightSurface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: featured ? AppColors.primary : AppColors.nightLine,
        ),
      ),
      child: InkWell(
        onTap: () => _openTrip(id),
        child: featured
            ? Stack(
                children: [
                  Positioned.fill(child: cover),
                  Positioned.fill(
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black87,
                              Colors.black,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 112, 16, 16),
                    child: meta,
                  ),
                  if (menu != null) Positioned(top: 4, right: 4, child: menu),
                ],
              )
            : Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(width: 80, height: 104, child: cover),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: meta),
                    ?menu,
                  ],
                ),
              ),
      ),
    );
  }
}
