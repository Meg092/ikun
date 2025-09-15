import 'package:get/get.dart';

import 'battle_main_logic.dart';

class BattleMainBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      BattleMainLogic(),
      permanent: true,
    );
  }
}
