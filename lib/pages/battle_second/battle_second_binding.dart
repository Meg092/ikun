import 'package:get/get.dart';

import 'battle_second_logic.dart';

class BattleSecondBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => BattleSecondLogic());
  }
}