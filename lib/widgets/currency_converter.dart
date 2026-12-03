import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/theme/app_colors.dart';

/// Currency converter widget with auto-conversion and swap.
class CurrencyConverter extends StatefulWidget {
  const CurrencyConverter({super.key});

  @override
  State<CurrencyConverter> createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverter> {
  final _amountController = TextEditingController();
  final _resultController = TextEditingController();

  String _fromCurrency = 'MMK';
  String _toCurrency = 'USD';

  static const Map<String, double> _rates = {
    'MMK': 1.0,
    'USD': 4500.0,
    'THB': 130.0,
    'USDT': 4500.0,
  };

  final NumberFormat _formatter = NumberFormat('#,##0.00', 'en_US');

  @override
  void dispose() {
    _amountController.dispose();
    _resultController.dispose();
    super.dispose();
  }

  void _onAmountChanged(String value) {
    if (value.isEmpty) {
      _resultController.clear();
      return;
    }

    final amount = double.tryParse(value) ?? 0;
    final fromRate = _rates[_fromCurrency] ?? 1.0;
    final toRate = _rates[_toCurrency] ?? 1.0;

    // Convert: amount * fromRate / toRate
    final result = amount * fromRate / toRate;

    _resultController.value = _resultController.value.copyWith(
      text: _formatter.format(result),
      selection: TextSelection.collapsed(offset: _formatter.format(result).length),
    );
  }

  void _swapCurrencies() {
    setState(() {
      final temp = _fromCurrency;
      _fromCurrency = _toCurrency;
      _toCurrency = temp;
    });
    _onAmountChanged(_amountController.text);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildCurrencyField(
            controller: _amountController,
            label: 'Amount',
            currency: _fromCurrency,
            onChanged: _onAmountChanged,
          ),
          const SizedBox(height: 16),
          _buildSwapButton(),
          const SizedBox(height: 16),
          _buildCurrencyField(
            controller: _resultController,
            label: 'Result',
            currency: _toCurrency,
            onChanged: (_) {},
            readOnly: true,
          ),
          const SizedBox(height: 24),
          _buildRateInfo(),
        ],
      ),
    );
  }

  Widget _buildCurrencyField({
    required TextEditingController controller,
    required String label,
    required String currency,
    required ValueChanged<String> onChanged,
    bool readOnly = false,
  }) {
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
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: controller,
                        readOnly: readOnly,
                        onChanged: readOnly ? null : onChanged,
                        style: const TextStyle(color: AppColors.textPrimary),
                        decoration: InputDecoration(
                          hintText: 'Enter amount',
                          hintStyle: TextStyle(
                            color: AppColors.textDisabled.withValues(alpha: 0.6),
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.neonCyan.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: AppColors.neonCyan.withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: DropdownButton<String>(
                        value: currency,
                        items: _rates.keys.map((String code) {
                          return DropdownMenuItem<String>(
                            value: code,
                            child: Text(
                              code,
                              style: const TextStyle(
                                color: AppColors.neonCyan,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: readOnly
                            ? null
                            : (String? newValue) {
                              if (newValue != null) {
                                setState(() {
                                  if (controller == _amountController) {
                                    _fromCurrency = newValue;
                                  } else {
                                    _toCurrency = newValue;
                                  }
                                });
                                if (controller == _amountController) {
                                  _onAmountChanged(controller.text);
                                } else {
                                  _onAmountChanged(_amountController.text);
                                }
                              }
                            },
                        underline: const SizedBox(),
                        icon: const Icon(
                          Icons.arrow_drop_down,
                          color: AppColors.neonCyan,
                        ),
                        dropdownColor: AppColors.darkSurface,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSwapButton() {
    return Center(
      child: FilledButton.icon(
        onPressed: _swapCurrencies,
        icon: const Icon(Icons.swap_vert, color: AppColors.darkBackground),
        label: const Text(
          'Swap',
          style: TextStyle(color: AppColors.darkBackground, fontSize: 16),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.neonMagenta,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        ),
      ),
    );
  }

  Widget _buildRateInfo() {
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
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.swap_horiz,
                      size: 20,
                      color: AppColors.neonMagenta,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Exchange Rates',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.neonMagenta,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ..._rates.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          entry.key,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                        ),
                        Text(
                          '1 ${entry.key} = ${entry.value.toStringAsFixed(0)} MMK',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
      ),
    ));
  }
}
