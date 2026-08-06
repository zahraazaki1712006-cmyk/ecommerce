import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/home/presentation/views/favorite_view.dart';
import 'package:e_commerce/features/home/presentation/views/home_view.dart';
import 'package:e_commerce/features/home/presentation/views/menu_views.dart';
import 'package:e_commerce/features/home/presentation/views/setting_view.dart';
import 'package:e_commerce/features/home/presentation/views/updateprofile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellow,

      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20.h),

            /// User Info
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30.r,
                    backgroundImage:
                    const NetworkImage("https://i.pravatar.cc/150"),
                  ),
                  SizedBox(width: 15.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Ahmed Saber",
                        style: TextStyle(
                          fontSize: 26.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        "ahmed@gmail.com",
                        style: TextStyle(
                          fontSize: 15.sp,
                          color: AppColors.black,
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),

            SizedBox(height: 30.h),

            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 25.w,
                  vertical: 30.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.font2,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35.r),
                    topRight: Radius.circular(35.r),
                  ),
                ),
                child: Column(
                  children: [
                    ProfileItem(
                      icon: AppAssets.profile,
                      title: "My Profile",
                      onTap: () {goTo(context, toPage: MyProfileView());},
                    ),

                    ProfileItem(
                      icon: AppAssets.package,
                      title: "My Orders",
                      onTap: () {},
                    ),

                    ProfileItem(
                      icon: AppAssets.fav,
                      title: "My Favorites",
                      onTap: () {
                        goTo(
                          context,
                          toPage: const Scaffold(),
                        );
                      },
                    ),

                    ProfileItem(
                      icon: AppAssets.setting,
                      title: "Settings",
                      onTap: () {
                        goTo(
                          context,
                          toPage: const SettingsView(),
                        );
                      },
                    ),

                    Divider(
                      color: AppColors.yellow,
                      thickness: 1.5,
                    ),

                    ProfileItem(
                      icon: AppAssets.logout,
                      title: "Log Out",
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: Container(
        height: 75.h,
        decoration: BoxDecoration(
          color: AppColors.orangeBase,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25.r),
            topRight: Radius.circular(25.r),

          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              onPressed: () {
                goTo(
                  context,
                  toPage: const HomeView(),
                );
              },
              icon: const Icon(
                Icons.home_outlined,
                color: Colors.white,
                size: 30,
              ),
            ),
            IconButton(
              onPressed: () {
                goTo(
                  context,
                  toPage: const MenuViews(),
                );
              },
              icon: const Icon(
                Icons.room_service_outlined,
                color: Colors.white,
                size: 30,
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.person_outline,
                color: Colors.white,
                size: 30,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  final String icon;
  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 18.h),
        child: Row(
          children: [
            CustomSvgWrapper(
              path: icon,
              width: 24.w,
              height: 24.h,
            ),
            SizedBox(width: 20.w),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 22.sp,
                  color: AppColors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: AppColors.orangeBase,
              size: 18.sp,
            ),
          ],
        ),
      ),
    );
  }
}