import 'package:get/get.dart';
import '../../auth/screen/login_screen.dart';

class ProfileController extends GetxController {
  var userName = "Jonathan Doe".obs;
  var userType = "AURA POS ELITE".obs;
  var points = "2,450".obs;
  var vouchers = "12".obs;
  var walletBalanceValue = 125.50.obs;
  String get walletBalance => "£${walletBalanceValue.value.toStringAsFixed(2)}";
  var profilePic = "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=1974&auto=format&fit=crop".obs;

  void addMoney(double amount) {
    walletBalanceValue.value += amount;
  }

  void withdrawMoney(double amount) {
    if (walletBalanceValue.value >= amount) {
      walletBalanceValue.value -= amount;
    }
  }

  void logout() {
    // In a real app, clear tokens/sessions here
    Get.offAll(() => const LoginScreen());
  }
}
