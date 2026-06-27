import 'package:alera_ua/common/router/app_router.dart';
import 'package:flutter/material.dart';

class AleraUaApp extends StatelessWidget {
  const AleraUaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
