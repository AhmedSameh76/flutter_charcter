import 'package:flutter/material.dart';
import 'package:flutter_charcter/app_router.dart';

void main() {
  runApp(Cartoon(appRouter: AppRouter()));
}

class Cartoon extends StatelessWidget {
  final AppRouter appRouter;
  const Cartoon({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
