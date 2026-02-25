import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GoRouterUtils {
  static void clearStackAndNavigate(BuildContext context, String name) {
    while (GoRouter.of(context).canPop()) {
      GoRouter.of(context).pop();
    }

    GoRouter.of(context).pushNamed(name);
  }
}
