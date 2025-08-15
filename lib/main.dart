import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kali/bloc/chat_bloc.dart';
import 'package:kali/view/chat_screen.dart';

void main() {
  runApp(const ChatApp());
}

class ChatApp extends StatelessWidget {
  const ChatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Local Chat BLoC',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider(create: (_) => ChatBloc(), child: const ChatScreen()),
    );
  }
}
