import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class OtpController extends GetxController {
  final List<TextEditingController> controllers = List.generate(4, (_) => TextEditingController());
  late final List<FocusNode> focusNodes;

  var otp = "".obs;

  @override
  void onInit() {
    super.onInit();
    focusNodes = List.generate(4, (index) {
      final node = FocusNode();
      node.onKeyEvent = (node, event) {
        if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.backspace) {
          if (controllers[index].text.isNotEmpty) {
            controllers[index].clear();
            _updateOtp();
            return KeyEventResult.handled;
          } else if (index > 0) {
            focusNodes[index - 1].requestFocus();
            return KeyEventResult.handled;
          }
        }
        return KeyEventResult.ignored;
      };
      return node;
    });
  }

  void onDigitChanged(int index, String value) {
    if (value.isNotEmpty) {
      if (index < 3) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }
    _updateOtp();
  }

  void _updateOtp() {
    otp.value = controllers.map((c) => c.text).join();
  }

  @override
  void onClose() {
    for (var c in controllers) {
      c.dispose();
    }
    for (var f in focusNodes) {
      f.dispose();
    }
    super.onClose();
  }
}
