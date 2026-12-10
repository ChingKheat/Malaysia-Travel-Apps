import 'package:smart_travel_planner/l10n/localized_labels.dart';
import 'package:smart_travel_planner/l10n/presentation_formatters.dart';
import 'package:flutter/material.dart';

import 'package:smart_travel_planner/core/theme/app_colors.dart';
import 'package:smart_travel_planner/core/theme/app_decorations.dart';
import 'package:smart_travel_planner/features/itinerary/services/scheduling_engine.dart';
import 'package:smart_travel_planner/features/places/models/google_place_details.dart';
import 'package:smart_travel_planner/features/places/services/google_places_service.dart';
import 'package:smart_travel_planner/features/places/widgets/google_place_image.dart';
import 'package:smart_travel_planner/shared/models/travel_stop.dart';
import 'package:smart_travel_planner/shared/utils/demo_feedback.dart';
import 'package:smart_travel_planner/shared/widgets/demo_tap.dart';

class StopCard extends StatelessWidget {
  const StopCard({super.key, required this.stop, required this.onTap});

  final TravelStop stop;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DemoTapCard(
      onTap: onTap,
      margin: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: cardDecoration(),
        child: Row(
          children: [
            StopThumbnail(stop: stop),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _StopTitle(
                    key: ValueKey('stop-title-${stop.placeId ?? stop.title}'),
                    stop: stop,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    [
                      context.scheduledTime(stop.time),
                      if (stop.visitMinutes > 0 && stop.time.contains(' - '))
                        context.l10n.valueMin(
                          context.localNumber(stop.visitMinutes),
                        ),
                    ].join(' · '),
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          stop.note,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      if (!stop.isGooglePlace && stop.photoUrls.length > 1) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.photo_library_outlined,
                                size: 11,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                '${stop.photoUrls.length}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

class ItineraryTimelineRow extends StatelessWidget {
  const ItineraryTimelineRow({
    super.key,
    required this.stop,
    required this.travelMode,
    required this.onTap,
    this.isFirst = true,
    this.isLast = true,
  });

  final TravelStop stop;
  final String? travelMode;
  final VoidCallback onTap;
  final bool isFirst;
  final bool isLast;

  int? _clockMinutes(String value) {
    try {
      final minutes = SchedulingEngine.parseClock(value);
      return minutes >= 0 && minutes < 1440 ? minutes : null;
    } on FormatException {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final times = stop.time.split(' - ');
    final start = _clockMinutes(times.first);
    final end = times.length == 2 ? _clockMinutes(times.last) : null;
    final startsNextDay = times.first.contains('(+1 day)');
    final endsNextDay = times.length == 2 && times.last.contains('(+1 day)');
    final slotMinutes = start != null && end != null
        ? end -
              start +
              ((endsNextDay && !startsNextDay) || end < start ? 1440 : 0)
        : null;
    // Saved intercity stops store the buffer as visitMinutes and the journey
    // as travelMinutes. Their scheduled slot already includes both.
    final intercity =
        stop.category == 'Transit' && stop.title.startsWith('Travel: ');
    final duration =
        slotMinutes ?? (intercity ? stop.travelMinutes : stop.visitMinutes);
    final intercityMode = intercity
        ? stop.note.replaceFirst(' (Est.)', '').trim()
        : '';
    final transport = stop.inboundMode ?? travelMode;
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final largeText = MediaQuery.textScalerOf(context).scale(14) > 21;
    final secondary = theme.textTheme.bodySmall?.copyWith(
      color: AppColors.muted,
    );

    final time = start == null
        ? context.scheduledTime(times.first)
        : MaterialLocalizations.of(context).formatTimeOfDay(
            TimeOfDay(hour: start ~/ 60, minute: start % 60),
            alwaysUse24HourFormat: true,
          );
    final timeLabel = Text(
      time,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: AppColors.ink,
        fontWeight: FontWeight.w600,
      ),
    );
    final showThumbnail = !largeText && MediaQuery.sizeOf(context).width >= 360;
    final card = Material(
      color: AppColors.nightSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.nightLine),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          demoHaptic();
          onTap();
        },
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.all(8),
          child: Row(
            children: [
              if (showThumbnail) ...[
                StopThumbnail(stop: stop, size: 64),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StopTitle(
                      key: ValueKey('stop-title-${stop.placeId ?? stop.title}'),
                      stop: stop,
                    ),
                    if (duration > 0 && times.length == 2) ...[
                      const SizedBox(height: 4),
                      Text(
                        [
                          l10n.valueMin(context.localNumber(duration)),
                          if (intercity && stop.travelIsEstimated)
                            l10n.todayPlanPlanningEstimate,
                          if (endsNextDay || startsNextDay)
                            l10n.transferNextDay,
                        ].join(' · '),
                        style: secondary,
                      ),
                    ],
                    if (intercityMode.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(intercityMode, style: secondary),
                    ],
                    if (!intercity && stop.travelMinutes > 0) ...[
                      const SizedBox(height: 4),
                      Text(
                        [
                          if (transport != null)
                            transport == 'E-hailing'
                                ? l10n.planHailing
                                : context.tr(transport),
                          l10n.valueMin(
                            context.localNumber(stop.travelMinutes),
                          ),
                          if (stop.travelIsEstimated)
                            l10n.todayPlanPlanningEstimate,
                        ].join(' · '),
                        style: secondary,
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, size: 18, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );

    if (largeText) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [timeLabel, const SizedBox(height: 4), card],
        ),
      );
    }

    final timeWidth = (MediaQuery.textScalerOf(context).scale(14) * 3.6).clamp(
      48.0,
      76.0,
    );
    return Stack(
      children: [
        if (!isFirst || !isLast)
          PositionedDirectional(
            start: timeWidth + 9,
            top: isFirst ? 24 : 0,
            bottom: isLast ? null : 0,
            height: isLast ? 24 : null,
            child: const VerticalDivider(
              width: 2,
              thickness: 2,
              color: AppColors.nightLine,
            ),
          ),
        PositionedDirectional(
          start: timeWidth + 4,
          top: 18,
          child: Container(
            width: 12,
            height: 12,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: timeWidth,
                child: Padding(
                  padding: const EdgeInsets.only(top: 14),
                  child: timeLabel,
                ),
              ),
              const SizedBox(width: 24),
              Expanded(child: card),
            ],
          ),
        ),
      ],
    );
  }
}

class _StopTitle extends StatefulWidget {
  const _StopTitle({super.key, required this.stop});

  final TravelStop stop;

  @override
  State<_StopTitle> createState() => _StopTitleState();
}

class _StopTitleState extends State<_StopTitle> {
  late final Future<GooglePlaceDetails?>? _details =
      widget.stop.isGooglePlace &&
          (widget.stop.title.trim().isEmpty ||
              widget.stop.title == 'Saved Google place' ||
              widget.stop.title == 'Attraction') &&
          widget.stop.placeId != null
      ? GooglePlacesService().fetchDetails(widget.stop.placeId!, basic: true)
      : null;

  @override
  Widget build(BuildContext context) {
    final stop = widget.stop;
    final knownTitle =
        stop.title.trim().isNotEmpty &&
        stop.title != 'Saved Google place' &&
        !(stop.title == 'Attraction' && stop.isGooglePlace);
    final title = knownTitle ? stop.title : null;
    if (title != null) return _text(title);
    if (_details == null) return _text(context.l10n.placeDetailsAreUnavailable);
    return FutureBuilder<GooglePlaceDetails?>(
      future: _details,
      builder: (context, snapshot) {
        final fetchedName = snapshot.data?.name?.trim();
        return _text(
          fetchedName != null && fetchedName.isNotEmpty
              ? fetchedName
              : context.l10n.placeDetailsAreUnavailable,
        );
      },
    );
  }

  Widget _text(String value) => Text(
    value,
    style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.ink),
  );
}

class StopThumbnail extends StatelessWidget {
  const StopThumbnail({super.key, required this.stop, this.size = 58});

  final TravelStop stop;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: stop.color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(14),
      ),
      child: stop.isGooglePlace && stop.placeId != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: _GoogleStopThumbnail(
                key: ValueKey(stop.placeId),
                placeId: stop.placeId!,
                photo: stop.googleDetails?.photos.firstOrNull,
                requestWidth: size > 64 ? 320 : 160,
                fallback: Icon(stop.icon, color: stop.color, size: 28),
              ),
            )
          : stop.primaryPhotoUrl != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.network(
                stop.primaryPhotoUrl!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(stop.icon, color: stop.color, size: 28),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: stop.color,
                      ),
                    ),
                  );
                },
              ),
            )
          : Icon(stop.icon, color: stop.color, size: 28),
    );
  }
}

class _GoogleStopThumbnail extends StatefulWidget {
  const _GoogleStopThumbnail({
    super.key,
    required this.placeId,
    required this.photo,
    required this.requestWidth,
    required this.fallback,
  });

  final String placeId;
  final GooglePlacePhoto? photo;
  final int requestWidth;
  final Widget fallback;

  @override
  State<_GoogleStopThumbnail> createState() => _GoogleStopThumbnailState();
}

class _GoogleStopThumbnailState extends State<_GoogleStopThumbnail> {
  final _service = GooglePlacesService();
  late final Future<GooglePlaceDetails?>? _details = widget.photo == null
      ? _service.fetchDetails(widget.placeId, basic: true)
      : null;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<GooglePlaceDetails?>(
      future: _details,
      builder: (context, snapshot) {
        final photo = widget.photo ?? snapshot.data?.photos.firstOrNull;
        if (photo == null) return widget.fallback;
        return GooglePlaceImage(
          placeId: widget.placeId,
          photo: photo,
          service: _service,
          requestWidth: widget.requestWidth,
          compactAttribution: true,
          autoLoad: true,
          fill: true,
          fallback: widget.fallback,
        );
      },
    );
  }
}
