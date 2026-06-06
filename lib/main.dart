import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'controllers/income_controller.dart';
import 'theme/app_theme.dart';
import 'views/main_layout.dart';

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize local storage database
  await GetStorage.init();

  // Inject the global IncomeController
  Get.put(IncomeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Wealth Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: MainLayout(),
    );
  }
}
