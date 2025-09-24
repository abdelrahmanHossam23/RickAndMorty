import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:breacking_bad_app/constants/app_colors.dart';
import 'package:breacking_bad_app/data/model/character_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class CharacterDetailsScreen extends StatelessWidget {
  const CharacterDetailsScreen({super.key, required this.character});

  final Character character;

  Widget buildSliverAppBar() {
     const colorizeColors = [
      Colors.purple,
      Colors.blue,
      Colors.yellow,
      Colors.red,
    ];

    const  colorizeTextStyle = TextStyle(fontSize: 28,);

    return SliverAppBar(
      leading: BackButton(color: AppColors.white),
      expandedHeight: 600.h,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.gray,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: AnimatedTextKit(
            animatedTexts: [
              ColorizeAnimatedText(
                character.name!,
                textStyle: colorizeTextStyle,
                colors: colorizeColors,
              ),
            ],
            isRepeatingAnimation: true,
          ),
        background: Hero(
          tag: character.id!,
          child:
              character.image!.isNotEmpty
                  ? CachedNetworkImage(
                    imageUrl: character.image!,
                    fit: BoxFit.cover,
                    placeholder:
                        (context, url) =>
                            Lottie.asset("assets/animations/loading.json"),
                  )
                  : Image.asset(
                    "assets/images/default_image.png",
                    fit: BoxFit.cover,
                  ),
        ),
      ),
    );
  }

  Widget characyerInfo(String title, String value) {
    return RichText(
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        children: [
          TextSpan(
            text: title,
            style: TextStyle(
              color: AppColors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(
            text: value,
            style: TextStyle(color: AppColors.white, fontSize: 16.sp),
          ),
        ],
      ),
    );
  }

  Widget customDivider(double endIndent) {
    return Divider(
      height: 30.h,
      endIndent: endIndent,
      color: Colors.cyan,
      thickness: 2,
    );
  }

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      backgroundColor: AppColors.gray,
      body: CustomScrollView(
        slivers: [
          buildSliverAppBar(),
          SliverList(
            delegate: SliverChildListDelegate([
              Container(
                margin: EdgeInsets.fromLTRB(14.sp, 14.sp, 14.sp, 0),
                padding: EdgeInsets.all(8.sp),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    characyerInfo("Origin: ", character.origin!.name ?? ""),
                    customDivider(280.w),
                    characyerInfo("Species: ", character.species ?? ""),
                    customDivider(265.w),
                    characyerInfo("Gender: ", character.gender ?? ""),
                    customDivider(270.w),
                    characyerInfo("Status: ", character.status ?? ""),
                    customDivider(275.w),
                    characyerInfo("Location: ", character.location!.name ?? ""),
                    customDivider(259.w),

                    SizedBox(height: 20.h),
                  ],
                ),
              ),
              SizedBox(height: 500.h),
            ]),
          ),
        ],
      ),
    );
  }
}
