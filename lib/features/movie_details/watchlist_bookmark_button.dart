import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/models/movie.dart';
import 'package:movies_app/core/theme/app_theme.dart';
import 'package:movies_app/core/widgets/firebase_services.dart';

class WatchlistBookmarkButton extends StatelessWidget {
  final Movie movie;

  const WatchlistBookmarkButton({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: FirebaseServices.getUserStream(),
      builder: (context, snapshot) {
        final data = snapshot.data?.data() ?? {};
        final List watchlist = data['watchlist'] ?? [];

        final bool isFavorite = watchlist.any(
          (m) => m['id'] == movie.id.toString(),
        );

        return IconButton(
          tooltip: isFavorite
              ? 'remove_from_watchlist'.tr()
              : 'add_to_watchlist'.tr(),
          icon: Icon(
            isFavorite ? Icons.bookmark : Icons.bookmark_border,
            color: isFavorite ? AppColors.yellow : Colors.white,
            size: 28,
          ),
          onPressed: () async {
            await FirebaseServices.toggleWatchlist({
              'id': movie.id.toString(),
              'title': movie.title,
              'poster': movie.posterUrl,
              'rating': movie.rating,
            });
          },
        );
      },
    );
  }
}
