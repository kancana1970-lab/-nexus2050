import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/widgets/loan_calculator.dart';
import 'package:nexus2050/widgets/currency_converter.dart';
import 'package:nexus2050/theme/app_colors.dart';

/// Calculator screen with Loan and Currency tabs.
class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: AppColors.darkBackground,
        appBar: AppBar(
          title: const Text('Calculator'),
          centerTitle: true,
          backgroundColor: AppColors.darkSurface,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          bottom: TabBar(
            tabs: const [
              Tab(text: '\u1000\u100a\u101c\u100d\u102f\u1002'),
              Tab(text: '\u1014\u1030\u101c\u102d\u1019'),
            ],
            indicatorColor: AppColors.neonCyan,
            labelColor: AppColors.neonCyan,
            unselectedLabelColor: AppColors.textSecondary,
            indicatorSize: TabBarIndicatorSize.tab,
          ),
        ),
        body: const TabBarView(
          children: [
            LoanCalculator(),
            CurrencyConverter(),
          ],
        ),
      ),
    );
  }
}
