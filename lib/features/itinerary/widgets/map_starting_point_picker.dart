import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gm;
import 'package:latlong2/latlong.dart';
import 'package:smart_travel_planner/features/places/services/google_places_service.dart';
import 'package:smart_travel_planner/l10n/localized_labels.dart';
import 'package:smart_travel_planner/shared/data/malaysia_states.dart';
import 'package:smart_travel_planner/shared/models/travel_stop.dart';
import 'package:smart_travel_planner/shared/services/map_bootstrap.dart';

/// Full-screen map picker allowing the user to search or pan/tap to choose a
/// daily starting point without typing raw coordinates.
class MapStartingPointPicker extends StatefulWidget {
  const MapStartingPointPicker({
    super.key,
    this.destinationState,
    this.initialLabel,
    this.places,
  });

  final String? destinationState;
  final String? initialLabel;
  final GooglePlacesService? places;

  @override
  State<MapStartingPointPicker> createState() => _MapStartingPointPickerState();
}

class _MapStartingPointPickerState extends State<MapStartingPointPicker> {
  late final Future<bool> _ready = ensureGoogleMapReady();
  late final GooglePlacesService _places =
      widget.places ?? GooglePlacesService();
  late final TextEditingController _labelController = TextEditingController(
    text: (widget.initialLabel ?? '').trim(),
  );
  gm.GoogleMapController? _mapController;
  late gm.LatLng _selected = _initialCenter(widget.destinationState);
  bool _locating = false;
  bool _searching = false;
  String? _searchError;
  List<TravelStop> _matches = const [];
  TravelStop? _pickedPlace;

  static gm.LatLng _initialCenter(String? state) {
    if (state != null) {
      for (final item in malaysiaStatesData) {
        if (item.name == state) {
          final center = item.browseCenter;
          return gm.LatLng(center.latitude, center.longitude);
        }
      }
    }
    // Default to Kuala Lumpur city center when no destination is selected yet.
    return const gm.LatLng(3.1468, 101.7113);
  }

