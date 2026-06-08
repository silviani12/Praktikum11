import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatefulWidget{
  const MyApp({super.key});
  //membuat state
  @override
  State<MyApp> createState()=>_MyAppState();
}

class _MyAppState extends State<MyApp>{
  //buat 2 variable
  bool isLogin = false;
  bool isLoading = true;

  //membuat methode
  @override
  void initState() {
    super.initState();
    checkLogin();
  }

  Future<void> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();
    // CUKUP TAMBAHKAN setState di sini agar perubahan isLogin langsung memicu pembaruan halaman
    setState(() {
      isLogin = prefs.getBool('isLogin') ?? false;
      isLoading = false;
    });
  }

  @override 
  Widget build(BuildContext context) {
    //pengkodisian ketika loading aplikasi
    if(isLoading){
      return const MaterialApp(
        home: Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: 
          isLogin
          ? const HomePage()
          : const LoginPage(),
    );
  }
}