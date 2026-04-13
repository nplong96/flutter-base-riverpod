import 'package:awesome_extensions/awesome_extensions_flutter.dart';
import 'package:flutter/material.dart';
import 'package:myapp/features/widgets/app_bar_custom_widget.dart';

class PrimaryContainerWidget extends StatelessWidget {
  const PrimaryContainerWidget({
    super.key,
    required this.title,
    required this.child,
    this.actions,
  });

  final String title;
  final Widget child;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Stack(
            children: [
              /// HEADER
              AppBarCustomWidget(title: title, actionsWidget: actions),

              /// CONTENT FULL SCREEN
              Positioned.fill(
                child: Column(
                  children: [
                    const SizedBox(height: 120),

                    /// BODY EXPANDED
                    Expanded(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                        ),
                        child: Container(color: Colors.white, child: child),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ).expanded(),
        ],
      ),
    );
  }
}
