import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/get_start/a_on%20boarding.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/helper/my_navigator.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState(){
    Future.delayed(
        const Duration(
          seconds: 2,),
            (){  goTo(context, toPage:A_OnBoarding() ,type: NavigatorType.remove);}
    );
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellow,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomSvgWrapper(path: AppAssets.splash,)
        ],
      ),
    );
  }
}
