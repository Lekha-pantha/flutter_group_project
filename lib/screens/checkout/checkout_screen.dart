import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../core/app_colors.dart';
import '../../core/money.dart';
import '../../core/validators.dart';
import '../../models/order_model.dart';
import '../../widgets/custom_text_field.dart';
import '../cart/controllers/cart_controller.dart';
import 'controllers/order_controller.dart';
import 'order_success_screen.dart';
import 'widgets/order_summary_card.dart';
import 'widgets/payment_option_card.dart';

const _esewaGreen = Color(0xFF60BB46);

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _email = TextEditingController();
  final _district = TextEditingController();
  final _address = TextEditingController();
  final _notes = TextEditingController();

  final _nameKey = GlobalKey();
  final _phoneKey = GlobalKey();
  final _emailKey = GlobalKey();
  final _districtKey = GlobalKey();
  final _addressKey = GlobalKey();

  late final CartController _cart;
  late final OrderController _orders;

  PaymentMethod? _method;
  bool _orderPlaced = false;

  @override
  void initState() {
    super.initState();
    _cart = Get.isRegistered<CartController>()
        ? Get.find<CartController>()
        : Get.put(CartController(), permanent: true);
    _orders = OrderController.ensure();
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _district.dispose();
    _address.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _onEsewaPressed() =>
      _showMessage('eSewa payment integration is coming soon.');

  GlobalKey? _firstInvalidKey() {
    final checks = <MapEntry<GlobalKey, String?>>[
      MapEntry(_nameKey, Validators.fullName(_name.text)),
      MapEntry(_phoneKey, Validators.phone(_phone.text)),
      MapEntry(_emailKey, Validators.optionalEmail(_email.text)),
      MapEntry(_districtKey,
          Validators.required(_district.text, 'District / City')),
      MapEntry(_addressKey, Validators.address(_address.text)),
    ];
    for (final c in checks) {
      if (c.value != null) return c.key;
    }
    return null;
  }

  void _placeCodOrder() {
    if (_orderPlaced) return;
    if (_method != PaymentMethod.cashOnDelivery) return;

    FocusScope.of(context).unfocus();

    final valid = _formKey.currentState?.validate() ?? false;
    if (!valid) {
      _showMessage('Please fix the highlighted fields.');
      final key = _firstInvalidKey();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = key?.currentContext;
        if (ctx != null && ctx.mounted) {
          Scrollable.ensureVisible(
            ctx,
            duration: const Duration(milliseconds: 300),
            alignment: 0.15,
          );
        }
      });
      return;
    }

    final email = _email.text.trim();
    final notes = _notes.text.trim();

    final order = _orders.placeCodOrder(
      customer: CustomerDetails(
        fullName: _name.text.trim(),
        phone: _phone.text.trim(),
        email: email.isEmpty ? null : email,
        districtCity: _district.text.trim(),
        fullAddress: _address.text.trim(),
        notes: notes.isEmpty ? null : notes,
      ),
      cart: List<CartItem>.of(_cart.cartItems),
    );

    if (order == null) {
      _showMessage('Your cart is empty.');
      return;
    }

    _orderPlaced = true;
    _cart.clearCart();
    Get.off(() => OrderSuccessScreen(order: order));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 900;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        title: const Text(
          'Checkout',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      body: Obx(() {
        if (_cart.cartItems.isEmpty && !_orderPlaced) return _emptyState();

        final items = _orders.snapshotCart(_cart.cartItems);
        final total = _cart.totalPrice;

        return SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: wide ? 1000 : 640),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: wide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _detailsSection(twoColumns: true),
                                const SizedBox(height: 20),
                                _paymentSection(),
                              ],
                            ),
                          ),
                          const SizedBox(width: 24),
                          SizedBox(
                            width: 380,
                            child: OrderSummaryCard(
                              title: 'Order summary',
                              items: items,
                              total: total,
                              footer: _actionArea(),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          _detailsSection(twoColumns: false),
                          const SizedBox(height: 20),
                          _paymentSection(),
                          const SizedBox(height: 20),
                          OrderSummaryCard(
                            title: 'Order summary',
                            items: items,
                            total: total,
                          ),
                        ],
                      ),
              ),
            ),
          ),
        );
      }),
      bottomNavigationBar: (wide || keyboardOpen) ? null : _bottomBar(),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.shopping_bag_outlined,
                size: 70, color: AppColors.textMuted),
            const SizedBox(height: 14),
            const Text(
              'Your cart is empty',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add products before you check out.',
              style: TextStyle(color: AppColors.textMuted),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.back(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.ink,
                foregroundColor: Colors.white,
              ),
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _card({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _pair(Widget a, Widget b, {required bool twoColumns}) {
    if (!twoColumns) {
      return Column(children: [a, const SizedBox(height: 16), b]);
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: a),
        const SizedBox(width: 14),
        Expanded(child: b),
      ],
    );
  }

  Widget _detailsSection({required bool twoColumns}) {
    final nameField = KeyedSubtree(
      key: _nameKey,
      child: CustomTextField(
        label: 'Full Name',
        hint: 'e.g. Sita Sharma',
        icon: Icons.person_outline,
        controller: _name,
        validator: Validators.fullName,
        keyboardType: TextInputType.name,
        textCapitalization: TextCapitalization.words,
        maxLength: 60,
      ),
    );

    final phoneField = KeyedSubtree(
      key: _phoneKey,
      child: CustomTextField(
        label: 'Phone Number',
        hint: '98XXXXXXXX',
        icon: Icons.phone_outlined,
        controller: _phone,
        validator: Validators.phone,
        keyboardType: TextInputType.phone,
        maxLength: 10,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      ),
    );

    final emailField = KeyedSubtree(
      key: _emailKey,
      child: CustomTextField(
        label: 'Email (optional)',
        hint: 'you@example.com',
        icon: Icons.mail_outline,
        controller: _email,
        validator: Validators.optionalEmail,
        keyboardType: TextInputType.emailAddress,
      ),
    );

    final districtField = KeyedSubtree(
      key: _districtKey,
      child: CustomTextField(
        label: 'District / City',
        hint: 'e.g. Dharan',
        icon: Icons.location_city_outlined,
        controller: _district,
        validator: (v) => Validators.required(v, 'District / City'),
        textCapitalization: TextCapitalization.words,
        maxLength: 60,
      ),
    );

    return _card(
      title: 'Delivery details',
      child: Column(
        children: [
          _pair(nameField, phoneField, twoColumns: twoColumns),
          const SizedBox(height: 16),
          _pair(emailField, districtField, twoColumns: twoColumns),
          const SizedBox(height: 16),
          KeyedSubtree(
            key: _addressKey,
            child: CustomTextField(
              label: 'Full Address',
              hint: 'Tole, ward no., street, nearest landmark',
              icon: Icons.home_outlined,
              controller: _address,
              validator: Validators.address,
              keyboardType: TextInputType.streetAddress,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 2,
              maxLength: 200,
            ),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            label: 'Order Notes / Special Requirements (optional)',
            hint: 'e.g. Call before delivery',
            icon: Icons.edit_note_outlined,
            controller: _notes,
            keyboardType: TextInputType.multiline,
            textInputAction: TextInputAction.newline,
            textCapitalization: TextCapitalization.sentences,
            maxLines: 3,
            maxLength: 300,
          ),
        ],
      ),
    );
  }

  Widget _paymentSection() {
    return _card(
      title: 'Payment method',
      child: Column(
        children: [
          PaymentOptionCard(
            title: 'eSewa',
            subtitle: 'Pay online with your eSewa wallet',
            icon: Icons.mobile_friendly_sharp,
            iconColor: _esewaGreen,
            badge: 'Coming soon',
            selected: _method == PaymentMethod.esewa,
            onTap: () => setState(() => _method = PaymentMethod.esewa),
          ),
          const SizedBox(height: 12),
          PaymentOptionCard(
            title: 'Cash on Delivery',
            subtitle: 'Pay in cash when your order arrives',
            icon: Icons.payments_outlined,
            iconColor: AppColors.ink,
            selected: _method == PaymentMethod.cashOnDelivery,
            onTap: () =>
                setState(() => _method = PaymentMethod.cashOnDelivery),
          ),
        ],
      ),
    );
  }

  Widget _actionButton() {
    final String text;
    final VoidCallback? onPressed;
    final Color background;

    switch (_method) {
      case null:
        text = 'PLACE ORDER';
        onPressed = null;
        background = AppColors.ink;
      case PaymentMethod.cashOnDelivery:
        text = 'PLACE ORDER';
        onPressed = _placeCodOrder;
        background = AppColors.ink;
      case PaymentMethod.esewa:
        text = 'PAY WITH ESEWA';
        onPressed = _onEsewaPressed;
        background = _esewaGreen;
    }

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: background,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.border,
          disabledForegroundColor: AppColors.textMuted,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
          ),
        ),
      ),
    );
  }

  Widget _actionArea() {
    return Column(
      children: [
        if (_method == null)
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: Text(
              'Select a payment method to continue',
              style: TextStyle(fontSize: 12.5, color: AppColors.textMuted),
            ),
          ),
        _actionButton(),
      ],
    );
  }

  Widget _bottomBar() {
    return Obx(() {
      if (_cart.cartItems.isEmpty) return const SizedBox.shrink();
      return Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Text(
                    rs(_cart.totalPrice),
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              _actionArea(),
            ],
          ),
        ),
      );
    });
  }
}
