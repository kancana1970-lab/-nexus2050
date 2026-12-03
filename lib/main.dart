import 'package:material_ui/material_ui.dart';
import 'package:nexus2050/screens/notice_board_screen.dart';
import 'package:nexus2050/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NEXUS 2050',
      theme: appTheme,
      home: const NoticeBoardScreen(),
    );
  }
}
