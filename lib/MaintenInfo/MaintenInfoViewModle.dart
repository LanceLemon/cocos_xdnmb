import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' hide Summary;
import 'package:untitled1/MaintenInfo/MaintenInfoModle.dart';
import 'package:untitled1/MaintenanceInfo.dart';


class MaintenInfoViewModle extends ChangeNotifier{
  MaintenInfoModle? model;
  MaintenanceInfo? info;
  String? errorMessage;
  bool loading = false;

  MaintenInfoViewModle(this.model){
    getRandomArticleSummary();
  }

  Future<void> getRandomArticleSummary() async{
    loading = true;
    notifyListeners();//通知UI更新

    try{
      info = await model?.getRadomArticleSummary();
      print('Article loaded: ${info!.date}'); // Temporary
      errorMessage = null;
    }on HttpException catch(error){
      print('Error loading article: ${error.message}'); // Temporary
      errorMessage = error.message;
      info = null;
    }

    loading = false;
    notifyListeners();
  }
}