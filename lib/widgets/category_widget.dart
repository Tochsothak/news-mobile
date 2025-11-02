import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/core/responsive/size_config.dart';
import 'package:news/utils/app_spacing.dart';

class CategoryWidget extends StatelessWidget {
  final Color surFaceColor;
  final String text;
  final IconData icon;
  const CategoryWidget({
    super.key,
    required this.surFaceColor,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(horizontal: SizeConfig.w(1.2)),
      decoration: BoxDecoration(
        color: surFaceColor,
        borderRadius: BorderRadius.circular(24),
      ),
      height: SizeConfig.h(5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: SizeConfig.h(2.5), color: Colors.black87),
          AppSpacing.horizontal(w: 8),
          Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.titleSmall?.copyWith(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
