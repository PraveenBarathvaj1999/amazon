import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  final List<String> imagespath = [
    "assets/images/images.jpg",
    "assets/images/images1.jpg",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Carousel Slider Screen")),
      body: CarouselSlider(
        items: imagespath.map((images) {
          return Builder(
            builder: (context) {
              return Container(child: Image.asset(images));
            },
          );
        }).toList(),
        options: CarouselOptions(
          autoPlay: true,
          autoPlayInterval: Duration(seconds: 1),
        ),
),
);
}
}