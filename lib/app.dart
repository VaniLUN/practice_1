import 'package:flutter/material.dart';
import 'package:mobile_app/routes/router.dart';
import 'package:mobile_app/themes/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: theme,
      onGenerateRoute: MyRouter.generateRoute,
      initialRoute: '/',
    );
  }
}
