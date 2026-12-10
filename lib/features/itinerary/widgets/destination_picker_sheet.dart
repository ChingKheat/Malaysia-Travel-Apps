import 'package:flutter/material.dart';
import 'package:smart_travel_planner/core/theme/app_colors.dart';
import 'package:smart_travel_planner/l10n/localized_labels.dart';
import 'package:smart_travel_planner/shared/data/malaysia_states.dart';

/// Result returned by [DestinationPickerSheet].
class DestinationPickerResult {
  const DestinationPickerResult._({
    required this.isMultiCity,
    required this.states,
  });

  factory DestinationPickerResult.single(String stateName) =>
      DestinationPickerResult._(isMultiCity: false, states: [stateName]);

  factory DestinationPickerResult.multi(List<String> stateNames) =>
      DestinationPickerResult._(isMultiCity: true, states: stateNames);

  final bool isMultiCity;
  final List<String> states;
}

const Map<String, String> _stateBannerAssets = {
  'Johor': 'assets/recognition/tan_hiok_nee.jpg',
  'Kedah': 'assets/recognition/explore_hero_langkawi.png',
  'Kelantan': 'assets/recognition/islamic_arts_museum.jpg',
  'Kuala Lumpur': 'assets/recognition/petronas.jpg',
  'Labuan': 'assets/recognition/desaru_beach.jpg',
  'Melaka': 'assets/recognition/kwai_chai_hong.jpg',
  'Negeri Sembilan': 'assets/recognition/perdana_botanical_gardens.jpg',
  'Pahang': 'assets/recognition/my_trips_cameron_highlands.png',
  'Penang': 'assets/recognition/community_hero_penang.png',
  'Perak': 'assets/recognition/kota_tinggi_waterfalls.jpg',
  'Perlis': 'assets/recognition/kl_forest_eco_park.jpg',
  'Putrajaya': 'assets/recognition/sultan_abu_bakar_mosque.jpg',
  'Sabah': 'assets/recognition/trip_schedule_malaysia.png',
  'Sarawak': 'assets/recognition/kl_bird_park.jpg',
  'Selangor': 'assets/recognition/batu_caves.jpg',
  'Terengganu': 'assets/recognition/puteri_harbour.jpg',
};

/// Modal bottom sheet for picking a single Malaysian state or toggling
/// Multi-City mode to select 2+ states in route order.
class DestinationPickerSheet extends StatefulWidget {
  const DestinationPickerSheet({
    super.key,
    required this.scrollController,
    required this.selectedDestination,
    required this.calculatedDays,
    this.initialMultiCityStates = const [],
    this.initialMultiCityMode = false,
  });

  final ScrollController scrollController;
  final String? selectedDestination;
  final int calculatedDays;
  final List<String> initialMultiCityStates;
  final bool initialMultiCityMode;

  @override
  State<DestinationPickerSheet> createState() => _DestinationPickerSheetState();
}

class _DestinationPickerSheetState extends State<DestinationPickerSheet> {
  late bool _multiCityMode;
  late List<String> _selectedMultiStates;

  @override
  void initState() {
    super.initState();
    _multiCityMode = widget.initialMultiCityMode;
    _selectedMultiStates = List<String>.from(widget.initialMultiCityStates);
  }

  void _handleStateTap(String stateName) {
    if (!_multiCityMode) {
      Navigator.pop(context, DestinationPickerResult.single(stateName));
      return;
    }
    setState(() {
      if (_selectedMultiStates.contains(stateName)) {
        _selectedMultiStates.remove(stateName);
      } else {
        _selectedMultiStates.add(stateName);
      }
    });
  }

  void _toggleMultiCityMode() {
    setState(() {
      _multiCityMode = !_multiCityMode;
      if (_multiCityMode &&
          _selectedMultiStates.isEmpty &&
          widget.selectedDestination != null &&
          malaysiaStates.contains(widget.selectedDestination)) {
        _selectedMultiStates.add(widget.selectedDestination!);
      }
    });
  }

