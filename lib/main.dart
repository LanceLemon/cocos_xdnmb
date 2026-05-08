import 'package:flutter/material.dart';
import 'package:untitled1/MaintenInfo/MaintenInfoModle.dart';
import 'package:untitled1/MaintenInfo/MaintenInfoView.dart';
import 'package:untitled1/MaintenInfo/MaintenInfoViewModle.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final viewModel = MaintenInfoViewModle(MaintenInfoModle());

    return MaterialApp(
      home: MaintenInfoView(),
    );
  }
}





