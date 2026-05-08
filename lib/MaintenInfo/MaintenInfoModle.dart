import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart';
import 'package:untitled1/MaintenanceInfo.dart';

class MaintenInfoModle {
  Future<MaintenanceInfo> getRadomArticleSummary() async{
    final uri = Uri.https('nmb.ovear.info', '/nmb-notice.json');
    final response = await get(uri);
    
    if(response.statusCode != 200){
      throw HttpException('fail to update resource');
    }

    return MaintenanceInfo.fromJson(jsonDecode(response.body));
  }
}