  Widget _buildMultiCityBottomBar(BuildContext context) {
    final count = _selectedMultiStates.length;
    final days = widget.calculatedDays;
    final hasDayConflict = days > 0 && count > days;
    final canProceed = count >= 2 && !hasDayConflict;

    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        12 + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: AppColors.nightSurface,
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.10)),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (count == 0)
            Text(
              'Select 2 or more states to build your route',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.muted,
              ),
            )
          else ...[
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var i = 0; i < count; i++) ...[
                          if (i > 0)
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 6),
                              child: Icon(
                                Icons.arrow_forward_rounded,
                                size: 14,
                                color: AppColors.muted,
                              ),
                            ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.nightAccentContainer,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: AppColors.primary.withValues(alpha: 0.5),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${i + 1}. ${_selectedMultiStates[i]}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.primary,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                GestureDetector(
                                  onTap: () => setState(() {
                                    _selectedMultiStates.removeAt(i);
                                  }),
                                  child: const Icon(
                                    Icons.close_rounded,
                                    size: 14,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                if (count > 0) ...[
                  const SizedBox(width: 8),
                  TextButton(
                    onPressed: () =>
                        setState(() => _selectedMultiStates.clear()),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: const Size(0, 32),
                    ),
                    child: const Text(
                      'Clear',
                      style: TextStyle(fontSize: 12, color: AppColors.muted),
                    ),
                  ),
                ],
              ],
            ),
            if (hasDayConflict) ...[
              const SizedBox(height: 6),
              Text(
                'You have $days ${days == 1 ? 'day' : 'days'} — select at most $days states.',
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.warning,
                ),
              ),
            ] else if (count == 1) ...[
              const SizedBox(height: 6),
              const Text(
                'Pick at least 1 more state for a multi-city route',
                style: TextStyle(fontSize: 12, color: AppColors.muted),
              ),
            ],
          ],
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              key: const ValueKey('multi-city-proceed-btn'),
              onPressed: canProceed
                  ? () => Navigator.pop(
                      context,
                      DestinationPickerResult.multi(
                        List<String>.unmodifiable(_selectedMultiStates),
                      ),
                    )
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onNightAccent,
                disabledBackgroundColor: Colors.white.withValues(alpha: 0.08),
                disabledForegroundColor: AppColors.muted,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                count >= 2 ? 'Proceed ($count states)' : 'Proceed',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModeSegment({
    Key? buttonKey,
    required bool selected,
    required IconData icon,
    required String label,
    String? hint,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        key: buttonKey,
        borderRadius: BorderRadius.circular(9),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.nightAccentContainer
                : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? AppColors.primary : Colors.transparent,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 15,
                    color: selected ? AppColors.primary : AppColors.muted,
                  ),
                  const SizedBox(width: 6),
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected ? AppColors.primary : AppColors.muted,
                      ),
                    ),
                  ),
                ],
              ),
              if (hint != null) ...[
                const SizedBox(height: 2),
                Text(
                  hint,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: selected
                        ? AppColors.primary.withValues(alpha: 0.9)
                        : AppColors.muted.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDurationSuggestionBanner() {
    final days = widget.calculatedDays;
    final showLongTripSuggest = days >= 10 && !_multiCityMode;
    final showShortTripWarn = days > 0 && days <= 3 && _multiCityMode;

    if (!showLongTripSuggest && !showShortTripWarn) {
      return const SizedBox.shrink();
    }

    final accentColor = showShortTripWarn
        ? AppColors.warning
        : AppColors.primary;
    final bgColor = showShortTripWarn
        ? AppColors.warning.withValues(alpha: 0.12)
        : AppColors.nightAccentContainer;
    final message = showLongTripSuggest
        ? '$days-day trip · Ideal for a Multi-City route (2–4 states)'
        : '$days ${days == 1 ? 'day is' : 'days are'} tight for multi-city · Single State recommended';
    final actionLabel = showLongTripSuggest ? 'Switch' : 'Use Single';

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: accentColor.withValues(alpha: 0.4)),
        ),
        child: Row(
          children: [
            Icon(
              showShortTripWarn
                  ? Icons.info_outline_rounded
                  : Icons.route_outlined,
              size: 16,
              color: accentColor,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.ink,
                ),
              ),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: _toggleMultiCityMode,
              style: TextButton.styleFrom(
                foregroundColor: accentColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                minimumSize: const Size(0, 30),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                actionLabel,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = widget.calculatedDays;
    final singleHint = days > 0 && days < 4
        ? 'Best for $days ${days == 1 ? 'day' : 'days'}'
        : null;
    final multiHint = days >= 4 ? 'Great for $days days' : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
          child: Text(
            context.l10n.selectDestination,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withValues(alpha: 0.10)),
            ),
            child: Row(
              children: [
                _buildModeSegment(
                  selected: !_multiCityMode,
                  icon: Icons.place_outlined,
                  label: 'Single State',
                  hint: singleHint,
                  onTap: () {
                    if (_multiCityMode) _toggleMultiCityMode();
                  },
                ),
                const SizedBox(width: 4),
                _buildModeSegment(
                  buttonKey: const ValueKey('plan-multi-city-btn'),
                  selected: _multiCityMode,
                  icon: Icons.route_outlined,
                  label: 'Multi-City (2+)',
                  hint: multiHint,
                  onTap: () {
                    if (!_multiCityMode) _toggleMultiCityMode();
                  },
                ),
              ],
            ),
          ),
        ),
        _buildDurationSuggestionBanner(),
        Expanded(
          child: ListView.builder(
            controller: widget.scrollController,
            padding: const EdgeInsets.only(bottom: 16),
            itemCount: malaysiaStatesData.length,
            itemBuilder: (context, index) {
              final state = malaysiaStatesData[index];
              final multiOrder = _multiCityMode
                  ? _selectedMultiStates.indexOf(state.name) + 1
                  : 0;
              final isSelected = _multiCityMode
                  ? multiOrder > 0
                  : state.name == widget.selectedDestination;

              return Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                child: _StateBannerCard(
                  stateName: state.name,
                  bannerAsset: _stateBannerAssets[state.name],
                  isSelected: isSelected,
                  selectionOrder: multiOrder > 0 ? multiOrder : null,
                  onTap: () => _handleStateTap(state.name),
                ),
              );
            },
          ),
        ),
        if (_multiCityMode) _buildMultiCityBottomBar(context),
      ],
    );
  }
}

