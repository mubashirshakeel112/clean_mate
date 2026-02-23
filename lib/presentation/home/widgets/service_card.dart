import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/domain/models/favourites_model.dart';
import 'package:clean_mate/domain/models/services_model.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_bloc.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_event.dart';
import 'package:clean_mate/presentation/favourites/bloc/favourites_state.dart';
import 'package:clean_mate/presentation/service_detail/service_detail_view.dart';
import 'package:clean_mate/utilities/current_user_id.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceCard extends StatelessWidget {
  // final String title;
  // final String imagePath;
  final ServicesModel service;
  final String rating;
  final String reviewCount;
  final bool isFavorite;
  final VoidCallback? onFavoriteTap;
  final VoidCallback? onTap;

  const ServiceCard({
    super.key,
    // required this.title,
    // required this.imagePath,
    required this.service,
    this.rating = '4.9',
    this.reviewCount = '3.2k reviews',
    this.isFavorite = true,
    this.onFavoriteTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:
          onTap ??
          () => Navigator.pushNamed(
            context,
            ServiceDetailView.id,
            arguments: service.id,
          ),
      child: Container(
        width: 220,
        height: 300,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // ── Full-bleed image ──
              _buildImage(),

              // ── Bottom gradient for text readability ──
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 120,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.65),
                      ],
                    ),
                  ),
                ),
              ),

              // ── Rating badge (top-left) ──
              Positioned(
                top: 14,
                left: 14,
                right: 14,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        '${service.rating} ($reviewCount)',
                        style: interSemiBold.copyWith(
                          fontSize: 12,
                          color: AppColors.white,
                        ),
                      ),
                      const SizedBox(width: 8),
                      BlocBuilder<FavouritesBloc, FavouritesState>(
                        builder: (context, state) {
                          return GestureDetector(
                            onTap: () {
                              final favourites = FavouritesModel(
                                id: DateTime.now().millisecondsSinceEpoch
                                    .toString(),
                                serviceId: service.id,
                                userId: CURRENT_USER_ID,
                                title: service.title,
                                image: service.image,
                                price: service.price.toString(),
                                duration: service.duration,
                                createdAt: DateTime.now().toString(),
                              );
                              context.read<FavouritesBloc>().add(
                                ToggleFavourite(favourites: favourites),
                              );
                            },
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.92),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                state.favourites.any(
                                      (f) => f.serviceId == service.id,
                                    )
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: const Color(0xFFE53935),
                                size: 20,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // ── Favorite heart (top-right) ──
              // Positioned(
              //   top: 14,
              //   right: 14,
              //   child: GestureDetector(
              //     onTap: onFavoriteTap,
              //     child: Container(
              //       width: 36,
              //       height: 36,
              //       decoration: BoxDecoration(
              //         color: Colors.white.withValues(alpha: 0.92),
              //         shape: BoxShape.circle,
              //       ),
              //       child: Icon(
              //         isFavorite ? Icons.favorite : Icons.favorite_border,
              //         color: const Color(0xFFE53935),
              //         size: 20,
              //       ),
              //     ),
              //   ),
              // ),

              // ── Bottom title + arrow button ──
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    // Title
                    Expanded(
                      child: Text(
                        service.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: interBold.copyWith(
                          fontSize: 18,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Arrow button
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.arrow_outward,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    if (service.image == null || service.image!.isEmpty) {
      return Container(
        color: const Color(0xFFF0F8FF),
        child: Center(
          child: Icon(
            Icons.cleaning_services,
            size: 80,
            color: Colors.blue[200],
          ),
        ),
      );
    }

    if (service.image!.startsWith('http')) {
      return CachedNetworkImage(
        imageUrl: service.image!,
        fit: BoxFit.cover,
        placeholder: (context, url) => Container(
          color: const Color(0xFFF0F8FF),
          child: const Center(child: CircularProgressIndicator()),
        ),
        errorWidget: (context, url, error) => Container(
          color: const Color(0xFFF0F8FF),
          child: Center(
            child: Icon(
              Icons.cleaning_services,
              size: 80,
              color: Colors.blue[200],
            ),
          ),
        ),
      );
    }

    return Image.asset(
      service.image!,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        color: const Color(0xFFF0F8FF),
        child: Center(
          child: Icon(
            Icons.cleaning_services,
            size: 80,
            color: Colors.blue[200],
          ),
        ),
      ),
    );
  }
}
