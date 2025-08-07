import 'package:chatty/constants/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:fluttertoast/fluttertoast.dart';

extension NumsExtension on num {
  SizedBox get gap => SizedBox(width: toDouble(), height: toDouble());

  EdgeInsets get edgeInsetsAll => EdgeInsets.all(toDouble());
}

extension StringsExtension on String {
  Future<bool?> get showToast => Fluttertoast.showToast(msg: this, backgroundColor: AppColors.darkBlueColor, textColor: AppColors.whiteColor);
}
