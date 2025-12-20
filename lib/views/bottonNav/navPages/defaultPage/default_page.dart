import 'package:flutter/material.dart';
import 'package:ovchi/views/bottonNav/navPages/defaultPage/bannerContainer/banner_container.dart';
import 'package:ovchi/views/bottonNav/navPages/defaultPage/category_container.dart';
import 'package:ovchi/views/bottonNav/navPages/defaultPage/coupon_container.dart';
import 'package:ovchi/views/bottonNav/navPages/defaultPage/promo_carousel_slider_container.dart';
import 'package:ovchi/views/widgets/segment_title.dart';

class DefaultPage extends StatefulWidget {
  const DefaultPage({super.key});

  @override
  State<DefaultPage> createState() => _DefaultPageState();
}

class _DefaultPageState extends State<DefaultPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF0B7285),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset("assets/images/appbar.png", height: 40),
            SizedBox(width: 8),
            Text(
              "Ovchi",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),

        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 11, vertical: 11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 9),
              SegmentTitle(titleSegment: "Eksklyuziv takliflar"),
              SizedBox(height: 9),
              PromoCarouselSliderContainer(),
              SizedBox(height: 21),

              SegmentTitle(titleSegment: "Maxsus takliflar"),
              SizedBox(height: 9),
              CouponContainer(),
              SizedBox(height: 21),

              SegmentTitle(titleSegment: "Kategoriya bo‘yicha xarid qiling"),
              SizedBox(height: 9),
              CategoryContainer(),
              SizedBox(height: 21),

              SegmentTitle(titleSegment: "Siz uchun eng yaxshilari"),
              SizedBox(height: 9),
              BannerContainer(),
              SizedBox(height: 21),
            ],
          ),
        ),
      ),
    );
  }
}
