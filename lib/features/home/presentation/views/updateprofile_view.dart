import 'package:dio/dio.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_btn.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_get_user_data/get_user_data_cubit.dart';
import 'package:e_commerce/features/home/presentation/cubit_home/cubit_get_user_data/get_user_data_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../cubit_home/cubit_update_profile/updateprofile_cubit.dart';

class MyProfileView extends StatefulWidget {
  const MyProfileView({super.key});

  @override
  State<MyProfileView> createState() => _MyProfileViewState();
}

class _MyProfileViewState extends State<MyProfileView> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return  MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ProfileCubit()..getUserData(),
        ),
        BlocProvider(
          create: (_) => UpdateProfileCubit(),
        ),
      ],
      child: BlocConsumer<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileSuccessState) {
            nameController.text = state.user.name ?? "";
            phoneController.text = state.user.phone ?? "";
          }
        },
        builder: (context, state) {
          if (state is ProfileLoadingState) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          if (state is ProfileErrorState) {
            return Scaffold(
              body: Center(
                child: Text(state.error.message),
              ),
            );
          }

          if (state is ProfileSuccessState) {
            return Scaffold(
              backgroundColor: AppColors.yellow,
              body: SafeArea(
                child: Column(
                  children: [
                    SizedBox(height: 20.h),

                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            icon: CustomSvgWrapper(
                              path: AppAssets.arrowBack,
                            ),
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                "My Profile",
                                style: TextStyle(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: 48.w),
                        ],
                      ),
                    ),

                    SizedBox(height: 20.h),

                    Expanded(
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(25.w),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(35.r),
                            topRight: Radius.circular(35.r),
                          ),
                        ),
                        child: Column(
                          children: [

                            Stack(
                              children: [
                                CircleAvatar(
                                  radius: 60.r,
                                  backgroundImage: NetworkImage(
                                    state.user.imagePath ?? "",
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: CircleAvatar(
                                    radius: 15.r,
                                    backgroundColor: AppColors.orangeBase,
                                    child: Icon(
                                      Icons.camera_alt,
                                      color: Colors.white,
                                      size: 15.sp,
                                    ),
                                  ),
                                )
                              ],
                            ),

                            SizedBox(height: 30.h),

                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Full Name",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.sp,
                                ),
                              ),
                            ),

                            SizedBox(height: 10.h),

                            TextFormField(
                              controller: nameController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: AppColors.yellowLight,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.r),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),

                            SizedBox(height: 25.h),

                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                "Phone Number",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18.sp,
                                ),
                              ),
                            ),

                            SizedBox(height: 10.h),

                            TextFormField(
                              controller: phoneController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: AppColors.yellowLight,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15.r),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),

                            SizedBox(height: 40.h),

                            SizedBox(
                              width: 170.w,
                              height: 45.h,
                              child: CustomBtn(onPressed: () {
                                context.read<UpdateProfileCubit>().updateProfile(
                                  name: nameController.text,
                                  phone: phoneController.text,
                                );
                              }, text: 'Update Profile', colorBtn: AppColors.orangeBase, colorText: AppColors.font2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}