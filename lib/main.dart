import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_loading/loading_shimmer.dart';

void main()
{
  runApp(MyShimmer());
}

class MyShimmer extends StatelessWidget {
  const MyShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoadingShimmer(),
    );
  }
}
