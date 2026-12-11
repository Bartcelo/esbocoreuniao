import 'package:esbocoreuniao/contadortimer.dart';
import 'package:esbocoreuniao/criardiscurso.dart';
import 'package:esbocoreuniao/criardiscurso_editor.dart';
import 'package:esbocoreuniao/discurso.dart';
import 'package:esbocoreuniao/editardiscurso.dart';
import 'package:esbocoreuniao/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        FlutterQuillLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 19, 30, 54),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/discursos': (context) => Discursos(),
        '/criardiscurso': (context) => CriarDiscurso(),
        '/criardiscursoEditor': (context) => CriarDiscursoEditor(),
        // '/': (context) => CriarDiscursoEditor(),
        '/contadortimer': (context) => Contadortimer(),
        '/editardiscurso': (context) => Editardiscurso(),
      },
    );
  }
}
