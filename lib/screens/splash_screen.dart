import 'dart:async';
import 'package:aura_pos/screens/walkThrough/screen/walkthrough_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuraSplashScreen extends StatefulWidget {
  const AuraSplashScreen({super.key});

  @override
  State<AuraSplashScreen> createState() => _AuraSplashScreenState();
}

class _AuraSplashScreenState extends State<AuraSplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Get.off(() => const WalkthroughScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F5), // bg-zinc-100
      body: Stack(
        children: [
          /// Background Blur Circles
          Positioned(
            top: -80,
            right: -80,
            child: _blurCircle(),
          ),
          Positioned(
            bottom: -60,
            left: -60,
            child: _blurCircle(),
          ),
      
         
      
          /// Center Content
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),

                  /// Logo Section
                  Column(
                    children: [
                      Container(
                        height: 112,
                        width: 112,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          border: Border.all(
                            color: const Color(0x1ADC813A),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFDC813A).withOpacity(0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: const Icon(
                          Icons.restaurant,
                          size: 64,
                          color: Color(0xFFDC813A),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        "Aura POS",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 1,
                          fontFamily: 'PlayfairDisplay',
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "EXCELLENCE REIMAGINED",
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 5,
                          fontWeight: FontWeight.w600,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  /// Bottom Section
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      children: [
                        const Text(
                          "Powered by",
                          style: TextStyle(
                            fontSize: 9,
                            letterSpacing: 3,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          "AURA ECOSYSTEM",
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFDC813A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      
        
        ],
      ),
    );
  }

  Widget _blurCircle() {
    return Container(
      height: 200,
      width: 200,
      decoration: const BoxDecoration(
        color: Color(0x0FDC813A),
        shape: BoxShape.circle,
      ),
    );
  }
}
