import 'package:equatable/equatable.dart';

abstract class ChatEvent extends Equatable {
  const ChatEvent();

  @override
  List<Object?> get props => [];
}

class SendMessage extends ChatEvent {
  final String sender;
  final String text;

  const SendMessage(this.sender, this.text);

  @override
  List<Object?> get props => [sender, text];
}

class ClearChat extends ChatEvent {}

class UserTyping extends ChatEvent {
  final String sender;
  const UserTyping(this.sender);

  @override
  List<Object?> get props => [sender];
}

class StopTyping extends ChatEvent {}
