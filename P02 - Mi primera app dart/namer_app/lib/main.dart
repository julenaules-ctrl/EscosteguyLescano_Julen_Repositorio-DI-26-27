import 'package:flutter/material.dart';
import 'package:namer_app/appState.dart';
import 'package:provider/provider.dart';
import 'package:namer_app/tema.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  ChangeNotifier funcionContexto(BuildContext context) => AppState();
  final Color colorbase = Colors.orange;

  @override
  Widget build(BuildContext context) {
    final Tema miTema = Tema(colorbase);

    return ChangeNotifierProvider(
      create: funcionContexto,
      child: MaterialApp(
        title: 'Namer App',
        theme: miTema.getTema(),
        home: Home()
          ),
        );
  }
}

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();

    return Scaffold(
      body: Column(
        children: [Text('A random idea:'), Text(appState.current.asLowerCase)],
      )
    );
  }
}