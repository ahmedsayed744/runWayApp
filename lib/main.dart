import 'package:flutter/material.dart';
import 'package:runway/features/category/view/deals_section_view.dart';
import 'package:runway/features/category/view/kids_section_view.dart';
import 'package:runway/features/category/view/lashes_section_view.dart';
import 'package:runway/features/category/view/men_section_view.dart';
import 'package:runway/features/category/view/women_section_view.dart';
import 'package:runway/splash_view.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colors.white),
      title: 'Flutter Demo',
      routes: {
        SplashView.id: (context) => SplashView(),
        WomenSectionView.id: (context) => WomenSectionView(),
        MenSectionView.id: (context) => MenSectionView(),
        KidsSectionView.id: (context) => KidsSectionView(),
        DealsSectionView.id: (context) => DealsSectionView(),
        LashesSectionView.id: (context) => LashesSectionView(),
      },
      initialRoute: SplashView.id,
    );
  }
}
