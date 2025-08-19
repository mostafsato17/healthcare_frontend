import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PopScopePage extends StatelessWidget {
  final Widget page;
  const PopScopePage({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didpop, Null) async {
        if (didpop) return;
        final shouldExit = await showDialog(
          context: context,
          builder:
              (context) => AlertDialog(
                title: Text('Exit App'),
                content: Text('Are you sure you want to exit the app?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: Text('No'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text('Yes'),
                  ),
                ],
              ),
        );
        if (shouldExit == true) SystemNavigator.pop();
      },
      child: page,
    );
  }
}
