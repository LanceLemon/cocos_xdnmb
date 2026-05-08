import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled1/MaintenInfo/MaintenInfoModle.dart';
import 'package:untitled1/MaintenInfo/MaintenInfoViewModle.dart';
import 'package:untitled1/MaintenanceInfo.dart';
import 'package:untitled1/SnackBar/refresh.dart';

class MaintenInfoView extends StatelessWidget {
  MaintenInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = MaintenInfoViewModle(MaintenInfoModle());
    return Scaffold(
      appBar: AppBar(
        title: const Text('X岛揭示板公告'),
      ),
      body: ListenableBuilder(listenable: viewModel, builder: (context, child){
        return switch((viewModel.loading,viewModel.info,viewModel.errorMessage)){
          (true, _, _)=>CircularProgressIndicator(),
          (false, _, String message)=>Center(child: Text(message),),
          (false,null,null)=>Center(child: Text('unkown error'),),
          (false, MaintenanceInfo info, null)=> MaintenInfoPage(
            info:info,
            nextArticleCallback:()=>{viewModel.getRandomArticleSummary(),
              ScaffoldMessenger.of(context).showSnackBar(
                RefreshSnackBar.getRefreshSnackBar(),
              ),
            },
          ),
        };
      }),
    );
  }
}


class MaintenInfoPage extends StatelessWidget {
  const MaintenInfoPage({
    super.key,
    required this.info,
    required this.nextArticleCallback,
  });

  final MaintenanceInfo info;
  final VoidCallback nextArticleCallback;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
           MaintenInfoWidget(info:info),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: nextArticleCallback, child: Text('刷新'))
        ],
      ),
    );
  }
}

class MaintenInfoWidget extends StatelessWidget {
  const MaintenInfoWidget({super.key, required this.info});

  final MaintenanceInfo info;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 10.0,
        children: [
          Text(info.content,style: TextStyle(
            fontSize: 16,
            height: 1.6,
          ),softWrap: true,),
          if(info.enable != false) Text('enable 为 真',overflow: TextOverflow.ellipsis,style: TextTheme.of(context).bodySmall,)
        ],
      ),
    );
  }
}


