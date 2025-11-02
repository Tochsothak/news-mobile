import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news/core/responsive/size_config.dart';
import 'package:news/data/category_data.dart';
import 'package:news/service/category_service.dart';
import 'package:news/utils/app_spacing.dart';
import 'package:news/widgets/category_widget.dart';
import 'package:news/widgets/my_drawer.dart';
import 'package:news/widgets/news_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final categoryService = CategoryService();

  @override
  Widget build(BuildContext context) {
    context.locale;
    final List<CategoryData> categories = [
      CategoryData(
        text: 'categories.technology',
        icon: Icons.memory,
        color: const Color.fromRGBO(210, 225, 248, 1),
      ),
      CategoryData(
        text: 'categories.business',
        icon: Icons.business_center,
        color: const Color.fromRGBO(219, 238, 232, 1),
      ),
      CategoryData(
        text: 'categories.health',
        icon: Icons.health_and_safety,
        color: const Color.fromRGBO(246, 238, 214, 1),
      ),
      CategoryData(
        text: 'categories.cambodia',
        icon: Icons.flag,
        color: const Color.fromRGBO(247, 207, 168, 1),
      ),
      CategoryData(
        text: 'categories.opinion',
        icon: Icons.edit_note,
        color: const Color.fromRGBO(219, 238, 232, 1),
      ),
    ];
    SizeConfig.init(context);
    return Scaffold(
      appBar: AppBar(
        actionsPadding: EdgeInsets.all(8),
        actions: [Icon(Icons.search, size: 30)],
        title: Image.asset('assets/images/ppi.png', height: 50),
        toolbarHeight: 70,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: Scaffold.of(context).openDrawer,
            icon: Icon(Icons.menu_open),
          ),
        ),
      ),
      drawer: MyDrawer(),
      body: ListView(
        scrollDirection: Axis.vertical,
        children: [
          AppSpacing.vertical(h: SizeConfig.h(2)),
          Container(
            padding: EdgeInsets.only(left: SizeConfig.w(1)),
            height: SizeConfig.w(10),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final color = category.color;
                final text = category.text;
                final icon = category.icon;
                return CategoryWidget(
                  surFaceColor: color,
                  text: text.tr(),
                  icon: icon,
                );
              },
            ),
          ),
          AppSpacing.vertical(h: SizeConfig.h(2)),
          SizedBox(
            height: SizeConfig.h(40),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return NewsCard();
              },
            ),
          ),
        ],
      ),
    );
  }
}
