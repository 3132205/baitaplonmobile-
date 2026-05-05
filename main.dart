import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart'; // Bắt buộc có cái này
import 'providers/beauty_provider.dart';
import 'package:provider/provider.dart';
import 'main_navigation.dart';

void main() async {
  // Đảm bảo Flutter framework đã sẵn sàng
  WidgetsFlutterBinding.ensureInitialized();
  
  // Khởi tạo dữ liệu ngôn ngữ tiếng Việt trước khi chạy app
  await initializeDateFormatting('vi_VN', null);
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BeautyProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF2426E)),
        ),
        home: const MainNavigation(),
      ),
    );
  }
}