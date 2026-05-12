import 'package:aura_pos/components/cached_image_widget.dart';
import 'package:aura_pos/locale/base_language.dart';
import 'package:aura_pos/screens/auth/controller/auth_controller.dart';
import 'package:aura_pos/screens/auth/screen/otp_verification_screen.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              
              // Top Bar: Logo
              Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.restaurant, color: Colors.white, size: 24),
                  ),
              
              const SizedBox(height: 32),
              
              // Header
              Text(
                BaseLanguage.of(context).lblAccessYourAccount,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                BaseLanguage.of(context).lblWelcomeBack,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Login/SignUp Toggle
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5F9), // Light grey/blue background
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Obx(() => Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => controller.isLogin.value = true,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: controller.isLogin.value ? primaryColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              BaseLanguage.of(context).lblLogin,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: controller.isLogin.value ? Colors.white : Colors.grey[600],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => controller.isLogin.value = false,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !controller.isLogin.value ? primaryColor : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              BaseLanguage.of(context).lblSignUp,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: !controller.isLogin.value ? Colors.white : Colors.grey[600],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                )),
              ),
              
              const SizedBox(height: 32),
              
              // Form Fields
              Obx(() => Column(
                children: [
                  if (controller.isLogin.value) ...[
                    _buildLabel(BaseLanguage.of(context).lblEmailOrPhone),
                    const SizedBox(height: 8),
                    _buildTextField(
                      controller: controller.emailController,
                      hintText: BaseLanguage.of(context).lblEnterCredentials,
                    ),
                  ] else ...[
                    _buildLabel(BaseLanguage.of(context).lblEmail),
                    const SizedBox(height: 8),
                    _buildTextField(
                      controller: controller.emailController,
                      hintText: "example@mail.com",
                    ),
                    const SizedBox(height: 24),
                    _buildLabel(BaseLanguage.of(context).lblMobileNumber),
                    const SizedBox(height: 8),
                    _buildTextField(
                      controller: controller.mobileController,
                      hintText: "+1 234 567 890",
                    ),
                  ],
                ],
              )),
              
              const SizedBox(height: 24),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildLabel(BaseLanguage.of(context).lblPassword),
                  GestureDetector(
                    onTap: () {
                      // Forgot Password logic
                    },
                    child: Text(
                      BaseLanguage.of(context).lblForgotPassword,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Obx(() => _buildTextField(
                controller: controller.passwordController,
                hintText: "••••••••",
                isPassword: true,
                hideText: controller.hidePassword.value,
                onToggleVisibility: () => controller.togglePasswordVisibility(),
              )),
              
              const SizedBox(height: 32),
              
              // Continue Button
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                  Get.to(() => const OtpVerificationScreen());
                },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    BaseLanguage.of(context).lblContinue,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Divider
              Row(
                children: [
                  const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      BaseLanguage.of(context).lblOrContinueWith,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[400],
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const Expanded(child: Divider(color: Color(0xFFE2E8F0))),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Social Login Buttons
              _buildSocialButton(
                imagePath: "assets/images/svg/google_logo.svg", // Placeholder, usually would use an image asset
                label: "Google",
                onPressed: () {},
              ),
              const SizedBox(height: 16),
              _buildSocialButton(
                imagePath: "assets/images/svg/apple_logo.svg",
                label: "Apple",
                onPressed: () {},
              ),
              
              const SizedBox(height: 48),
              
              // Footer Disclaimer
              Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  text: BaseLanguage.of(context).lblByContinuing,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey[400],
                    letterSpacing: 0.5,
                  ),
                  children: [
                    TextSpan(
                      text: BaseLanguage.of(context).lblTerms,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        color: Colors.black54,
                      ),
                    ),
                    const TextSpan(text: " AND "),
                    TextSpan(
                      text: BaseLanguage.of(context).lblPrivacy,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    bool isPassword = false,
    bool hideText = false,
    VoidCallback? onToggleVisibility,
  }) {
    return TextField(
      controller: controller,
      obscureText: isPassword && hideText,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.all(16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  hideText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: Colors.grey[400],
                  size: 20,
                ),
                onPressed: onToggleVisibility,
              )
            : null,
      ),
    );
  }

  Widget _buildSocialButton({
    required String imagePath,
    required String label,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFFF1F5F9)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustImageWidget(url:imagePath, height: 24, width: 24),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
