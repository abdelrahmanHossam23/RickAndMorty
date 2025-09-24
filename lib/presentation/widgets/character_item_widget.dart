import 'package:breacking_bad_app/constants/app_colors.dart';
import 'package:breacking_bad_app/constants/strings.dart';
import 'package:breacking_bad_app/data/model/character_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class CharacterItemWidget extends StatelessWidget {
  const CharacterItemWidget({super.key, required this.character});

  final Character character;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.sizeOf(context).width,
      margin: EdgeInsetsDirectional.fromSTEB(8.sp, 8.sp, 8.sp, 8.sp),
      padding: EdgeInsets.all(4.sp),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: InkWell(
        onTap: (){
          Navigator.pushNamed(context, characterDetailsScreen, arguments: character);
        },
        child: GridTile(
          footer: Hero(
            tag: character.id!,
            child: Container(
              width: MediaQuery.sizeOf(context).width,
              color: Colors.black54,
              padding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 10.sp),
              alignment: Alignment.bottomCenter,
              child: Text("${character.name}", style: TextStyle(
                color: AppColors.white,
                height: 1.3,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          child: Container(
            color: AppColors.gray,
            child:
                character.image!.isNotEmpty
                    ? CachedNetworkImage(
                      imageUrl: character.image!,
                      width: MediaQuery.sizeOf(context).width,
                      height: MediaQuery.sizeOf(context).height,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) =>
                              Lottie.asset("assets/animations/loading.json"),
                    )
                    : Image.asset("assets/images/default_image.png", fit: BoxFit.cover,),
          ),
          
        ),
      ),
    );
  }
}
