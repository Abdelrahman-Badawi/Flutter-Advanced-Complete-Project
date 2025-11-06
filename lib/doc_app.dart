import 'package:advance_project/core/helpers/extensions.dart';
import 'package:advance_project/core/routing/app_route.dart';
import 'package:advance_project/core/routing/routes.dart';
import 'package:advance_project/core/theming/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DocApp extends StatelessWidget {
  const DocApp({super.key, required this.appRouter});
  final AppRouter appRouter;

  @override
  Widget build(BuildContext context) {
  
    return ScreenUtilInit(
      designSize: const Size(375, 812)  ,
      minTextAdapt: true,
       child : MaterialApp(
        title: 'Doc App',
        theme: ThemeData(primaryColor: ColorManager.mainBlue,scaffoldBackgroundColor: Colors.white),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: appRouter.generateRoute,
      initialRoute: Routes.onBoarding,
    ));
  }
}
