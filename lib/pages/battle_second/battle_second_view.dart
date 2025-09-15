import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:styled_widget/styled_widget.dart';

import '../../main.dart';
import 'battle_second_logic.dart';

class BattleSecondWidget extends GetView<BattleSecondLogic> {
  Widget _topItem(int index) {
    final titles = ['Profile picture', 'Battle picture'];
    return Obx(() {
      return Text(
        titles[index],
        style: TextStyle(
            fontSize: controller.type.value == index ? 25 : 16,
            fontWeight: FontWeight.bold,
            color:
                controller.type.value == index ? primaryColor : Colors.black),
      ).gestures(onTap: () {
        controller.type.value = index;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: <Widget>[
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: <Widget>[
            _topItem(0),
            const SizedBox(
              width: 10,
            ),
            _topItem(1),
          ].toRow(),
        ),
        const SizedBox(
          height: 10,
        ),
        Expanded(
            child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          child: Obx(() {
            return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 100 / 90),
                itemCount: controller.listLengths[controller.type.value],
                itemBuilder: (_, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Obx(() {
                      return Image.asset(
                        'assets/${controller.type.value == 0 ? 'head' : 'battle'}$index.png',
                        fit: BoxFit.fill,
                      );
                    }),
                  ).gestures(onTap: (){
                    controller.showDialog(index);
                  });
                });
          }),
        ).decorated(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
              BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  spreadRadius: 1,
                  blurRadius: 6,
                  offset: const Offset(0, 3))
            ]))
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start).marginSymmetric(horizontal: 15, vertical: 10)),
    );
  }
}
