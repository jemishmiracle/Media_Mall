import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:media_mall/constants/image_path.dart';
import 'package:media_mall/custom_elements/custom_elements.dart';

class TopBackgroundWidget extends StatelessWidget {
  String text;
  TopBackgroundWidget({super.key,this.text = '',});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.mediaQuery.padding.top + 65,
      width: double.infinity,
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20.0),bottomRight: Radius.circular(20.0)),
          image: DecorationImage(
            image: AssetImage(ImagePath.mediaMallLogo),
            fit: BoxFit.cover,
          )),
      child: Padding(
        padding: const EdgeInsets.only(left: 20.0,),
        child: Row(
          children: [
            InkWell(
              onTap: () => Get.back(),
              child: const Padding(
                padding: EdgeInsets.only(right: 10.0,top: 3),
                child: Icon(Icons.arrow_back_ios ,size: 25.0,color: CustomColors.white,),
              ),
            ),
            CustomText(
              text: text,
              color: CustomColors.white,
              fontSize: 20.0,
              fontWeight: FontWeight.w700,
            ),
          ],
        ),
      ),
    );
  }
}

class CustomFileImage extends StatelessWidget {
  String url;
  double width,height;
  BoxFit? fit;
  CustomFileImage({super.key,this.url = '',this.height = 0.0 , this.width = 0.0,this.fit});

  @override
  Widget build(BuildContext context) {
    return Image.file(File(url),
      width: width,
      height: height,
      fit: fit ?? BoxFit.cover,
    );
  }
}
