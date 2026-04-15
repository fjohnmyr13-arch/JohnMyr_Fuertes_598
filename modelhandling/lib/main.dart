import 'package:flutter/material.dart';
import 'package:modelhandling/screen/login_screen.dart';
import 'package:modelhandling/screen/product_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(  url: "https://zrpxhuhhzvtebmvvyukn.supabase.co",
    anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InpycHhodWhoenZ0ZWJtdnZ5dWtuIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzU2MTUwNzYsImV4cCI6MjA5MTE5MTA3Nn0.0ucap1dBHWRFJ1_aXAmrYAsqKD3BlCIaGzNJvvrE858", );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginPage(),
    );
  }
}

