import 'package:clean_mate/base/app_view.dart';
import 'package:flutter/cupertino.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:clean_mate/firebase_options.dart';
import 'package:clean_mate/services/preferences_servce.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await PreferencesService.init();
  await dotenv.load(fileName: ".env");
  runApp(AppView());
}
