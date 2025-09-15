import 'package:get/get.dart';

import 'battle_third_logic.dart';

class BattleThirdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BattleThirdLogic());
  }
}