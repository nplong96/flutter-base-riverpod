import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class CustomFooterSmartRefresher extends StatelessWidget {
  const CustomFooterSmartRefresher({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFooter(
      builder: (context, mode) {
        Widget children;
        if (mode == LoadStatus.idle) {
          children = const SizedBox.shrink();
        } else if (mode == LoadStatus.loading) {
          children = const CupertinoActivityIndicator(radius: 14.0).paddingVertical(16);
        } else if (mode == LoadStatus.failed) {
          children = const SizedBox.shrink();
        } else if (mode == LoadStatus.canLoading) {
          children = const SizedBox.shrink();
        } else {
          children = const SizedBox.shrink();
        }
        return Center(
          child: children,
        );
      },
    );
  }
}
