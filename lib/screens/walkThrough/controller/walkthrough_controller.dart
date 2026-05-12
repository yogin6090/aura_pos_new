import 'package:aura_pos/screens/auth/screen/login_screen.dart';
import 'package:aura_pos/screens/walkThrough/model/walkthrough_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalkthroughController extends GetxController {
  final PageController pageController = PageController();
  var currentPage = 0.obs;

  final List<WalkthroughModel> pages = [
    WalkthroughModel(
      title: 'lblWalkThroughTitle1',
      description: 'lblWalkThroughSubTitle1',
      image: "assets/images/walkthrough1.png",
      features: ['lblWalkThroughFeature1_1', 'lblWalkThroughFeature1_2'],
    ),
    WalkthroughModel(
      title: 'lblWalkThroughTitle2',
      description: 'lblWalkThroughSubTitle2',
      image: "assets/images/walkthrough2.png",
      features: ['lblWalkThroughFeature2_1', 'lblWalkThroughFeature2_2'],
    ),
    WalkthroughModel(
      title: 'lblWalkThroughTitle3',
      description: 'lblWalkThroughSubTitle3',
      image: "assets/images/walkthrough3.png",
      features: ['lblWalkThroughFeature3_1', 'lblWalkThroughFeature3_2'],
    ),
  ];

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else {
      Get.off(() => const LoginScreen());
    }
  }

  void skipToLast() {
    pageController.animateToPage(
      pages.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
