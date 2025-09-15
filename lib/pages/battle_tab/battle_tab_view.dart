import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graphic_battle/pages/battle_first/battle_first_view.dart';

import '../battle_second/battle_second_view.dart';
import '../battle_third/battle_third_view.dart';
import 'battle_tab_logic.dart';

class BattleTabWidget extends GetView<BattleTabLogic> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: controller.pageController,
        children: [
          BattleFirstWidget(),
          BattleSecondWidget(),
          BattleThirdWidget(),
        ],
      ),
      bottomNavigationBar: Obx(()=>_navBaBars()),
    );
  }

  Widget _navBaBars() {
    return BottomNavigationBar(
      items: [
        BottomNavigationBarItem(
          icon: Image.asset('assets/item0Grey.png',width: 22,height: 22,fit: BoxFit.cover,),
          activeIcon: Image.asset('assets/item0Light.png',width: 22,height: 22,fit: BoxFit.cover,),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/item1Grey.png',width: 22,height: 22,fit: BoxFit.cover,),
          activeIcon: Image.asset('assets/item1Light.png',width: 22,height: 22,fit: BoxFit.cover,),
          label: 'Photo',
        ),
        BottomNavigationBarItem(
          icon: Image.asset('assets/item2Grey.png',width: 22,height: 22,fit: BoxFit.cover,),
          activeIcon: Image.asset('assets/item2Light.png',width: 22,height: 22,fit: BoxFit.cover,),
          label: 'Setting',
        ),
      ],
      currentIndex: controller.currentIndex.value,
      onTap: (index) {
        controller.currentIndex.value = index;
        controller.pageController.jumpToPage(index);
      },
    );
  }
}
