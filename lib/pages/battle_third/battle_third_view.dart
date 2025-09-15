import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import 'battle_third_logic.dart';

class BattleThirdWidget extends GetView<BattleThirdLogic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: <Widget>[
            const Text(
              'Setting',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              child: SizedBox(
                height: 40,
                child: <Widget>[
                  const Text('About app'),
                  Obx(() {
                    return Text(
                      controller.appVersion.value,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    );
                  })
                ].toRow(mainAxisAlignment: MainAxisAlignment.spaceBetween),
              ),
            ).decorated(
                color: Colors.white, borderRadius: BorderRadius.circular(15))
          ].toColumn(crossAxisAlignment: CrossAxisAlignment.start).marginSymmetric(horizontal: 15)),
    );
  }
}
