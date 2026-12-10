import 'package:flutter/material.dart';
import '../../places/screens/attraction_list_screen.dart' show attractionCover;
import 'package:smart_travel_planner/core/theme/app_colors.dart';
import 'package:smart_travel_planner/features/assistant/models/assistant_message.dart';
import 'package:smart_travel_planner/features/auth/services/auth_service.dart';
import 'package:smart_travel_planner/features/places/screens/attraction_detail_page.dart';
import 'package:smart_travel_planner/features/places/services/place_wishlist_store.dart';
import 'package:smart_travel_planner/l10n/localized_labels.dart';
import 'package:smart_travel_planner/shared/utils/demo_feedback.dart';

class AssistantPlaceCard extends StatelessWidget {
  const AssistantPlaceCard({super.key, required this.place});

  final AssistantPlaceSuggestion place;

  String get _wishlistUserId => AuthService().currentUser?.uid ?? 'guest';

  Future<void> _showPlaceDetails(BuildContext context) async {
    demoHaptic();
    final attraction = place.attraction;
    final userId = _wishlistUserId;
    final wishlist = PlaceWishlistStore(userId);
    final savedPlaces = await wishlist.load();
    if (!context.mounted ||
        userId != _wishlistUserId ||
        ModalRoute.of(context)?.isCurrent == false) {
      return;
    }
    var saved = savedPlaces.any((item) => item.xid == attraction.xid);

    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => AttractionDetailPage(
          attraction: attraction,
          isSaved: saved,
          onToggleSaved: (place) async {
            if (userId != _wishlistUserId) return false;
            await wishlist.setSaved(place, saved: !saved);
            saved = !saved;
            return true;
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final attraction = place.attraction;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.nightSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06111827),
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Place Thumbnail
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 68,
              height: 68,
              child: attractionCover(attraction, compact: true),
            ),
          ),
          const SizedBox(width: 12),
          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        attraction.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    if (attraction.rating != null)
                      const Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: Colors.amber,
                      ),
                    if (attraction.rating != null)
                      Text(
                        attraction.rating!.toStringAsFixed(1),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: AppColors.ink,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  place.location,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: AppColors.muted),
                ),
                if (place.catalogDetails case final details?)
                  Text(
                    details,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                TextButton(
                  onPressed: () => _showPlaceDetails(context),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    minimumSize: const Size(48, 48),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                  child: Text(context.l10n.details),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
