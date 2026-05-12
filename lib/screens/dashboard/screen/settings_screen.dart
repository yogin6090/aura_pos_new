import 'package:aura_pos/components/aura_app_bar.dart';
import 'package:aura_pos/locale/base_language.dart';
import 'package:aura_pos/locale/language_controller.dart';
import 'package:aura_pos/utils/colors.dart';
import 'package:aura_pos/utils/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final languageController = Get.find<LanguageController>();

    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      appBar: AuraAppBar(title: BaseLanguage.of(context).lblAppSettings),
      body: Column(
        children: [
          const SizedBox(height: 16),
          _buildSettingsTile(
            context,
            Icons.language,
            BaseLanguage.of(context).lblLanguage,
            trailing: Obx(() => Text(
              _getLanguageName(languageController.locale.languageCode),
              style: const TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
            )),
            onTap: () => _showLanguageDialog(context, languageController),
          ),
          _buildSettingsTile(
            context,
            Icons.dark_mode_outlined,
            BaseLanguage.of(context).lblTheme,
            trailing: Obx(() => Switch(
              value: themeController.isDarkMode,
              onChanged: (v) => themeController.toggleTheme(),
              activeColor: primaryColor,
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, IconData icon, String title, {Widget? trailing, VoidCallback? onTap}) {
    return ListTile(
      leading: Icon(icon, color: primaryColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: trailing ?? const Icon(Icons.chevron_right, size: 20),
      onTap: onTap,
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'en': return 'English';
      case 'hi': return 'हिन्दी';
      default: return 'English';
    }
  }

  void _showLanguageDialog(BuildContext context, LanguageController controller) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: context.theme.cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              BaseLanguage.of(context).lblSelectLanguage,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildLanguageOption(context, controller, 'English', 'en'),
            _buildLanguageOption(context, controller, 'हिन्दी', 'hi'),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageOption(BuildContext context, LanguageController controller, String name, String code) {
    return ListTile(
      title: Text(name),
      trailing: controller.locale.languageCode == code ? const Icon(Icons.check, color: primaryColor) : null,
      onTap: () {
        controller.changeLanguage(code);
        Get.back();
      },
    );
  }
}
