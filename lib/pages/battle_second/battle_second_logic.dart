import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:graphic_battle/main.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:styled_widget/styled_widget.dart';

class BattleSecondLogic extends GetxController {
  var type = 0.obs;

  var listLengths = [15, 15];

  void _checkPermission(int index) async {
    final status = await Permission.storage.request();
    if (status.isGranted) {
      ByteData bytes = await rootBundle.load('assets/${type.value == 0 ? 'head' : 'battle'}$index.png');
      final result = await ImageGallerySaver.saveImage(
        bytes.buffer.asUint8List(),
        quality: 100,
        name: 'local_image_${DateTime.now().millisecondsSinceEpoch}',
      );
      final isSuccess = result['isSuccess'];
      if (isSuccess) {
        Fluttertoast.showToast(msg: 'Saved successfully!');
        Get.back();
      }
    } else {
      Get.dialog(AlertDialog(
        title: const Text(
          'Permission denied',
          textAlign: TextAlign.center,
        ),
        content: const Text(
          'Please grant permission to save images to your album.',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              openAppSettings();
            },
            child: const Text('Open settings'),
          ),
        ],
      ));
    }
  }

  void showDialog(int index) {
    Get.dialog(
      AlertDialog(
        title: const Text(
          'Check',
          style: TextStyle(fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: SizedBox(
          width: 300,
          height: 240,
          child: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/${type.value == 0 ? 'head' : 'battle'}$index.png',
                width: 160,
                height: 160,
                fit: BoxFit.fill,
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: 260,
              height: 50,
              alignment: Alignment.center,
              child: const Text(
                'Save to Album',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.white),
              ),
            )
                .decorated(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(12))
                .gestures(onTap: () {
                  _checkPermission(index);
            })
          ].toColumn(),
        ),
      ),
    );
  }
}
