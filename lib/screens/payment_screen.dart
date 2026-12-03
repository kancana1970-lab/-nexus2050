import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/theme/app_colors.dart';

/// Payment screen with mock payment methods and send money form.
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _recipientController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  static const List<Map<String, dynamic>> _paymentMethods = [
    {'name': 'KBZPay', 'icon': Icons.mobile_friendly, 'status': 'Connected'},
    {'name': 'WaveMoney', 'icon': Icons.mobile_friendly, 'status': 'Connected'},
    {'name': 'AYA Pay', 'icon': Icons.mobile_friendly, 'status': 'Setup'},
    {'name': 'CB Pay', 'icon': Icons.mobile_friendly, 'status': 'Setup'},
    {'name': 'Visa/Master', 'icon': Icons.credit_card, 'status': 'Setup'},
    {'name': 'USDT', 'icon': Icons.account_balance_wallet, 'status': 'Connected'},
  ];

  @override
  void dispose() {
    _recipientController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _showMethodBottomSheet(BuildContext context, String methodName) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                methodName,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.neonCyan,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              const Text(
                '\u1014\u103a\u1014\u103a payment method \u1014\u103a MVP \u1014\u103a mock \u1014\u103a \u1014\u103a\u1014\u103a.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 24),
              Center(
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.neonCyan,
                  ),
                  child: const Text(
                    'OK',
                    style: TextStyle(color: AppColors.darkBackground),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showConfirmDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.darkSurface,
          title: const Text(
            'Confirm Send',
            style: TextStyle(color: AppColors.textPrimary),
          ),
          content: const Text(
            'Send money to this recipient?',
            style: TextStyle(color: AppColors.textSecondary),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text(
                'Cancel',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.neonCyan,
              ),
              child: const Text(
                'Confirm',
                style: TextStyle(color: AppColors.darkBackground),
              ),
            ),
          ],
        );
      },
    ).then((confirmed) {
      if (confirmed == true && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('\u101a\u1014\u103a\u1014\u102d\u102f\u1014\u103a success!'),
            backgroundColor: AppColors.neonCyan,
          ),
        );
        _recipientController.clear();
        _amountController.clear();
        _noteController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('Payment'),
        centerTitle: true,
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildPaymentMethodsSection(),
          const SizedBox(height: 24),
          _buildSendMoneyForm(),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Methods',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        ..._paymentMethods.map((method) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _buildMethodCard(method),
          );
        }),
      ],
    );
  }

  Widget _buildMethodCard(Map<String, dynamic> method) {
    final isConnected = method['status'] == 'Connected';

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.darkSurface.withValues(alpha: 0.6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.neonCyan.withValues(alpha: 0.3),
                width: 1,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.neonCyan.withValues(alpha: 0.05),
                  AppColors.neonMagenta.withValues(alpha: 0.03),
                ],
              ),
            ),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isConnected
                      ? AppColors.neonCyan.withValues(alpha: 0.2)
                      : AppColors.textDisabled.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  method['icon'],
                  color: isConnected ? AppColors.neonCyan : AppColors.textDisabled,
                  size: 24,
                ),
              ),
              title: Text(
                method['name'],
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textPrimary,
                    ),
              ),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: isConnected
                      ? AppColors.neonCyan.withValues(alpha: 0.2)
                      : AppColors.neonMagenta.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: isConnected
                        ? AppColors.neonCyan.withValues(alpha: 0.5)
                        : AppColors.neonMagenta.withValues(alpha: 0.5),
                    width: 1,
                  ),
                ),
                child: Text(
                  method['status'],
                  style: TextStyle(
                    color: isConnected ? AppColors.neonCyan : AppColors.neonMagenta,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              onTap: () => _showMethodBottomSheet(context, method['name']),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSendMoneyForm() {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.darkSurface.withValues(alpha: 0.6),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.neonMagenta.withValues(alpha: 0.3),
                width: 1,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.neonMagenta.withValues(alpha: 0.05),
                  AppColors.neonCyan.withValues(alpha: 0.03),
                ],
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Send Money',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 20),
                _buildTextField(
                  controller: _recipientController,
                  label: 'Recipient',
                  hint: 'Enter phone or username',
                  icon: Icons.person,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _amountController,
                  label: 'Amount (MMK)',
                  hint: '0',
                  icon: Icons.attach_money,
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _noteController,
                  label: 'Note',
                  hint: 'Optional note',
                  icon: Icons.note,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _showConfirmDialog,
                    icon: const Icon(
                      Icons.send,
                      color: AppColors.darkBackground,
                    ),
                    label: const Text(
                      'Send Money',
                      style: TextStyle(
                        color: AppColors.darkBackground,
                        fontSize: 16,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.neonMagenta,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppColors.neonMagenta),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          style: const TextStyle(color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: AppColors.textDisabled.withValues(alpha: 0.6)),
            filled: true,
            fillColor: AppColors.darkSurfaceVariant,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.neonMagenta.withValues(alpha: 0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.neonMagenta, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.textDisabled.withValues(alpha: 0.3)),
            ),
          ),
        ),
      ],
    );
  }
}
