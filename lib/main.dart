import 'package:codetechno_task/features/home_page/controller/product_controller.dart';
import 'package:codetechno_task/features/home_page/view/home_page.dart';
import 'package:codetechno_task/features/login/controller/login_controller.dart';
import 'package:codetechno_task/features/login/service/login_service.dart';
import 'package:codetechno_task/features/login/view/login_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  
  final bool isLoggedin = await LocalStorage.isLoggedIn();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Authcontroller()),
        ChangeNotifierProvider(create: (_) => ProductProvider())
        
  ], child:  MyApp(isLoggedin: isLoggedin,)));
}

class MyApp extends StatelessWidget {
  final bool isLoggedin;

  const MyApp({super.key,required this.isLoggedin});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLoggedin ? const HomePage() : const LoginPage(),
    );
  }
}
