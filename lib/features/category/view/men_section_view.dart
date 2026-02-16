import 'package:flutter/material.dart';
import 'package:runway/features/category/model/item_model.dart';
import 'package:runway/features/category/view/main_view.dart';
import 'package:runway/features/category/widget/description_box_widget.dart';
import 'package:runway/features/category/widget/image_container_item_widget.dart';
import 'package:runway/shared/custom_app_bar.dart';

class MenSectionView extends StatefulWidget {
  const MenSectionView({super.key});
  static String id = 'MenSectionView';

  @override
  State<MenSectionView> createState() => _MenSectionViewState();
}

class _MenSectionViewState extends State<MenSectionView> {
  // item Model
  List<ItemModel> itemModel = [
    ItemModel(
      image: 'assets/imgs/men/men1.png',
      description: 'Gray coat and white T-sh..',
      price: 30,
      id: 1,
    ),
    ItemModel(
      image: 'assets/imgs/men/men2.png',
      description: 'Gray coat and white T-sh..',
      price: 20,
      id: 2,
    ),
    ItemModel(
      image: 'assets/imgs/men/men3.png',
      description: 'Gray coat and white T-sh..',
      price: 30,
      id: 3,
    ),
    ItemModel(
      image: 'assets/imgs/men/men4.png',
      description: 'Top man black',
      price: 30,
      id: 4,
    ),
    ItemModel(
      image: 'assets/imgs/men/men5.png',
      description: 'Deep gray essential regul..',
      price: 40,
      id: 5,
    ),
    ItemModel(
      image: 'assets/imgs/men/men6.png',
      description: 'Top man black with Trous..',
      price: 35,
      id: 6,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        name: 'Men',
        fristicon: Icons.arrow_back,
        fristOnTap: () {
          Navigator.pop(context);
        },
        lasticon: Icons.shopping_bag,
        lastOnTap: () {},
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
        child: GridView.builder(
          itemCount: itemModel.length,
          clipBehavior: Clip.none,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 320,
            mainAxisSpacing: 20,
            crossAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MainView(
                      image: itemModel[index].image,
                      description: itemModel[index].description,
                      price: itemModel[index].price,
                    ),
                  ),
                );
              },
              child: Container(
                width: 200,
                height: 320,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.2),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // This Container To Image
                    ImageContainerItemWidget(image: itemModel[index].image),
                    // Have Price  And Details
                    DescriptionBoxWidget(
                      description: itemModel[index].description,
                      price: itemModel[index].price,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
