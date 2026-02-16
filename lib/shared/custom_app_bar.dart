import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.name,
    required this.fristicon,
    required this.lasticon,
  required  this.fristOnTap,
    required this.lastOnTap,
  });
  final String name;
  final IconData fristicon;
  final IconData lasticon;
  final void Function() fristOnTap;
  final void Function() lastOnTap;

  @override
  Size get preferredSize => const Size.fromHeight(50);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.white,
      centerTitle: true,
      title: Text(
        name,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      leading: GestureDetector(onTap: fristOnTap, child: Icon(fristicon)),

      actions: [GestureDetector(onTap: lastOnTap, child: Icon(lasticon))],
    );
  }
}
