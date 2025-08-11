
import 'package:flutter/material.dart';

import 'calculator_app.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'demo calculator',
      home: Calculator(),
    );
  }
}
