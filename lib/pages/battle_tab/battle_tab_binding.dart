import 'package:get/get.dart';

import '../battle_first/battle_first_logic.dart';
import '../battle_second/battle_second_logic.dart';
import '../battle_third/battle_third_logic.dart';
import 'battle_tab_logic.dart';

class BattleTabBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BattleTabLogic());
    Get.lazyPut(() => BattleFirstLogic());
    Get.lazyPut(() => BattleSecondLogic());
    Get.lazyPut(() => BattleThirdLogic());
  }
}