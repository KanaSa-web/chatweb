import 'package:equatable/equatable.dart';
import '../models/message.dart';

class ChatState extends Equatable {
  final List<Message> messages;
  final String? typingUser; // NEW

  const ChatState({this.messages = const [], this.typingUser});

  ChatState copyWith({List<Message>? messages, String? typingUser}) {
    return ChatState(
      messages: messages ?? this.messages,
      typingUser: typingUser,
    );
  }

  @override
  List<Object?> get props => [messages, typingUser];
}