  @override
  void initState() {
    super.initState();
    if (_labelController.text.trim().length >= 2) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _searchPlace());
    }
  }

  @override
  void dispose() {
    _labelController.dispose();
    _mapController?.dispose();
    super.dispose();
  }

  Future<void> _searchPlace() async {
    final query = _labelController.text.trim();
    if (query.length < 2 || _searching) return;
    FocusScope.of(context).unfocus();
    setState(() {
      _searching = true;
      _searchError = null;
    });

    // Restrict search to the selected destination state when one is set.
    final targetState = widget.destinationState;
    final raw = await _places.searchPlannerPlaces(
      query: query,
      state: targetState,
    );

    if (!mounted) return;
    final stops = [
      for (final place in raw)
        if (targetState == null ||
            GooglePlacesService.addressMatchesState(
              place['formattedAddress'],
              targetState,
            ))
          GooglePlacesService.convertGooglePlaceToStop(
            place: place,
            timeRange: '',
            durationLabel: '0 min',
          ),
    ];

    setState(() {
      _searching = false;
      _matches = stops;
      if (stops.isEmpty) {
        _searchError =
            _places.lastError ??
            (targetState != null && raw.isNotEmpty
                ? context.l10n.planChoosePlaceInState(targetState)
                : context.l10n.planNoPlaces);
      }
    });

    if (stops.isNotEmpty) {
      await _selectStop(stops.first);
    }
  }

  Future<void> _selectStop(TravelStop stop) async {
    final target = gm.LatLng(stop.latitude, stop.longitude);
    setState(() {
      _pickedPlace = stop;
      _selected = target;
      _labelController.text = stop.title;
      _matches = const [];
      _searchError = null;
    });
    await _mapController?.animateCamera(
      gm.CameraUpdate.newLatLngZoom(target, 16),
    );
  }

  Future<void> _centerOnCurrentLocation() async {
    if (_locating) return;
    setState(() => _locating = true);
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return;
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          timeLimit: Duration(seconds: 10),
        ),
      );
      final target = gm.LatLng(position.latitude, position.longitude);
      if (!mounted) return;
      setState(() {
        _pickedPlace = null;
        _selected = target;
      });
      await _mapController?.animateCamera(
        gm.CameraUpdate.newLatLngZoom(target, 16),
      );
    } catch (_) {
      // Keep the current map center if GPS is unavailable.
    } finally {
      if (mounted) setState(() => _locating = false);
    }
  }

  bool get _isOutsideState {
    final targetState = widget.destinationState;
    if (targetState == null) return false;
    return nearestMalaysiaState(
          LatLng(_selected.latitude, _selected.longitude),
        ) !=
        targetState;
  }

  void _confirm() {
    final l = context.l10n;
    if (_isOutsideState) {
      setState(() {
        _searchError = l.planChoosePlaceInState(widget.destinationState!);
      });
      return;
    }
    final rawName = _labelController.text.trim();
    final title = rawName.isEmpty ? l.planMapPickerDefaultName : rawName;
    final picked = _pickedPlace;
    final stop = TravelStop(
      title: title,
      time: '',
      note: picked?.note.isNotEmpty == true ? picked!.note : 'Custom starting point',
      description: '',
      duration: '0 min',
      openingHours: '',
      tips: const [],
      icon: Icons.place_outlined,
      color: Theme.of(context).colorScheme.primary,
      placeId: picked?.placeId,
      latitude: _selected.latitude,
      longitude: _selected.longitude,
      category: 'Starting Point',
      isIndoor: true,
      dataSource: picked?.dataSource ?? 'local',
    );
    Navigator.of(context).pop(stop);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(l.planPickOnMap),
        actions: [
          IconButton(
            tooltip: l.planUseCurrentLocation,
            onPressed: _locating ? null : _centerOnCurrentLocation,
            icon: _locating
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.my_location),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder<bool>(
              future: _ready,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.data != true) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        l.googleMapsIsNotConfiguredForThisPlatformYetYourSavedPlacesRemainAvailableInTheList,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    gm.GoogleMap(
                      initialCameraPosition: gm.CameraPosition(
                        target: _selected,
                        zoom: 14,
                      ),
                      onMapCreated: (controller) => _mapController = controller,
                      onCameraMove: (position) {
                        setState(() => _selected = position.target);
                      },
                      onTap: (target) {
                        setState(() {
                          _pickedPlace = null;
                          _selected = target;
                        });
                        _mapController?.animateCamera(
                          gm.CameraUpdate.newLatLng(target),
                        );
                      },
                      myLocationButtonEnabled: false,
                      mapToolbarEnabled: false,
                      zoomControlsEnabled: false,
                    ),
                    IgnorePointer(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 32),
                        child: Icon(
                          Icons.location_on,
                          size: 40,
                          color: colors.primary,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border(top: BorderSide(color: colors.outlineVariant)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l.planMapPickerHelp,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _labelController,
                    textInputAction: TextInputAction.search,
                    textCapitalization: TextCapitalization.words,
                    onSubmitted: (_) => _searchPlace(),
                    decoration: InputDecoration(
                      labelText: l.planManualOriginName,
                      hintText: l.planMapPickerDefaultName,
                      suffixIcon: _searching
                          ? const Padding(
                              padding: EdgeInsets.all(12),
                              child: SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : IconButton(
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).searchFieldLabel,
                              onPressed: _searchPlace,
                              icon: const Icon(Icons.search),
                            ),
                    ),
                  ),
                  if (_searchError != null || _isOutsideState) ...[
                    const SizedBox(height: 8),
                    Text(
                      _searchError ??
                          l.planChoosePlaceInState(widget.destinationState!),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.error,
                      ),
                    ),
                  ],
                  if (_matches.length > 1) ...[
                    const SizedBox(height: 8),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 136),
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: _matches.length,
                        itemBuilder: (context, index) {
                          final match = _matches[index];
                          return ListTile(
                            dense: true,
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.place_outlined, size: 20),
                            title: Text(match.title),
                            subtitle: match.note.isNotEmpty
                                ? Text(
                                    match.note,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )
                                : null,
                            onTap: () => _selectStop(match),
                          );
                        },
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    '${_selected.latitude.toStringAsFixed(5)}, '
                    '${_selected.longitude.toStringAsFixed(5)}',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _isOutsideState ? null : _confirm,
                    child: Text(l.planConfirmStartingPoint),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
