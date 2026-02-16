import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:runway/features/Home/model/category_model.dart';
import 'package:runway/features/Home/widgets/video_player_widget.dart';
import 'package:runway/features/category/view/deals_section_view.dart';
import 'package:runway/features/category/view/kids_section_view.dart';
import 'package:runway/features/category/view/lashes_section_view.dart';
import 'package:runway/features/category/view/men_section_view.dart';
import 'package:runway/features/category/view/women_section_view.dart';
import 'package:runway/shared/custom_app_bar.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  List<CategoryModel> categry = [
    CategoryModel(
      imag: 'assets/imgs/category/women.png',
      name: 'Women',
      screen: WomenSectionView(),
    ),
    CategoryModel(
      imag: 'assets/imgs/category/men.png',
      name: 'Men',
      screen: MenSectionView(),
    ),
    CategoryModel(
      imag: 'assets/imgs/category/kidspng.png',
      name: 'Kids',
      screen: KidsSectionView(),
    ),
    CategoryModel(
      imag: 'assets/imgs/category/deals.png',
      name: 'Deals',
      screen: DealsSectionView(),
    ),
    CategoryModel(
      imag: 'assets/imgs/category/deals.png',
      name: 'Lashes',
      screen: LashesSectionView(),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        name: 'Runway',
        fristicon: Icons.bar_chart_rounded,
        lasticon: Icons.notifications_none_outlined,
        lastOnTap: () {},
        fristOnTap: () {},
      ),
      body: Column(
        children: [
          SizedBox(height: 450, child: AutoVideoPage()),
          Gap(20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              height: 120,
              child: ListView.builder(
                clipBehavior: Clip.none,
                scrollDirection: Axis.horizontal,
                itemCount: categry.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => categry[index].screen,
                          ),
                        );
                      },
                      child: SizedBox(
                        child: Column(
                          children: [
                            CircleAvatar(
                              radius: 35,
                              child: Image.asset(categry[index].imag),
                            ),
                            Gap(10),
                            Text(
                              categry[index].name,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
