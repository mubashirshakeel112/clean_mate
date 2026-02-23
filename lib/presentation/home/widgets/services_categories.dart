import 'package:clean_mate/constants/app_colors.dart';
import 'package:clean_mate/constants/typography.dart';
import 'package:clean_mate/domain/models/category_model.dart';
import 'package:clean_mate/presentation/services/services_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ServicesCategories extends StatelessWidget {
  final CategoryModel category;
  const ServicesCategories({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          ServicesView.id,
          arguments: {'categoryId': category.id, 'title': category.name},
        );
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: AppColors.primary,
            backgroundImage: NetworkImage(category.image ?? ''),
          ),
          SizedBox(height: 5),
          SizedBox(
            width: 80,
            child: Text(
              category.name ?? '',
              style: interRegular.copyWith(color: AppColors.textPrimary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
