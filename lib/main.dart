import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:rickmorty01/di/inject_module.dart';
import 'package:rickmorty01/riverpod/counter_riverpod.dart';
// import 'package:rickmorty01/screen/rick_screen.dart';

void main() {
  GetIt.instance.debugEventsEnabled = true;
  configureDependencies(); 
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProviderScope(
        child: CounterRiverpod(),
      ),
    );
  }
}