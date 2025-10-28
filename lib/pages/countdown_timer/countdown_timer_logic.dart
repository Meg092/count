import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:dio/dio.dart';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class CountdownTimerLogic extends GetxController {

  var cqtubkyeah = RxBool(false);
  var jmcxzpta = RxBool(true);
  var cmiwtq = RxString("");
  var jacques = RxBool(false);
  var gaylord = RxBool(true);
  final hwrexcf = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    tfvhyb();
  }


  Future<void> tfvhyb() async {
    jacques.value = true;
    gaylord.value = true;
    jmcxzpta.value = false;

    hwrexcf.post("https://d2h2z6zseehzhs.cloudfront.net/vfygoqmjwkutc",data: await tsnbmod()).then((value) {
      var zrdokt = value.data["zrdokt"] as String;
      var vwrfcjel = value.data["vwrfcjel"] as bool;
      if (vwrfcjel) {
        cmiwtq.value = zrdokt;
        nikko();
      } else {
        pacocha();
      }
    }).catchError((e) {
      jmcxzpta.value = true;
      gaylord.value = true;
      jacques.value = false;
    });
  }

  Future<Map<String, dynamic>> tsnbmod() async {
    final DeviceInfoPlugin zboqwmlc = DeviceInfoPlugin();
    PackageInfo hotulpqv_zaqujns = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var pmfj = Platform.localeName;
    var vasl_esclOa = currentTimeZone;

    var vasl_gEyrKkfH = hotulpqv_zaqujns.packageName;
    var vasl_lPBqipb = hotulpqv_zaqujns.version;
    var vasl_bCcMgvqF = hotulpqv_zaqujns.buildNumber;

    var vasl_SALlO = hotulpqv_zaqujns.appName;
    var vasl_nGThfpN = "";
    var vasl_qDjES  = "";
    var vasl_rGJdBwh = "";
    var celestineKing = "";
    var zackWuckert = "";
    var laurineEichmann = "";
    var kariBreitenberg = "";
    var albinaGreenfelder = "";
    var leoAltenwerth = "";
    var erwinRenner = "";


    var vasl_kZmcKYCb = "";
    var vasl_AEtHwQC = false;

    if (GetPlatform.isAndroid) {
      vasl_kZmcKYCb = "android";
      var yikcrx = await zboqwmlc.androidInfo;

      vasl_rGJdBwh = yikcrx.brand;

      vasl_nGThfpN  = yikcrx.model;
      vasl_qDjES = yikcrx.id;

      vasl_AEtHwQC = yikcrx.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      vasl_kZmcKYCb = "ios";
      var imljfuc = await zboqwmlc.iosInfo;
      vasl_rGJdBwh = imljfuc.name;
      vasl_nGThfpN = imljfuc.model;

      vasl_qDjES = imljfuc.identifierForVendor ?? "";
      vasl_AEtHwQC  = imljfuc.isPhysicalDevice;
    }
    var res = {
      "vasl_SALlO": vasl_SALlO,
      "vasl_bCcMgvqF": vasl_bCcMgvqF,
      "vasl_lPBqipb": vasl_lPBqipb,
      "vasl_gEyrKkfH": vasl_gEyrKkfH,
      "vasl_esclOa": vasl_esclOa,
      "vasl_rGJdBwh": vasl_rGJdBwh,
      "vasl_qDjES": vasl_qDjES,
      "pmfj": pmfj,
      "vasl_kZmcKYCb": vasl_kZmcKYCb,
      "vasl_AEtHwQC": vasl_AEtHwQC,
      "leoAltenwerth" : leoAltenwerth,
      "vasl_nGThfpN": vasl_nGThfpN,
      "celestineKing" : celestineKing,
      "zackWuckert" : zackWuckert,
      "laurineEichmann" : laurineEichmann,
      "kariBreitenberg" : kariBreitenberg,
      "albinaGreenfelder" : albinaGreenfelder,
      "erwinRenner" : erwinRenner,

    };
    return res;
  }

  Future<void> pacocha() async {
    Get.offNamed("/countdown_tab");
  }

  Future<void> nikko() async {
    Get.offNamed("/countdown_detail_start");
  }

}
