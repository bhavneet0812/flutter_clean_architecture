import 'package:flutter/material.dart';

/// Common app scaffold widget
class AppScaffold extends StatelessWidget {
  final String? title;
  final Widget body;
  final Widget? floatingActionButton;
  final bool showAppBar;
  final bool showBackButton;
  final PreferredSizeWidget? appBar;
  final Widget? drawer;
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  const AppScaffold({
    Key? key,
    this.title,
    required this.body,
    this.floatingActionButton,
    this.showAppBar = true,
    this.showBackButton = true,
    this.appBar,
    this.drawer,
    this.floatingActionButtonLocation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showAppBar
          ? appBar ??
                AppBar(
                  title: Text(title ?? ''),
                  leading: showBackButton
                      ? IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        )
                      : null,
                )
          : null,
      body: body,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: floatingActionButtonLocation,
      drawer: drawer,
    );
  }
}
