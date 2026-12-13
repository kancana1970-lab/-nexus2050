import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/screens/calculator_screen.dart';
import 'package:nexus2050/screens/notice_board_screen.dart';
import 'package:nexus2050/screens/profile_screen.dart';
import 'package:nexus2050/screens/scanner_screen.dart';
import 'package:nexus2050/screens/showroom_screen.dart';
import 'package:nexus2050/theme/app_colors.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  Widget bodyForIndex(int index) {
    switch (_selectedIndex) {
      case 0:
        return NoticeBoardScreen();
      case 1:
        return ScannerScreen();
      case 2:
        return CalculatorScreen();
      case 3:
        return ShowroomScreen();
      case 4:
        return ProfileScreen();
      default:
        return NoticeBoardScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bodyForIndex(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Notice Board',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Scanner',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Calculator',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront),
            label: 'Showroom',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: AppColors.darkSurface,
        selectedItemColor: AppColors.neonCyan,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
