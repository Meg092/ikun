import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graphic_battle/pages/battle_first/battle_first_binding.dart';
import 'package:graphic_battle/pages/battle_first/battle_first_view.dart';
import 'package:graphic_battle/pages/battle_main/battle_main_binding.dart';
import 'package:graphic_battle/pages/battle_main/battle_main_view.dart';
import 'package:graphic_battle/pages/battle_second/battle_second_binding.dart';
import 'package:graphic_battle/pages/battle_second/battle_second_view.dart';
import 'package:graphic_battle/pages/battle_tab/battle_tab_binding.dart';
import 'package:graphic_battle/pages/battle_tab/battle_tab_view.dart';
import 'package:graphic_battle/pages/battle_third/battle_third_bind.dart';
import 'package:graphic_battle/pages/battle_third/battle_third_binding.dart';
import 'package:graphic_battle/pages/battle_third/battle_third_view.dart';

Color primaryColor = const Color(0xffff8400);
Color bgColor = const Color(0xfffffaf2);

List wordsList = [
  [
    'Thai Pants Hot',
    'Zundu fake du',
    'Who among my family members understands?',
    'Digging wild vegetables',
    'Hakimi',
    'Juejuezi',
    'Bolt Q',
    'Resbai',
    'Awesome',
    'Lie flat',
    'Involution',
    'Social Death',
    'YYDS',
    "I don't have K",
    'U1S1',
    'XSWL',
    'NSDD',
    'Retreat! Retreat! Retreat!',
    'I want to eat fish',
    'NBCS',
    'EMO',
    'Two and a half years',
    'Practicing Kun',
    'What are you doing',
    'Really too beautiful',
    'You’re so annoying',
    'Crow',
    'Aiyo',
    'Haha',
    'Cai Xukun'
  ],
  [
    'Ok Ok',
    'At first, it was to her',
    'Two yuan once',
    'He has poor digestion',
    'Why would you say such things',
    'You want some too',
    'Stop calling me fat',
    'What are you guys doing',
    'You all are too mean',
    'You’re too shallow',
    'What songs do you want to hear',
    'What do you think',
    'You’re all my girlfriends now',
    'Just having you by my side is enough',
    'Let him say it',
    'Come here, want me to pinch your face',
    'If you keep calling me fat, I’ll get even fatter',
    'So far, no one has guessed right',
    'Time to eat',
    'Where did you suddenly appear from',
  ],
  [
    'What are you doing ♀',
    'Philosophy (Peerlessly Cute Wan)',
    'Heavenly Realm Young Chicken',
    'Little Hen',
    'Happy (Peerlessly Cute Wan)',
  ]
];

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      getPages: IKUN,
      initialRoute: '/',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: primaryColor,
        scaffoldBackgroundColor: bgColor,
        colorScheme: ColorScheme.light(
          primary: primaryColor,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 20,
          ),
        ),
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          selectedItemColor: primaryColor,
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
          elevation: 0,
          backgroundColor: Colors.white,
        ),
      ),
    );
  }
}
List<GetPage<dynamic>> IKUN = [
  GetPage(name: '/', page: () => BattleMainView(), binding: BattleMainBinding()),
  GetPage(name: '/battle_tab', page: () => BattleTabWidget(), binding: BattleTabBinding()),
  GetPage(name: '/battle_first', page: () => BattleFirstWidget(), binding: BattleFirstBinding()),
  GetPage(name: '/battle_second', page: () => BattleSecondWidget(), binding: BattleSecondBinding()),
  GetPage(name: '/battle_history', page: () => BattleThirdBind()),
  GetPage(name: '/battle_third', page: () => BattleThirdWidget(), binding: BattleThirdBinding()),
];