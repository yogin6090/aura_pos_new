import 'package:aura_pos/locale/base_language.dart';
import 'package:aura_pos/screens/walkThrough/controller/walkthrough_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalkthroughScreen extends StatelessWidget {
  const WalkthroughScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(WalkthroughController());

    return Scaffold(
      body: Stack(
        children: [
          // Background Images PageView
          PageView.builder(
            controller: controller.pageController,
            itemCount: controller.pages.length,
            onPageChanged: controller.onPageChanged,
            itemBuilder: (context, index) {
              return Image.asset(
                controller.pages[index].image,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.image, size: 100, color: Colors.grey)),
                  );
                },
              );
            },
          ),

          // Bottom Content Container
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.45,
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: Obx(() => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      _getTitle(context, controller.pages[controller.currentPage.value].title),
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Description
                    if (_getDescription(context, controller.pages[controller.currentPage.value].description) != null && _getDescription(context, controller.pages[controller.currentPage.value].description)!.isNotEmpty)
                      Text(
                        _getDescription(context, controller.pages[controller.currentPage.value].description)!,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                          height: 1.4,
                        ),
                      ),
                    
                    const SizedBox(height: 20),

                    // Features List
                    Column(
                      children: controller.pages[controller.currentPage.value].features.map((featureKey) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  color: Color(0x1ADC813A),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.check, size: 12, color: Color(0xFFDC813A)),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                _getFeature(context, featureKey),
                                style: const TextStyle(fontSize: 13, color: Colors.black87, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),

                    const Spacer(),

                    // Indicators & Buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: List.generate(
                            controller.pages.length,
                            (index) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.only(right: 8),
                              height: 6,
                              width: controller.currentPage.value == index ? 20 : 6,
                              decoration: BoxDecoration(
                                color: controller.currentPage.value == index
                                    ? const Color(0xFFDC813A)
                                    : const Color(0xFFE4E4E7),
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 140,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: controller.nextPage,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFDC813A),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              controller.currentPage.value == 2 
                                ? BaseLanguage.of(context).lblWalkThroughGetStartedButton 
                                : BaseLanguage.of(context).lblWalkThroughNextButton,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                )),
              ),
            ),
          ),
          
          // Status Bar Mock
         
        ],
      ),
    );
  }

  String _getTitle(BuildContext context, String key) {
    if (key == 'lblWalkThroughTitle1') return BaseLanguage.of(context).lblWalkThroughTitle1;
    if (key == 'lblWalkThroughTitle2') return BaseLanguage.of(context).lblWalkThroughTitle2;
    if (key == 'lblWalkThroughTitle3') return BaseLanguage.of(context).lblWalkThroughTitle3;
    return key;
  }

  String? _getDescription(BuildContext context, String? key) {
    if (key == 'lblWalkThroughSubTitle1') return BaseLanguage.of(context).lblWalkThroughSubTitle1;
    if (key == 'lblWalkThroughSubTitle2') return BaseLanguage.of(context).lblWalkThroughSubTitle2;
    if (key == 'lblWalkThroughSubTitle3') return BaseLanguage.of(context).lblWalkThroughSubTitle3;
    return key;
  }

  String _getFeature(BuildContext context, String key) {
    if (key == 'lblWalkThroughFeature1_1') return BaseLanguage.of(context).lblWalkThroughFeature1_1;
    if (key == 'lblWalkThroughFeature1_2') return BaseLanguage.of(context).lblWalkThroughFeature1_2;
    if (key == 'lblWalkThroughFeature2_1') return BaseLanguage.of(context).lblWalkThroughFeature2_1;
    if (key == 'lblWalkThroughFeature2_2') return BaseLanguage.of(context).lblWalkThroughFeature2_2;
    if (key == 'lblWalkThroughFeature3_1') return BaseLanguage.of(context).lblWalkThroughFeature3_1;
    if (key == 'lblWalkThroughFeature3_2') return BaseLanguage.of(context).lblWalkThroughFeature3_2;
    return key;
  }
}
