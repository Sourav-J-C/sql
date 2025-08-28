import 'package:flutter/material.dart';
import 'package:sql_sample/controller/notescrn_controller.dart';
import 'package:sql_sample/view/note_scrn/note_scrn.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotescrnController.initDb();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          scaffoldBackgroundColor: Colors.black,
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.transparent,
          )),
      debugShowCheckedModeBanner: false,
      home: NoteScrn(),
    );
  }
}
