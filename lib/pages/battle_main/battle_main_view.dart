import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'battle_main_logic.dart';

class BattleMainView extends GetView<BattleMainLogic> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(
          () => controller.oberbrunner.value
              ? const CircularProgressIndicator(color: Colors.deepOrange)
              : buildError(),
        ),
      ),
    );
  }

  Widget buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              controller.beovx();
            },
            icon: const Icon(
              Icons.restart_alt,
              size: 50,
            ),
          ),
        ],
      ),
    );
  }
}
