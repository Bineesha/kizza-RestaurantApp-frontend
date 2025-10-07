import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:kizza_app/page/login_page.dart';
import 'package:kizza_app/theme/theme.dart';

void main(){
  runApp(MyApp()
  );
}
class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
          designSize: const Size(392, 829),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp(
              // navigatorKey: navigatorKey,
              themeMode: ThemeMode.system,
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                fontFamily: 'PlusJakartaSans',
                bottomSheetTheme:
                    const BottomSheetThemeData(backgroundColor: Colors.white),
                iconTheme: const IconThemeData(color: Colors.black45),
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
                useMaterial3: true,
              ),
              home:  LoginPage(),
            );
          });
  }
  }
