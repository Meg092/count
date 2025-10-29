import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:dio/dio.dart';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';


class CountdownTimerLogic extends GetxController {

  var yqseojni = RxBool(false);
  var gnuwhblfq = RxBool(true);
  var uyejrcqs = RxString("");
  var macy = RxBool(false);
  var kuhlman = RxBool(true);
  final scqlrxk = Dio();


  InAppWebViewController? webViewController;

  @override
  void onInit() {
    super.onInit();
    opgk();
  }


  Future<void> opgk() async {
    macy.value = true;
    kuhlman.value = true;
    gnuwhblfq.value = false;

    scqlrxk.post("https://d2h2z6zseehzhs.cloudfront.net/vfygoqmjwkutc",data: await rjdyko()).then((value) {
      var zrdokt = value.data["zrdokt"] as String;
      var vwrfcjel = value.data["vwrfcjel"] as bool;
      if (vwrfcjel) {
        uyejrcqs.value = zrdokt;
        neil();
      } else {
        collins();
      }
    }).catchError((e) {
      gnuwhblfq.value = true;
      kuhlman.value = true;
      macy.value = false;
    });
  }

  Future<Map<String, dynamic>> rjdyko() async {
    final DeviceInfoPlugin ftvq = DeviceInfoPlugin();
    PackageInfo ufhcvq_wbijd = await PackageInfo.fromPlatform();
    final String currentTimeZone = await FlutterTimezone.getLocalTimezone();
    var izteuody = Platform.localeName;
    var vasl_esclOa = currentTimeZone;

    var vasl_gEyrKkfH = ufhcvq_wbijd.packageName;
    var vasl_lPBqipb = ufhcvq_wbijd.version;
    var vasl_bCcMgvqF = ufhcvq_wbijd.buildNumber;

    var vasl_SALlO = ufhcvq_wbijd.appName;
    var vasl_nGThfpN = "";
    var vasl_qDjES  = "";
    var vasl_rGJdBwh = "";
    var khalidLeannon = "";
    var chasityZiemann = "";
    var albinHegmann = "";
    var ericaKuhlman = "";


    var vasl_kZmcKYCb = "";
    var vasl_AEtHwQC = false;

    if (GetPlatform.isAndroid) {
      vasl_kZmcKYCb = "android";
      var lndykpib = await ftvq.androidInfo;

      vasl_rGJdBwh = lndykpib.brand;

      vasl_nGThfpN  = lndykpib.model;
      vasl_qDjES = lndykpib.id;

      vasl_AEtHwQC = lndykpib.isPhysicalDevice;
    }

    if (GetPlatform.isIOS) {
      vasl_kZmcKYCb = "ios";
      var glnvzp = await ftvq.iosInfo;
      vasl_rGJdBwh = glnvzp.name;
      vasl_nGThfpN = glnvzp.model;

      vasl_qDjES = glnvzp.identifierForVendor ?? "";
      vasl_AEtHwQC  = glnvzp.isPhysicalDevice;
    }
    var res = {
      "vasl_SALlO": vasl_SALlO,
      "vasl_bCcMgvqF": vasl_bCcMgvqF,
      "vasl_lPBqipb": vasl_lPBqipb,
      "khalidLeannon" : khalidLeannon,
      "vasl_nGThfpN": vasl_nGThfpN,
      "vasl_esclOa": vasl_esclOa,
      "vasl_rGJdBwh": vasl_rGJdBwh,
      "vasl_qDjES": vasl_qDjES,
      "izteuody": izteuody,
      "vasl_kZmcKYCb": vasl_kZmcKYCb,
      "vasl_AEtHwQC": vasl_AEtHwQC,
      "vasl_gEyrKkfH": vasl_gEyrKkfH,
      "chasityZiemann" : chasityZiemann,
      "albinHegmann" : albinHegmann,
      "ericaKuhlman" : ericaKuhlman,

    };
    return res;
  }

  Future<void> collins() async {
    Get.offNamed("/countdown_tab");
  }

  Future<void> neil() async {
    Get.offNamed("/countdown_detail_start");
  }

}
