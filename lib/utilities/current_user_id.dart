import 'package:firebase_auth/firebase_auth.dart';

String? get CURRENT_USER_ID => FirebaseAuth.instance.currentUser?.uid;
