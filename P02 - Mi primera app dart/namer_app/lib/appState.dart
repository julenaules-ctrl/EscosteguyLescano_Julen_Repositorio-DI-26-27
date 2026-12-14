import 'package:material_ui/material_ui.dart';
import 'package:english_words/english_words.dart';

class AppState extends ChangeNotifier {
  var current = WordPair.random();
}