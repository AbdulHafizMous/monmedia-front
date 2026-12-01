import 'package:flutter/material.dart';

import 'package:get/get.dart';
// import 'package:monmedia/app/components/app_bar_wi.dart';
import 'package:monmedia/app/modules/pages/payement_fail.dart';

import '../controllers/pay_fail_controller.dart';

class PayFailView extends GetView<PayFailController> {
  const PayFailView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      // PreferredSize(
      //   preferredSize: Size.fromHeight(60),
      //   child: AppBarWi(),
      // ),
      body: PayementFail(),
    );
  }
}
