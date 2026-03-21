// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:clean_mate/constants/app_colors.dart';
// import 'package:clean_mate/constants/strings.dart';
// import 'package:clean_mate/constants/typography.dart';
// import 'package:clean_mate/domain/models/services_model.dart';
// import 'package:clean_mate/presentation/service_detail/service_detail_view.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';

// class ServiceGridCard extends StatelessWidget {
//   final ServicesModel service;

//   const ServiceGridCard({super.key, required this.service});

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () => Navigator.pushNamed(
//         context,
//         ServiceDetailView.id,
//         arguments: service.id,
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           color: const Color(0xffF4F3EE),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: const Color(0xffDDDAD3)),
//         ),
//         clipBehavior: Clip.antiAlias,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _ServiceImage(image: service.image),
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(10),
//                 child: _ServiceInfo(service: service),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ── Private sub-widgets ──────────────────────────────────────────────────────

// class _ServiceImage extends StatelessWidget {
//   final String? image;
//   const _ServiceImage({this.image});

//   @override
//   Widget build(BuildContext context) {
//     Widget placeholder = Container(
//       color: AppColors.primary.withValues(alpha: 0.08),
//       child: const Center(
//         child: Icon(
//           Icons.cleaning_services_rounded,
//           size: 40,
//           color: AppColors.primary,
//         ),
//       ),
//     );

//     if (image == null || image!.isEmpty) {
//       return SizedBox(height: 120, child: placeholder);
//     }

//     if (image!.startsWith('http')) {
//       return SizedBox(
//         height: 120,
//         child: CachedNetworkImage(
//           imageUrl: image!,
//           fit: BoxFit.cover,
//           width: double.infinity,
//           placeholder: (_, __) => placeholder,
//           errorWidget: (_, __, ___) => placeholder,
//         ),
//       );
//     }

//     return SizedBox(
//       height: 120,
//       child: Image.asset(
//         image!,
//         fit: BoxFit.cover,
//         width: double.infinity,
//         errorBuilder: (_, __, ___) => placeholder,
//       ),
//     );
//   }
// }

// class _ServiceInfo extends StatelessWidget {
//   final ServicesModel service;
//   const _ServiceInfo({required this.service});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           service.title ?? '',
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//           style: interSemiBold.copyWith(
//             fontSize: 13,
//             color: AppColors.textPrimary,
//           ),
//         ),
//         const SizedBox(height: 4),
//         _DurationRow(duration: service.duration),
//         const SizedBox(height: 4),
//         _PriceRatingRow(price: service.price, rating: service.rating),
//       ],
//     );
//   }
// }

// class _DurationRow extends StatelessWidget {
//   final String? duration;
//   const _DurationRow({this.duration});

//   @override
//   Widget build(BuildContext context) {
//     if (duration == null) return const SizedBox.shrink();
//     return Row(
//       children: [
//         SvgPicture.asset(
//           Strings.clockOutlined,
//           width: 13,
//           height: 13,
//           colorFilter: const ColorFilter.mode(
//             AppColors.textSecondary,
//             BlendMode.srcIn,
//           ),
//         ),
//         const SizedBox(width: 4),
//         Text(
//           duration!,
//           style: interRegular.copyWith(
//             fontSize: 11,
//             color: AppColors.textSecondary,
//           ),
//         ),
//       ],
//     );
//   }
// }

// class _PriceRatingRow extends StatelessWidget {
//   final double? price;
//   final double? rating;
//   const _PriceRatingRow({this.price, this.rating});

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         if (price != null)
//           Text(
//             'RS ${price!.toStringAsFixed(0)}',
//             style: interBold.copyWith(fontSize: 13, color: AppColors.primary),
//           ),
//         if (rating != null)
//           Row(
//             children: [
//               const Icon(Icons.star_rounded, size: 13, color: Colors.amber),
//               const SizedBox(width: 2),
//               Text(
//                 rating!.toStringAsFixed(1),
//                 style: interRegular.copyWith(
//                   fontSize: 11,
//                   color: AppColors.textSecondary,
//                 ),
//               ),
//             ],
//           ),
//       ],
//     );
//   }
// }

import 'package:cached_network_image/cached_network_image.dart';
import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/domain/models/services_model.dart';
import 'package:clean_mate/presentation/service_detail/service_detail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ServiceGridCard extends StatefulWidget {
  final ServicesModel service;
  final bool isFavourite;
  final ValueChanged<bool>? onFavouriteToggled;

  const ServiceGridCard({
    super.key,
    required this.service,
    this.isFavourite = false,
    this.onFavouriteToggled,
  });

  @override
  State<ServiceGridCard> createState() => _ServiceGridCardState();
}