class _StateBannerCard extends StatefulWidget {
  const _StateBannerCard({
    required this.stateName,
    required this.bannerAsset,
    required this.isSelected,
    this.selectionOrder,
    required this.onTap,
  });

  final String stateName;
  final String? bannerAsset;
  final bool isSelected;
  final int? selectionOrder;
  final VoidCallback onTap;

  @override
  State<_StateBannerCard> createState() => _StateBannerCardState();
}

class _StateBannerCardState extends State<_StateBannerCard>
    with SingleTickerProviderStateMixin {
  OverlayEntry? _previewOverlay;
  late final AnimationController _previewController;
  late final Animation<double> _previewAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _previewController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
      reverseDuration: const Duration(milliseconds: 180),
    );
    _previewAnimation = CurvedAnimation(
      parent: _previewController,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    _previewController.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        _removeOverlay();
      }
    });
  }

  @override
  void dispose() {
    _removeOverlay();
    _previewController.dispose();
    super.dispose();
  }

  void _removeOverlay() {
    _previewOverlay?.remove();
    _previewOverlay = null;
  }

  void _showPreview() {
    if (widget.bannerAsset == null) return;
    if (_previewOverlay != null) {
      _previewController.forward();
      return;
    }

    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null || !renderBox.hasSize) return;

    final overlay = Overlay.of(context, rootOverlay: true);
    final size = MediaQuery.sizeOf(context);
    final startRect = renderBox.localToGlobal(Offset.zero) & renderBox.size;
    final targetWidth = (size.width - 40).clamp(260.0, 460.0);
    final targetHeight = (size.height * 0.45).clamp(240.0, 420.0);
    final endRect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: targetWidth,
      height: targetHeight,
    );

    _previewOverlay = OverlayEntry(
      builder: (context) => AnimatedBuilder(
        animation: _previewAnimation,
        builder: (context, _) {
          final t = _previewAnimation.value;
          final currentRect = Rect.lerp(startRect, endRect, t)!;
          final radius = 14.0 + (6.0 * t);

          return IgnorePointer(
            child: Material(
              color: Colors.black.withValues(alpha: 0.45 * t),
              child: Stack(
                children: [
                  Positioned.fromRect(
                    rect: currentRect,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(radius),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.25 * t),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.5 * t),
                            blurRadius: 24 * t,
                            offset: Offset(0, 12 * t),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(radius - 1.5),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              widget.bannerAsset!,
                              fit: BoxFit.cover,
                              excludeFromSemantics: true,
                              errorBuilder: (_, _, _) => const ColoredBox(
                                color: AppColors.nightSurface,
                              ),
                            ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withValues(alpha: 0.05),
                                    Colors.black.withValues(alpha: 0.82),
                                  ],
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(16 + (4 * t)),
                              child: Align(
                                alignment: Alignment.bottomLeft,
                                child: Text(
                                  widget.stateName,
                                  style: TextStyle(
                                    fontSize: 16 + (6 * t),
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );

    overlay.insert(_previewOverlay!);
    _previewController.forward(from: 0);
  }

  void _hidePreview() {
    if (_previewOverlay == null) return;
    _previewController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final borderColor = widget.isSelected
        ? AppColors.primary
        : _isHovered
        ? Colors.white.withValues(alpha: 0.45)
        : AppColors.line.withValues(alpha: 0.7);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) {
        setState(() => _isHovered = true);
        _showPreview();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _hidePreview();
      },
      child: GestureDetector(
        onLongPressStart: (_) => _showPreview(),
        onLongPressEnd: (_) => _hidePreview(),
        onLongPressCancel: _hidePreview,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () {
            _removeOverlay();
            widget.onTap();
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: borderColor,
                width: widget.isSelected || _isHovered ? 1.5 : 1.0,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: Stack(
                children: [
                  Positioned.fill(
                    child: widget.bannerAsset != null
                        ? Image.asset(
                            widget.bannerAsset!,
                            fit: BoxFit.cover,
                            excludeFromSemantics: true,
                            errorBuilder: (_, _, _) =>
                                const ColoredBox(color: AppColors.nightSurface),
                          )
                        : const ColoredBox(color: AppColors.nightSurface),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [
                            Colors.black.withValues(alpha: 0.8),
                            Colors.black.withValues(alpha: 0.35),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (widget.isSelected)
                    Positioned.fill(
                      child: ColoredBox(
                        color: AppColors.primary.withValues(alpha: 0.14),
                      ),
                    ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 80),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              widget.stateName,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: widget.isSelected
                                    ? AppColors.primary
                                    : Colors.white,
                              ),
                            ),
                          ),
                          if (widget.isSelected)
                            Container(
                              width: 26,
                              height: 26,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                              ),
                              child: widget.selectionOrder != null
                                  ? Text(
                                      '${widget.selectionOrder}',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w800,
                                        color: AppColors.onNightAccent,
                                      ),
                                    )
                                  : const Icon(
                                      Icons.check_rounded,
                                      size: 16,
                                      color: AppColors.onNightAccent,
                                    ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
