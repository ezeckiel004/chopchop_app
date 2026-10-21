import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/mock_data.dart';
import '../../data/models/chat_message_model.dart';

// Events
abstract class ChatEvent extends Equatable {
  const ChatEvent();
  @override
  List<Object?> get props => [];
}

class LoadChatEvent extends ChatEvent {}

class SendChatMessageEvent extends ChatEvent {
  final String text;
  final bool isFromCustomer;
  const SendChatMessageEvent({required this.text, this.isFromCustomer = true});
  @override
  List<Object?> get props => [text, isFromCustomer];
}

// State
class ChatState extends Equatable {
  final List<ChatMessageModel> messages;
  const ChatState({this.messages = const []});
  @override
  List<Object?> get props => [messages];
}

// Bloc
class ChatBloc extends Bloc<ChatEvent, ChatState> {
  ChatBloc() : super(ChatState(messages: MockData.mockChat)) {
    on<LoadChatEvent>((event, emit) => emit(state));
    on<SendChatMessageEvent>((event, emit) async {
      final newMsg = ChatMessageModel(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        senderId: event.isFromCustomer ? 'user_1' : 'rest_1',
        senderName: event.isFromCustomer ? 'Moi' : 'Restaurant ChopChop',
        text: event.text,
        timestamp: DateTime.now(),
        isFromCustomer: event.isFromCustomer,
      );

      final updated = [...state.messages, newMsg];
      emit(ChatState(messages: updated));

      // Automated helpful instant response simulation if sent by customer
      if (event.isFromCustomer) {
        await Future.delayed(const Duration(seconds: 1));
        final autoReply = ChatMessageModel(
          id: 'msg_reply_${DateTime.now().millisecondsSinceEpoch}',
          senderId: 'rest_1',
          senderName: 'Restaurant ChopChop',
          text: 'Merci pour votre message ! Notre équipe en cuisine s’en occupe immédiatement.',
          timestamp: DateTime.now(),
          isFromCustomer: false,
        );
        emit(ChatState(messages: [...state.messages, autoReply]));
      }
    });
  }
}
