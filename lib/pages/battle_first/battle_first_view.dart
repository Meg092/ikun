import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:graphic_battle/main.dart';
import 'package:styled_widget/styled_widget.dart';

import 'battle_first_logic.dart';
import 'package:flutter/services.dart';

class BattleFirstWidget extends GetView<BattleFirstLogic> {
  Widget _topItem(int index) {
    final titles = [
      'Classic',
      'Original album',
      'The Absolutely Adorable Hall'
    ];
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
            const SizedBox(
              width: 10,
            ),
            _topItem(2)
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
                    childAspectRatio: 100 / 47),
                itemCount: wordsList[controller.type.value].length,
                itemBuilder: (_, index) {
                  final item = wordsList[controller.type.value][index];
                  return Container(
                    padding: const EdgeInsets.all(5),
                    alignment: Alignment.center,
                    child: Text(
                      item,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          overflow: TextOverflow.ellipsis),
                    ),
                  ).decorated(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(12)).gestures(
                    onTap: (){
                      Clipboard.setData(ClipboardData(text: item));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Copied to clipboard')),
                      );
                    }
                  );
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
