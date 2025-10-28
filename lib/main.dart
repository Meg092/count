import 'package:count_down/pages/countdown_add/countdown_add_binding.dart';
import 'package:count_down/pages/countdown_add/countdown_add_view.dart';
import 'package:count_down/pages/countdown_create_countdown/countdown_create_countdown_binding.dart';
import 'package:count_down/pages/countdown_create_countdown/countdown_create_countdown_view.dart';
import 'package:count_down/pages/countdown_create_percentage/countdown_create_percentage_binding.dart';
import 'package:count_down/pages/countdown_create_percentage/countdown_create_percentage_view.dart';
import 'package:count_down/pages/countdown_detail/countdown_detail_binding.dart';
import 'package:count_down/pages/countdown_detail/countdown_detail_start.dart';
import 'package:count_down/pages/countdown_detail/countdown_detail_view.dart';
import 'package:count_down/pages/countdown_home/countdown_home_binding.dart';
import 'package:count_down/pages/countdown_home/countdown_home_view.dart';
import 'package:count_down/pages/countdown_set_background/countdown_set_background_binding.dart';
import 'package:count_down/pages/countdown_set_background/countdown_set_background_view.dart';
import 'package:count_down/pages/countdown_settings/countdown_settings_binding.dart';
import 'package:count_down/pages/countdown_settings/countdown_settings_view.dart';
import 'package:count_down/pages/countdown_tab/countdown_tab_binding.dart';
import 'package:count_down/pages/countdown_tab/countdown_tab_view.dart';
import 'package:count_down/pages/countdown_timer/countdown_timer_binding.dart';
import 'package:count_down/pages/countdown_timer/countdown_timer_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'db_countdown/data.dart';

Color primaryColor = const Color(0xFF00A8E8);
Color bgColor = const Color(0xFF1A1A1A);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await Get.putAsync(() => DB().init());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          getPages: Counts,
          initialRoute: '/',
          theme: ThemeData(
            useMaterial3: true,
            primaryColor: primaryColor,
            scaffoldBackgroundColor: bgColor,
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              surface: const Color(0xFFFFFFFF),
            ),
            appBarTheme: const AppBarTheme(
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: true,
              titleTextStyle: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF0F0F0F),
              ),
              backgroundColor: Colors.white,
              iconTheme: IconThemeData(size: 22, color: Color(0xFF0F0F0F)),
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              selectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
              ),
              showSelectedLabels: true,
              showUnselectedLabels: true,
              selectedItemColor: Color(0xFFC9743B),
              unselectedItemColor: Color(0xFF292929),
              elevation: 0,
              backgroundColor: Color(0xFFFFFFFF),
            ),
            inputDecorationTheme: const InputDecorationTheme(
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
            ),
            dividerTheme: DividerThemeData(
              thickness: 1,
              color: Colors.grey[200],
            ),
          ),
        );
      },
    );
  }
}
List<GetPage<dynamic>> Counts = [
  GetPage(
    name: '/',
    page: () => const CountdownTimerView(),
    binding: CountdownTimerBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_tab',
    page: () => const CountdownTabView(),
    binding: CountdownTabBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_home',
    page: () => const CountdownHomeView(),
    binding: CountdownHomeBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_add',
    page: () => const CountdownAddView(),
    binding: CountdownAddBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_create_countdown',
    page: () => const CountdownCreateCountdownView(),
    binding: CountdownCreateCountdownBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_create_percentage',
    page: () => const CountdownCreatePercentageView(),
    binding: CountdownCreatePercentageBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_detail',
    page: () => const CountdownDetailView(),
    binding: CountdownDetailBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_detail_start',
    page: () => CountdownDetailStart(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_settings',
    page: () => const CountdownSettingsView(),
    binding: CountdownSettingsBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/countdown_set_background',
    page: () => const CountdownSetBackgroundView(),
    binding: CountdownSetBackgroundBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
];