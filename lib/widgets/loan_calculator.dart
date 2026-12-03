import 'dart:ui';
import 'dart:math';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/theme/app_colors.dart';

/// Loan calculator widget with monthly payment computation.
class LoanCalculator extends StatefulWidget {
  const LoanCalculator({super.key});

  @override
  State<LoanCalculator> createState() => _LoanCalculatorState();
}

class _LoanCalculatorState extends State<LoanCalculator> {
  final _principalController = TextEditingController();
  final _interestRateController = TextEditingController();
  final _durationController = TextEditingController();

  double? _monthlyPayment;
  double? _totalInterest;
  double? _totalPayment;

  final NumberFormat _formatter = NumberFormat('#,##0.00', 'en_US');

  @override
  void dispose() {
    _principalController.dispose();
    _interestRateController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  void _calculate() {
    final principal = double.tryParse(_principalController.text.trim()) ?? 0;
    final annualRate = double.tryParse(_interestRateController.text.trim()) ?? 0;
    final durationMonths = int.tryParse(_durationController.text.trim()) ?? 0;

    if (principal <= 0 || durationMonths <= 0) {
      setState(() {
        _monthlyPayment = null;
        _totalInterest = null;
        _totalPayment = null;
      });
      return;
    }

    double monthlyPayment;
    if (annualRate == 0) {
      monthlyPayment = principal / durationMonths;
    } else {
      final monthlyRate = annualRate / 12 / 100;
      final powerValue = pow(1 + monthlyRate, durationMonths.toDouble());
      monthlyPayment = principal * monthlyRate * powerValue / (powerValue - 1);
    }

    final totalPayment = monthlyPayment * durationMonths;
    final totalInterest = totalPayment - principal;

    setState(() {
      _monthlyPayment = monthlyPayment;
      _totalInterest = totalInterest;
      _totalPayment = totalPayment;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTextField(
            controller: _principalController,
            label: 'Principal Amount',
            hint: '0',
            icon: Icons.attach_money,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _interestRateController,
            label: 'Interest Rate (% per year)',
            hint: '0',
            icon: Icons.percent,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          _buildTextField(
            controller: _durationController,
            label: 'Duration (months)',
            hint: '0',
            icon: Icons.schedule,
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _calculate,
            icon: const Icon(Icons.calculate, color: AppColors.darkBackground),
            label: const Text(
              'Calculate',
              style: TextStyle(color: AppColors.darkBackground, fontSize: 16),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.neonCyan,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
          const SizedBox(height: 24),
          if (_monthlyPayment != null) _buildResultsCard(),
        ],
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
            Icon(icon, size: 20, color: AppColors.neonCyan),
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
              borderSide: BorderSide(color: AppColors.neonCyan.withValues(alpha: 0.3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.neonCyan, width: 2),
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

  Widget _buildResultsCard() {
    return Card(
      margin: const EdgeInsets.only(top: 16),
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
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      size: 20,
                      color: AppColors.neonCyan,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Results',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.neonCyan,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildResultRow('Monthly Payment', _formatCurrency(_monthlyPayment!), AppColors.neonCyan),
                const SizedBox(height: 12),
                _buildResultRow('Total Interest', _formatCurrency(_totalInterest!), AppColors.neonMagenta),
                const SizedBox(height: 12),
                _buildResultRow('Total Payment', _formatCurrency(_totalPayment!), AppColors.textPrimary),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }

  String _formatCurrency(double value) {
    return _formatter.format(value);
  }
}
