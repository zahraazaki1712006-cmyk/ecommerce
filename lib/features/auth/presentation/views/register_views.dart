import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_btn.dart';
import 'package:e_commerce/core/widgets/custom_form_text.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/auth/presentation/auth_cubit/cubit_register/state_register.dart';
import 'package:e_commerce/features/auth/presentation/auth_cubit/login_cubit/login_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../auth_cubit/cubit_register/cubit_register.dart';
import '../auth_cubit/login_cubit/login_state.dart';

class RegisterViews extends StatelessWidget {
  const RegisterViews({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>RegisterCubit(),
      child: Scaffold(
          backgroundColor: AppColors.yellow,
          body:BlocConsumer<RegisterCubit,RegisterState>(
              listener: (context,state)
              {
                if(state is RegisterErrorState){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.red,
                      content: Row(
                        children: [
                          Icon(Icons.info,color: AppColors.font2,),
                          SizedBox(width: 10.w,),
                          Text(state.errorModel.message)
                        ],
                      )
                  )
                  );
                }
                else if(state is RegisterSuccessState){
                  goTo(context, toPage: Scaffold(),type:NavigatorType.remove);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      backgroundColor: Colors.green,
                      content: Row(
                        children: [
                          Icon(Icons.check_circle,color: AppColors.font2,),
                          SizedBox(width: 10.w,),
                          Text(state.message)
                        ],
                      )));
                }
              },
              builder: (context,state){
                var cubit=RegisterCubit.get(context);
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 50.h,),
                    Row(
                      children: [
                        SizedBox(width: 10.w,),
                        IconButton(onPressed: (){}, icon: CustomSvgWrapper(path: AppAssets.arrowBack)),
                        SizedBox(width: 90.w,),
                        Text('New Account',
                          style: TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 24.sp,
                              color:AppColors.font2
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 50.h,),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                            color: AppColors.font2,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30.r),
                                topRight:Radius.circular(30.r)
                            )
                        ),
                        child: Form(
                          key: cubit.formKey,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 50),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(height: 20.h,),
                                  Text('Full name'
                                    ,style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20.sp,
                                        color: AppColors.black
                                    ),
                                  ),
                                  SizedBox(height: 5.h,),
                                  CustomFormText(
                                      hintText: 'Enter Full name here',
                                      controller:cubit.fallName ,
                                      validator: (String?value){
                                        if(value!=null&&value.isNotEmpty){return null;}
                                        else{return 'This field is required';}
                                      }),
                                  SizedBox(height: 8.h,),
                                  Text('Email'
                                    ,style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20.sp,
                                        color: AppColors.black
                                    ),
                                  ),
                                  SizedBox(height: 5.h,),
                                  CustomFormText(
                                      hintText: 'Enter email here',
                                      controller:cubit.email ,
                                      validator: (String?value){
                                        if(value!=null&&value.isNotEmpty){return null;}
                                        else{return 'This field is required';}
                                      }),
                                  SizedBox(height: 8.h,),
                                  Text('Mobile Number'
                                    ,style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20.sp,
                                        color: AppColors.black
                                    ),
                                  ),
                                  SizedBox(height: 5.h,),
                                  CustomFormText(
                                      hintText: 'Enter phoneNumber here',
                                      controller:cubit.phone ,
                                      validator: (String?value){
                                        if(value!=null&&value.isNotEmpty){return null;}
                                        else{return 'This field is required';}
                                      }),
                                  SizedBox(height: 8.h,),
                                  Text('Password '
                                    ,style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20.sp,
                                        color: AppColors.black
                                    ),
                                  ),
                                  SizedBox(height: 5.h,),
                                  CustomFormText(
                                      suffixIcon: IconButton(onPressed:cubit.changePasswordSecureState, icon: CustomSvgWrapper(path: AppAssets.password)),
                                      hintText: 'Enter password here',
                                      controller: cubit.password,
                                      obscureText: cubit.passwordSecure,
                                      validator: (String?value){
                                        if(value!=null&&value.isNotEmpty){return null;}
                                        else{return 'This field is required';}
                                      }),
                                  SizedBox(height: 8.h,),
                                  Text('Confirm Password '
                                    ,style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 20.sp,
                                        color: AppColors.black
                                    ),
                                  ),
                                  SizedBox(height: 5.h,),
                                  CustomFormText(
                                      suffixIcon: IconButton(onPressed:cubit.changePasswordSecureState, icon: CustomSvgWrapper(path: AppAssets.password)),
                                      hintText: 'Enter password here',
                                      controller: cubit.passwordConfirm,
                                      obscureText: cubit.passwordSecure,
                                      validator: (String?value){
                                        if(value!=null&&value.isNotEmpty){return null;}
                                        else{return 'This field is required';}
                                      }),
                                  SizedBox(height: 30.h,),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 50),
                                    child: CustomBtn(onPressed: state is LoginLoadingState? null : cubit.onRegisterPressed, text: 'Sign Up', colorBtn: AppColors.orangeBase, colorText: AppColors.font2),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                
                  ],
                );
              }
          )
      ),
    );

  }
}
