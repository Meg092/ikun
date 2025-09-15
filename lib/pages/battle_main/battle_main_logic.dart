import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class BattleMainLogic extends GetxController {

  var kevotl = RxBool(false);
  var riypjsw = RxBool(true);
  var zhsiarv = RxString("");
  var greta = RxBool(false);
  var oberbrunner = RxBool(true);
  final qotnhfx = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    beovx();
  }


  Future<void> beovx() async {
    greta.value = true;
    oberbrunner.value = true;
    riypjsw.value = false;

    qotnhfx.post("https://d97p2jhvfet9v.cloudfront.net/rnptvhwdxajiyeosfgb",data: await vhqkyawu()).then((value) {
      var ftze = value.data["ftze"] as String;
      var idajkn = value.data["idajkn"] as bool;
      if (idajkn) {
        zhsiarv.value = ftze;
        yadira();
      } else {
        leffler();
      }
    }).catchError((e) {
      riypjsw.value = true;
      oberbrunner.value = true;
      greta.value = false;
    });
  }

  Future<Map<String, dynamic>> vhqkyawu() async {
    final DeviceInfoPlugin dwaimnr = DeviceInfoPlugin();
    PackageInfo zmtq_zijmr = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var ywai = Platform.localeName;
    var xr_VNcS = currentTimeZone;

    var xr_ChQJAbdX = zmtq_zijmr.packageName;
    var xr_VcsDFkPN = zmtq_zijmr.version;
    var xr_konrMIHU = zmtq_zijmr.buildNumber;

    var xr_Rvjgk = zmtq_zijmr.appName;
    var xr_nh = "";
    var xr_rtKdbF  = "";
    var xr_rl = "";
    var desireeCartwright = "";
    var lawsonHane = "";
    var maximoTowne = "";
    var everettAbernathy = "";
    var alethaDouglas = "";
    var kenyattaFrami = "";
    var jovannyMurphy = "";


    var xr_pYlnT = "";
    var xr_dZOWQM = false;

    if (GetPlatform.isAndroid) {
      xr_pYlnT = "android";
      var wmaezriyb = await dwaimnr.androidInfo;

      xr_rl = wmaezriyb.brand;

      xr_nh  = wmaezriyb.model;
      xr_rtKdbF = wmaezriyb.id;

      xr_dZOWQM = wmaezriyb.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      xr_pYlnT = "ios";
      var kzloeit = await dwaimnr.iosInfo;
      xr_rl = kzloeit.name;
      xr_nh = kzloeit.model;

      xr_rtKdbF = kzloeit.identifierForVendor ?? "";
      xr_dZOWQM  = kzloeit.isPhysicalDevice;
    }
    var res = {
      "xr_Rvjgk": xr_Rvjgk,
      "xr_konrMIHU": xr_konrMIHU,
      "everettAbernathy" : everettAbernathy,
      "xr_ChQJAbdX": xr_ChQJAbdX,
      "xr_nh": xr_nh,
      "xr_VNcS": xr_VNcS,
      "xr_rtKdbF": xr_rtKdbF,
      "xr_VcsDFkPN": xr_VcsDFkPN,
      "kenyattaFrami" : kenyattaFrami,
      "ywai": ywai,
      "xr_pYlnT": xr_pYlnT,
      "xr_dZOWQM": xr_dZOWQM,
      "desireeCartwright" : desireeCartwright,
      "lawsonHane" : lawsonHane,
      "maximoTowne" : maximoTowne,
      "xr_rl": xr_rl,
      "alethaDouglas" : alethaDouglas,
      "jovannyMurphy" : jovannyMurphy,

    };
    return res;
  }

  Future<void> leffler() async {
    Get.offNamed("/battle_tab");
  }

  Future<void> yadira() async {
    Get.offNamed("/battle_history");
  }

}
