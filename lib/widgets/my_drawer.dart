import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news/core/localization/locale_provider.dart';
import 'package:news/core/theme/theme_provider.dart';
import 'package:news/utils/app_spacing.dart';
import 'package:provider/provider.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        backgroundColor: Theme.of(
          context,
        ).scaffoldBackgroundColor.withAlpha(200),

        shape: RoundedRectangleBorder(),
        child: ListView(
          children: [
            DrawerHeader(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.all(3),
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Theme.of(context).colorScheme.primary,
                            width: 1,
                          ),
                        ),

                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(50),
                          child: Image.network(
                            'https://static.vecteezy.com/system/resources/previews/024/983/914/non_2x/simple-user-default-icon-free-png.png',
                          ),
                        ),
                      ),

                      Consumer<ThemeProvider>(
                        builder: (context, theme, child) {
                          return IconButton(
                            onPressed: theme.toggleTheme,
                            icon: Icon(
                              theme.isDarkMode
                                  ? Icons.light_mode
                                  : Icons.dark_mode,
                              size: 30,
                              color: Theme.of(context).colorScheme.secondary,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  AppSpacing.vertical(),
                  Text(
                    'Thakk Handsome',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  AppSpacing.vertical(h: 4),
                  Text(
                    'tochsothak882@gmail.com',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),

            // Language
            Container(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Text(
                    '${"language".tr()} - ${"lang_name".tr()}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const Spacer(),
                  _popupMenuButton(context),
                ],
              ),
            ),
            Divider(),
          ],
        ),
      ),
    );
  }

  Widget _popupMenuButton(BuildContext context) {
    return PopupMenuButton<Locale>(
      icon: const Icon(Icons.language),
      onSelected: (Locale value) {
        // 1️⃣ Update provider
        Provider.of<LocaleProvider>(context, listen: false).setLocale(value);
        // 2️⃣ Update EasyLocalization
        context.setLocale(value);
      },
      itemBuilder: (context) => [
        const PopupMenuItem(value: Locale('en'), child: Text('English')),
        const PopupMenuItem(value: Locale('km'), child: Text('ខ្មែរ')),
        const PopupMenuItem(value: Locale('zh'), child: Text('中文')),
      ],
    );
  }
}
