import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class CustomHeaderSmartRefresher extends StatelessWidget {
  const CustomHeaderSmartRefresher({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomHeader(
      builder: (BuildContext c, RefreshStatus? m) => const CupertinoActivityIndicator(radius: 14.0).paddingVertical(16),
    );
  }
}
