import 'package:flutter/material.dart';
import 'package:news/core/responsive/size_config.dart';
import 'package:news/utils/app_spacing.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(4)),
      height: SizeConfig.h(30),
      width: SizeConfig.screenWidth,
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(24),
            child: Image.network(
              'https://images.pexels.com/photos/33430991/pexels-photo-33430991.jpeg',
              fit: BoxFit.contain,
              width: SizeConfig.screenWidth,
              repeat: ImageRepeat.noRepeat,
            ),
          ),

          AppSpacing.vertical(h: SizeConfig.h(2)),
          Text(
            'OCIC បើកលក់គម្រោងផ្ទះអាជីវកម្ម TERRA STYLE តម្លៃក្រោម ១០ម៉ឺនដុល្លារ នៅលើផ្លូវ Cargo Road ជុំវិញព្រលានយន្តហោះថ្មី',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
