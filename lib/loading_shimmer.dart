import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shimmer_loading/item_list_model/item_list.dart';
import 'package:shimmer_loading/next_screens/detail_screen.dart';
import 'package:shimmer_loading/next_screens/next_screen.dart';

class LoadingShimmer extends StatefulWidget {
  const LoadingShimmer({super.key});

  @override
  State<LoadingShimmer> createState() => _LoadingShimmerState();
}

class _LoadingShimmerState extends State<LoadingShimmer> {
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => NextScreen(),));
          },
          child: Hero(tag: "moon", child: Image.network("https://pngfre.com/wp-content/uploads/moon-52.png")),
        ),
        title: const Text("Shimmer Demo"),
      ),
      body: isLoading ? Center(child: Lottie.asset("assets/lottie/Animation - 1752010893515.json")) : buildProductItem(),
    );
  }

  Widget buildProductItem(){
    return ListView.builder(
      itemCount: productList.length,
      itemBuilder: (context, index) {
        final product = productList[index];
        return ListTile(
          leading:
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => DetailScreen(productList: product),));
            },
            child: Hero(
                tag: "fruits",
                child: Container(
                  width: 60,
                  height: 100,
                  decoration: BoxDecoration(
                      color: Colors.green.shade300,
                      borderRadius: BorderRadius.circular(15)),
                  child: Image.asset(product.imageUrl),
                ))
          ),
          title: Text(product.name,style: TextStyle(fontWeight: FontWeight.bold),),
          subtitle: Text("Price: ₹${product.price}"),
        );
      },);
  }
  Widget buildShimmer()
  {
    return ListView.builder(
      itemCount: productList.length,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: Colors.grey.shade400,
          highlightColor: Colors.grey.shade100,
          direction: ShimmerDirection.rtl,
          // enabled: true,
          child: ListTile(
            leading:
            Container(
              width: 60,
              height: 100,
              decoration: BoxDecoration(
                  color: Colors.green.shade300,
                  borderRadius: BorderRadius.circular(15)),
            ),
            title:
            Container(
              width: 200,
              height: 20,
              decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(5)),
            ),
            subtitle:
            Container(
              width: 150,
              height: 30,
              margin: EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(5)),
            ),
          ),
        );
      },);
  }

}