class _ServiceGridCardState extends State<ServiceGridCard>
    with SingleTickerProviderStateMixin {
  late bool _isFavourite;
  late AnimationController _heartController;
  late Animation<double> _heartScale;

  @override
  void initState() {
    super.initState();
    _isFavourite = widget.isFavourite;
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _heartScale = TweenSequence<double>(
      [
        TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.4), weight: 50),
        TweenSequenceItem(tween: Tween(begin: 1.4, end: 1.0), weight: 50),
      ],
    ).animate(CurvedAnimation(parent: _heartController, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  void _toggleFavourite() {
    setState(() => _isFavourite = !_isFavourite);
    _heartController.forward(from: 0);
    widget.onFavouriteToggled?.call(_isFavourite);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        ServiceDetailView.id,
        arguments: widget.service.id,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image + Favourite Overlay ──────────────────────────────
            Stack(
              children: [
                _ServiceImage(image: widget.service.image),
                // Gradient scrim for legibility
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.22),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                // Favourite button
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: _toggleFavourite,
                    child: AnimatedBuilder(
                      animation: _heartScale,
                      builder: (_, child) => Transform.scale(
                        scale: _heartScale.value,
                        child: child,
                      ),
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.92),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.12),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Center(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            transitionBuilder: (child, anim) =>
                                ScaleTransition(scale: anim, child: child),
                            child: Icon(
                              _isFavourite
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              key: ValueKey(_isFavourite),
                              size: 18,
                              color: _isFavourite
                                  ? const Color(0xffE5394B)
                                  : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // ── Info Section ───────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: _ServiceInfo(service: widget.service),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Private sub-widgets ──────────────────────────────────────────────────────

class _ServiceImage extends StatelessWidget {
  final String? image;
  const _ServiceImage({this.image});

  @override
  Widget build(BuildContext context) {
    Widget placeholder = Container(
      color: AppColors.primary.withValues(alpha: 0.08),
      child: const Center(
        child: Icon(
          Icons.cleaning_services_rounded,
          size: 42,
          color: AppColors.primary,
        ),
      ),
    );

    if (image == null || image!.isEmpty) {
      return SizedBox(height: 126, child: placeholder);
    }

    if (image!.startsWith('http')) {
      return SizedBox(
        height: 126,
        width: double.infinity,
        child: CachedNetworkImage(
          imageUrl: image!,
          fit: BoxFit.cover,
          width: double.infinity,
          placeholder: (_, __) => placeholder,
          errorWidget: (_, __, ___) => placeholder,
        ),
      );
    }

    return SizedBox(
      height: 126,
      width: double.infinity,
      child: Image.asset(
        image!,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (_, __, ___) => placeholder,
      ),
    );
  }
}

class _ServiceInfo extends StatelessWidget {
  final ServicesModel service;
  const _ServiceInfo({required this.service});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          service.title ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: interSemiBold.copyWith(
            fontSize: 13.5,
            color: AppColors.textPrimary,
            height: 1.35,
          ),
        ),
        const SizedBox(height: 6),
        _DurationRow(duration: service.duration),
        const SizedBox(height: 8),
        _PriceRatingRow(price: service.price, rating: service.rating),
      ],
    );
  }
}

class _DurationRow extends StatelessWidget {
  final String? duration;
  const _DurationRow({this.duration});

  @override
  Widget build(BuildContext context) {
    if (duration == null) return const SizedBox.shrink();
    return Row(
      children: [
        SvgPicture.asset(
          Strings.clockOutlined,
          width: 12,
          height: 12,
          colorFilter: const ColorFilter.mode(
            AppColors.textSecondary,
            BlendMode.srcIn,
          ),
        ),
        const SizedBox(width: 4),
        Text(
          duration!,
          style: interRegular.copyWith(
            fontSize: 11,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _PriceRatingRow extends StatelessWidget {
  final double? price;
  final double? rating;
  const _PriceRatingRow({this.price, this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (price != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'RS ${price!.toStringAsFixed(0)}',
              style: interBold.copyWith(
                fontSize: 12.5,
                color: AppColors.primary,
              ),
            ),
          ),
        if (rating != null)
          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                size: 14,
                color: Color(0xffF5A623),
              ),
              const SizedBox(width: 2),
              Text(
                rating!.toStringAsFixed(1),
                style: interRegular.copyWith(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:clean_mate/constants/app_colors.dart';
// import 'package:clean_mate/constants/strings.dart';
// import 'package:clean_mate/constants/typography.dart';
// import 'package:clean_mate/domain/models/services_model.dart';
// import 'package:clean_mate/presentation/service_detail/service_detail_view.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';

// class ServiceGridCard extends StatefulWidget {
//   final ServicesModel service;

//   const ServiceGridCard({super.key, required this.service});

//   @override
//   State<ServiceGridCard> createState() => _ServiceGridCardState();
// }

// class _ServiceGridCardState extends State<ServiceGridCard> {
//   bool isFavorite = false;

//   @override
//   Widget build(BuildContext context) {
//     final service = widget.service;

//     return GestureDetector(
//       onTap: () => Navigator.pushNamed(
//         context,
//         ServiceDetailView.id,
//         arguments: service.id,
//       ),
//       child: Container(
//         decoration: BoxDecoration(
//           color: const Color(0xffF4F3EE),
//           borderRadius: BorderRadius.circular(18),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.06),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         clipBehavior: Clip.antiAlias,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _ServiceImage(
//               image: service.image,
//               rating: service.rating,
//               isFavorite: isFavorite,
//               onFavoriteTap: () {
//                 setState(() {
//                   isFavorite = !isFavorite;
//                 });
//               },
//             ),

//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: _ServiceInfo(service: service),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _ServiceImage extends StatelessWidget {
//   final String? image;
//   final double? rating;
//   final bool isFavorite;
//   final VoidCallback onFavoriteTap;

//   const _ServiceImage({
//     this.image,
//     this.rating,
//     required this.isFavorite,
//     required this.onFavoriteTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     Widget placeholder = Container(
//       color: AppColors.primary.withValues(alpha: 0.08),
//       child: const Center(
//         child: Icon(
//           Icons.cleaning_services_rounded,
//           size: 40,
//           color: AppColors.primary,
//         ),
//       ),
//     );

//     Widget imageWidget;

//     if (image == null || image!.isEmpty) {
//       imageWidget = placeholder;
//     } else if (image!.startsWith('http')) {
//       imageWidget = CachedNetworkImage(
//         imageUrl: image!,
//         fit: BoxFit.cover,
//         width: double.infinity,
//         placeholder: (_, __) => placeholder,
//         errorWidget: (_, __, ___) => placeholder,
//       );
//     } else {
//       imageWidget = Image.asset(
//         image!,
//         fit: BoxFit.cover,
//         width: double.infinity,
//         errorBuilder: (_, __, ___) => placeholder,
//       );
//     }

//     return SizedBox(
//       height: 130,
//       child: Stack(
//         children: [
//           Positioned.fill(child: imageWidget),

//           // Gradient overlay
//           Positioned.fill(
//             child: Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Colors.transparent, Colors.black.withOpacity(.2)],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                 ),
//               ),
//             ),
//           ),

//           /// ❤️ Favorite Button
//           Positioned(
//             top: 8,
//             right: 8,
//             child: GestureDetector(
//               onTap: onFavoriteTap,
//               child: Container(
//                 padding: const EdgeInsets.all(6),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(.9),
//                   shape: BoxShape.circle,
//                 ),
//                 child: Icon(
//                   isFavorite ? Icons.favorite : Icons.favorite_border,
//                   color: Colors.red,
//                   size: 18,
//                 ),
//               ),
//             ),
//           ),

//           /// ⭐ Rating Badge
//           if (rating != null)
//             Positioned(
//               bottom: 8,
//               left: 8,
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
//                 decoration: BoxDecoration(
//                   color: Colors.black.withOpacity(.7),
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 child: Row(
//                   children: [
//                     const Icon(Icons.star, size: 12, color: Colors.amber),
//                     const SizedBox(width: 2),
//                     Text(
//                       rating!.toStringAsFixed(1),
//                       style: interRegular.copyWith(
//                         color: Colors.white,
//                         fontSize: 10,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// class _ServiceInfo extends StatelessWidget {
//   final ServicesModel service;

//   const _ServiceInfo({required this.service});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           service.title ?? '',
//           maxLines: 2,
//           overflow: TextOverflow.ellipsis,
//           style: interSemiBold.copyWith(
//             fontSize: 14,
//             color: AppColors.textPrimary,
//           ),
//         ),

//         const Spacer(),

//         _DurationRow(duration: service.duration),
//         const SizedBox(height: 6),

//         if (service.price != null)
//           Text(
//             'RS ${service.price!.toStringAsFixed(0)}',
//             style: interBold.copyWith(fontSize: 14, color: AppColors.primary),
//           ),
//       ],
//     );
//   }
// }

// class _DurationRow extends StatelessWidget {
//   final String? duration;

//   const _DurationRow({this.duration});

//   @override
//   Widget build(BuildContext context) {
//     if (duration == null || duration!.isEmpty) {
//       return const SizedBox.shrink();
//     }

//     return Row(
//       children: [
//         SvgPicture.asset(
//           Strings.clockOutlined,
//           width: 14,
//           height: 14,
//           colorFilter: const ColorFilter.mode(
//             AppColors.textSecondary,
//             BlendMode.srcIn,
//           ),
//         ),
//         const SizedBox(width: 4),
//         Text(
//           duration!,
//           style: interRegular.copyWith(
//             fontSize: 12,
//             color: AppColors.textSecondary,
//           ),
//         ),
//       ],
//     );
//   }
// }
