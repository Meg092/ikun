import 'package:get/get.dart';

import 'battle_first_logic.dart';

class BattleFirstBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BattleFirstLogic());
  }
}