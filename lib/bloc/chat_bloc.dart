import 'package:flutter_bloc/flutter_bloc.dart';
import 'chat_event.dart';
import 'chat_state.dart';
import '../models/message.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(const ChatState()) {
    on<SendMessage>((event, emit) {
      final newMessage = Message(
        sender: event.sender,
        text: event.text,
        timestamp: DateTime.now(),
      );
      emit(state.copyWith(messages: [...state.messages, newMessage]));
    });

    on<ClearChat>((event, emit) {
      emit(const ChatState(messages: []));
    });

    on<UserTyping>((event, emit) {
      emit(state.copyWith(typingUser: event.sender));
    });

    on<StopTyping>((event, emit) {
      emit(state.copyWith(typingUser: null));
    });
  }
}
