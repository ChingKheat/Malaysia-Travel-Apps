import 'dart:io';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/localized_labels.dart';
import '../../../shared/models/attraction.dart';
import '../../auth/services/auth_service.dart';
import '../../places/utils/attraction_image_resolver.dart';
import '../services/destination_covers.dart';
import '../models/itinerary_models.dart';

class TripCover extends StatelessWidget {
  const TripCover({
    super.key,
    required this.destination,
    required this.region,
    this.trip,
    this.featured = false,
  });
  final String destination, region;
  final Itinerary? trip;
  final bool featured;

  @override
  Widget build(BuildContext context) {
    final service = DestinationCovers.instance;
    final width = featured ? 1080 : 256;
    final fallback = ColoredBox(
      color: AppColors.nightAccentContainer,
      child: Center(
        child: Icon(
          Icons.map_outlined,
          color: AppColors.primary,
          size: featured ? 64 : 32,
        ),
      ),
    );
    return ValueListenableBuilder<Map<String, CoverPhoto>>(
      valueListenable: service.catalog,
      builder: (context, catalog, _) {
        final candidates =
            <
              ({
                ImageProvider? image,
                String? path,
                String? hash,
                String? owner,
                String? credit,
              })
            >[];
        final seen = <String>{};
        void addPhoto(CoverPhoto? p) {
          if (p == null || !seen.add(p.hash)) return;
          candidates.add((
            image: p.asset == null ? null : AssetImage(p.asset!),
            path: p.path,
            hash: p.hash,
            owner: null,
            credit: [
              p.row['attribution'],
              p.row['source_url'],
              p.row['license_url'],
            ].join('\n'),
          ));
        }

        void addLibrary(String? id) {
          if (id == null) return;
          addPhoto(catalog[id]);
          addPhoto(service.bundled(id));
        }

        final t = trip;
        final choice = t?.coverChoice;
        if (t != null && choice != null) {
          if (DestinationCovers.privatePath(t.userId, choice)) {
            if (AuthService().currentUser?.uid == t.userId) {
              candidates.add((
                image: null,
                path: choice,
                hash: choice.split('/').last.split('.').first,
                owner: t.userId,
                credit: null,
              ));
            }
          } else {
            addLibrary(choice);
          }
        }
        addLibrary(destination);
        if (t != null) {
          for (final day in t.dailySchedules) {
            for (final stop in day.stops) {
              final place = Attraction(
                xid: stop.placeId,
                name: stop.placeName,
                category: stop.category,
                latitude: stop.latitude,
                longitude: stop.longitude,
              );
              final asset = AttractionImageResolver.resolveAsset(place);
              final credit = AttractionImageResolver.photoCredit(place);
              if (asset != null && credit != null && seen.add(asset)) {
                final license = credit.license.split(' ');
                final link = license.length == 3
                    ? 'https://creativecommons.org/licenses/${license[1].toLowerCase()}/${license.last}/'
                    : 'https://creativecommons.org/publicdomain/zero/1.0/';
                candidates.add((
                  image: AssetImage(asset),
                  path: null,
                  hash: null,
                  owner: null,
                  credit:
                      '${credit.author} · ${credit.license}\n${credit.source}\n$link',
                ));
                break;
              }
            }
            if (candidates.any((c) => c.path == null)) break;
          }
        }
        addLibrary(
          DestinationCovers.regional(region) ??
              DestinationCovers.canonical(region),
        );
        Widget render(int index) {
          if (index >= candidates.length) return fallback;
          final c = candidates[index];
          Widget photo(ImageProvider provider) => Image(
            image: ResizeImage.resizeIfNeeded(width, null, provider),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => render(index + 1),
            frameBuilder: (_, child, frame, _) => frame == null
                ? fallback
                : Stack(
                    fit: StackFit.expand,
                    children: [
                      child,
                      if (c.credit != null)
                        Align(
                          alignment: Alignment.topLeft,
                          child: IconButton.filledTonal(
                            tooltip: context.l10n.coverPhotoCredit,
                            iconSize: 16,
                            icon: const Icon(Icons.info_outline),
                            onPressed: () => showDialog<void>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: Text(ctx.l10n.coverPhotoCredit),
                                content: SingleChildScrollView(
                                  child: SelectableText(c.credit!),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: Text(ctx.l10n.close),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
          );
          if (c.image != null) return photo(c.image!);
          return _DiskCover(
            key: ValueKey('${c.owner}:${c.hash}'),
            load: () => service.imageFile(
              c.owner == null ? 'destination-covers' : 'trip-covers',
              c.path!,
              c.hash!,
              uid: c.owner,
            ),
            builder: (file) =>
                file == null ? render(index + 1) : photo(FileImage(file)),
          );
        }

        return render(0);
      },
    );
  }
}

class _DiskCover extends StatefulWidget {
  const _DiskCover({super.key, required this.load, required this.builder});
  final Future<File?> Function() load;
  final Widget Function(File?) builder;
  @override
  State<_DiskCover> createState() => _DiskCoverState();
}

class _DiskCoverState extends State<_DiskCover> {
  late final Future<File?> file = widget.load();
  @override
  Widget build(BuildContext context) => FutureBuilder<File?>(
    future: file,
    builder: (_, snapshot) => widget.builder(snapshot.data),
  );
}
