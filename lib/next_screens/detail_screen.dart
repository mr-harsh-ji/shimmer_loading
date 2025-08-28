import 'package:flutter/cupertino.dart';
import 'package:shimmer_loading/item_list_model/item_list.dart';

class DetailScreen extends StatelessWidget {
  final ProductList  productList;
   DetailScreen({super.key, required this.productList});

  @override
  Widget build(BuildContext context) {
    return Hero(tag: "fruits", child: Image.asset(productList.imageUrl));
  }
}
