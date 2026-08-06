import 'package:e_commerce/core/helper/my_navigator.dart';
import 'package:e_commerce/core/utils/app_assets.dart';
import 'package:e_commerce/core/utils/app_colors.dart';
import 'package:e_commerce/core/widgets/custom_btn.dart';
import 'package:e_commerce/core/widgets/custom_form_text.dart';
import 'package:e_commerce/core/widgets/custom_svg_wrapper.dart';
import 'package:e_commerce/features/auth/presentation/auth_cubit/login_cubit/login_cubit.dart';
import 'package:e_commerce/features/home/presentation/views/home_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../auth_cubit/login_cubit/login_state.dart';

class LoginViews extends StatelessWidget {
  const LoginViews({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>LoginCubit(),
      child: Scaffold(
        backgroundColor: AppColors.yellow,
        body:BlocConsumer<LoginCubit,LoginState>(
            listener: (context,state)
            {
              if(state is LoginErrorState){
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
              else if(state is LoginSuccessState){
                goTo(context, toPage: HomeView(),type:NavigatorType.remove);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    backgroundColor: Colors.green,
                    content: Row(
                      children: [
                        Icon(Icons.check_circle,color: AppColors.font2,),
                        SizedBox(width: 10.w,),
                        Text('Welcome ${state.user.name}')
                      ],
                    )));
              }
            },
            builder: (context,state){
              var cubit=LoginCubit.get(context);
             return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 50.h,),
            Row(
              children: [
                SizedBox(width: 10.w,),
                IconButton(onPressed: (){}, icon: CustomSvgWrapper(path: AppAssets.arrowBack)),
                SizedBox(width: 90.w,),
                Text('Hello!',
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
                    padding: const EdgeInsets.symmetric(horizontal: 36),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(height: 34.h,),
                        Text('Welcome',
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.black
                          ),),
                        SizedBox(height: 52.h,),
                        Text('Email'
                        ,style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 20.sp,
                            color: AppColors.black
                          ),
                        ),
                        SizedBox(height: 10.h,),
                        CustomFormText(
                            hintText: 'Enter email here',
                            controller:cubit.email ,
                            validator: (String?value){
                              if(value!=null&&value.isNotEmpty){return null;}
                              else{return 'This field is required';}
                            }),
                        SizedBox(height: 22.h,),
                        Text('Password '
                          ,style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 20.sp,
                              color: AppColors.black
                          ),
                        ),
                        SizedBox(height: 10.h,),
                        CustomFormText(
                            suffixIcon: IconButton(onPressed:cubit.changePasswordSecure, icon: CustomSvgWrapper(path: AppAssets.password)),
                            hintText: 'Enter password here',
                          controller: cubit.password,
                          obscureText: cubit.passwordSecure,
                          validator: (String?value){
                            if(value!=null&&value.isNotEmpty){return null;}
                            else{return 'This field is required';}
                          }),
                        SizedBox(height: 60.h,),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 50),
                          child: CustomBtn(onPressed: state is LoginLoadingState? null : cubit.onLoginPressed, text: 'Log In', colorBtn: AppColors.orangeBase, colorText: AppColors.font2),
                        )
                      ],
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
