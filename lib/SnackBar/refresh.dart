import 'package:flutter/material.dart';

class RefreshSnackBar {
  static getRefreshSnackBar(){
    return  SnackBar(content: Text('刷新成功',style: TextStyle(
                  color: Colors.cyanAccent,
                ),),duration: Duration(milliseconds: 500), 
                  backgroundColor: Colors.blueAccent,
                );
  }
}