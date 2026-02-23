import 'package:cached_network_image/cached_network_image.dart';
import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/strings.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/domain/models/services_model.dart';
import 'package:clean_mate/presentation/service_detail/service_detail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ServiceGridCard extends StatelessWidget {
  final ServicesModel service;

  const ServiceGridCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(
        context,
        ServiceDetailView.id,
        arguments: service.id,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xffF4F3EE),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xffDDDAD3)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ServiceImage(image: service.image),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: _ServiceInfo(service: service),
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
          size: 40,
          color: AppColors.primary,
        ),
      ),
    );

    if (image == null || image!.isEmpty) {
      return SizedBox(height: 120, child: placeholder);
    }

    if (image!.startsWith('http')) {
      return SizedBox(
        height: 120,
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
      height: 120,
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
            fontSize: 13,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        _DurationRow(duration: service.duration),
        const SizedBox(height: 4),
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
          width: 13,
          height: 13,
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
      children: [
        if (price != null)
          Text(
            'RS ${price!.toStringAsFixed(0)}',
            style: interBold.copyWith(fontSize: 13, color: AppColors.primary),
          ),
        if (rating != null)
          Row(
            children: [
              const Icon(Icons.star_rounded, size: 13, color: Colors.amber),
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
