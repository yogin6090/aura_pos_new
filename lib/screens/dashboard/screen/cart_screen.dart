import 'package:flutter_svg/flutter_svg.dart';
import 'package:aura_pos/screens/dashboard/controller/profile_controller.dart';
import 'package:aura_pos/screens/dashboard/controller/address_controller.dart';
import 'package:aura_pos/screens/dashboard/screen/address_list_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/menu_controller.dart';
import '../model/menu_item_model.dart';
import '../../../utils/colors.dart';
import '../model/address_model.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FoodMenuController>();
    final addressController = Get.put(AddressController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF1E293B)),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "My Basket",
          style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return const Center(child: Text("Your basket is empty"));
        }

        return Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  _buildAddressSection(context, addressController),
                  const SizedBox(height: 16),
                  _buildPointsSection(context, controller, Get.find<ProfileController>()),
                  const SizedBox(height: 16),
                  _buildVoucherSection(context, controller),
                  const SizedBox(height: 24),
                  const Text(
                    "Review Items",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ...controller.cartItems.entries.map((entry) => _buildCartItem(entry.key, entry.value, controller)),
                  const SizedBox(height: 20),
                  _buildSummary(controller),
                  const SizedBox(height: 24),
                  _buildPaymentSection(context, controller),
                ],
              ),
            ),
            _buildCheckoutButton(controller),
          ],
        );
      }),
    );
  }

  Widget _buildPaymentSection(BuildContext context, FoodMenuController controller) {
    final profileController = Get.find<ProfileController>();
    final List<Map<String, dynamic>> methods = [
      {'id': 'WALLET', 'name': 'Aura Wallet', 'icon': Icons.account_balance_wallet, 'isSvg': false},
      {'id': 'RAZORPAY', 'name': 'Razorpay', 'image': 'assets/images/svg/razorpay.svg', 'isSvg': true},
      {'id': 'STRIPE', 'name': 'Stripe', 'image': 'assets/images/png/stripe.png', 'isSvg': false},
      {'id': 'PAYPAL', 'name': 'PayPal', 'image': 'assets/images/png/paypal.png', 'isSvg': false},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Payment Method",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...methods.map((method) => Obx(() {
          bool isSelected = controller.selectedPaymentMethod.value == method['id'];
          return GestureDetector(
            onTap: () => controller.selectedPaymentMethod.value = method['id'],
            child: Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor.withOpacity(0.05) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? primaryColor : const Color(0xFFF1F5F9),
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32,
                    height: 32,
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFF1F5F9)),
                    ),
                    child: method['id'] == 'WALLET'
                        ? Icon(method['icon'] as IconData, color: primaryColor, size: 16)
                        : (method['isSvg']
                            ? SvgPicture.asset(method['image'], fit: BoxFit.contain)
                            : Image.asset(method['image'], fit: BoxFit.contain)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        method['name'],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected ? primaryColor : const Color(0xFF1E293B),
                        ),
                      ),
                      if (method['id'] == 'WALLET')
                        Obx(() => Text(
                          "Balance: ${profileController.walletBalance}",
                          style: TextStyle(fontSize: 10, color: Colors.grey[500], fontWeight: FontWeight.bold),
                        )),
                    ],
                  ),
                  const Spacer(),
                  if (isSelected)
                    const Icon(Icons.check_circle, color: primaryColor, size: 18)
                  else
                    Container(
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFCBD5E1), width: 1.5),
                      ),
                    ),
                ],
              ),
            ),
          );
        })).toList(),
      ],
    );
  }

  Widget _buildAddressSection(BuildContext context, AddressController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Delivery Address",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            TextButton(
              onPressed: () => Get.to(() => const AddressListScreen()),
              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: const Size(50, 30)),
              child: const Text("Change", style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Obx(() {
          final address = controller.addresses.firstWhereOrNull((a) => a.isDefault) ?? 
                          (controller.addresses.isNotEmpty ? controller.addresses.first : null);
          
          if (address == null) {
            return Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text("No address added yet"),
            );
          }

          return Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFF1F5F9)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    address.type == AddressType.home ? Icons.home : 
                    address.type == AddressType.work ? Icons.work : Icons.location_on,
                    color: primaryColor,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        address.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        "${address.houseNo}, ${address.street}",
                        style: TextStyle(color: Colors.grey[500], fontSize: 11, height: 1.2),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildPointsSection(BuildContext context, FoodMenuController menuController, ProfileController profileController) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDCFCE7)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(color: Colors.green, shape: BoxShape.circle),
                child: const Icon(Icons.stars, color: Colors.white, size: 20),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Loyalty Points", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text("Balance: ${profileController.points.value} pts", style: TextStyle(color: Colors.grey[600], fontSize: 11)),
                  ],
                ),
              ),
              Obx(() => Switch(
                    value: menuController.isUsingPoints.value,
                    onChanged: (val) => menuController.isUsingPoints.value = val,
                    activeColor: Colors.green,
                  )),
            ],
          ),
          Obx(() {
            if (menuController.isUsingPoints.value) {
              return Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: Colors.green, size: 14),
                    const SizedBox(width: 8),
                    Text(
                      "Redeeming points for £${menuController.pointsDiscount.toStringAsFixed(2)} discount",
                      style: const TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Widget _buildVoucherSection(BuildContext context, FoodMenuController controller) {
    final textController = TextEditingController();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.card_giftcard, color: primaryColor, size: 20),
              const SizedBox(width: 12),
              const Text("Gift Card & Vouchers", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const Spacer(),
              Obx(() => Text(
                "${Get.find<ProfileController>().vouchers.value} Available",
                style: const TextStyle(fontSize: 10, color: primaryColor, fontWeight: FontWeight.bold),
              )),
            ],
          ),
          const SizedBox(height: 12),
          Obx(() {
            if (controller.voucherCode.value.isNotEmpty) {
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.check_circle, color: primaryColor, size: 16),
                    const SizedBox(width: 8),
                    Text(
                      "Code: ${controller.voucherCode.value}",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: primaryColor),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => controller.removeVoucher(),
                      child: const Icon(Icons.close, color: primaryColor, size: 16),
                    ),
                  ],
                ),
              );
            }

            return Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: TextField(
                      controller: textController,
                      decoration: InputDecoration(
                        hintText: "Enter code...",
                        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 12),
                        border: InputBorder.none,
                      ),
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () => controller.applyVoucher(textController.text),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    elevation: 0,
                    minimumSize: const Size(80, 44),
                  ),
                  child: const Text("Apply", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildCartItem(MenuItem item, int quantity, FoodMenuController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(item.image, width: 60, height: 60, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text("£${item.price.toStringAsFixed(2)}", style: const TextStyle(color: primaryColor, fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.remove, size: 16, color: Color(0xFF64748B)),
                  onPressed: () => controller.removeFromCart(item),
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  padding: EdgeInsets.zero,
                ),
                Text("$quantity", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                IconButton(
                  icon: const Icon(Icons.add, size: 16, color: primaryColor),
                  onPressed: () => controller.addToCart(item),
                  constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummary(FoodMenuController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          _summaryRow("Subtotal", "£${controller.subtotal.toStringAsFixed(2)}"),
          if (controller.isUsingPoints.value) ...[
            const SizedBox(height: 8),
            _summaryRow("Points Discount", "-£${controller.pointsDiscount.toStringAsFixed(2)}", isDiscount: true),
          ],
          if (controller.voucherDiscountValue.value > 0) ...[
            const SizedBox(height: 8),
            _summaryRow("Voucher Discount", "-£${controller.voucherDiscountValue.value.toStringAsFixed(2)}", isDiscount: true),
          ],
          const SizedBox(height: 8),
          _summaryRow("Tax (5%)", "£${((controller.subtotal - controller.pointsDiscount) * 0.05).toStringAsFixed(2)}"),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(),
          ),
          _summaryRow("Total", "£${controller.total.toStringAsFixed(2)}", isTotal: true),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false, bool isDiscount = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16 : 13,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: isTotal ? const Color(0xFF1E293B) : const Color(0xFF64748B),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 16 : 13,
            fontWeight: FontWeight.bold,
            color: isTotal ? primaryColor : (isDiscount ? Colors.green : const Color(0xFF1E293B)),
          ),
        ),
      ],
    );
  }

  Widget _buildCheckoutButton(FoodMenuController controller) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5)),
        ],
      ),
      child: Obx(() {
        final profileController = Get.find<ProfileController>();
        bool isWalletSelected = controller.selectedPaymentMethod.value == 'WALLET';
        bool insufficientBalance = isWalletSelected && profileController.walletBalanceValue.value < controller.total;

        return ElevatedButton(
          onPressed: insufficientBalance ? null : () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: insufficientBalance ? Colors.grey[300] : primaryColor,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 64),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 0,
          ),
          child: Text(
            insufficientBalance ? "INSUFFICIENT BALANCE" : "PLACE ORDER",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1),
          ),
        );
      }),
    );
  }
}
