import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';
import 'constants.dart';

void main() {
  runApp(const FacebookApp());
}

class FacebookApp extends StatelessWidget {
  const FacebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: APP_NAME,
        theme: ThemeData(
          primaryColor: FB_PRIMARY,
          scaffoldBackgroundColor: FB_TEXT_COLOR_WHITE,
          colorScheme: ColorScheme.fromSeed(
            seedColor: FB_PRIMARY,
          ),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      );
      },
    );
  }
}

class NewsFeedScreenPlaceholder extends StatelessWidget {
  const NewsFeedScreenPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}
