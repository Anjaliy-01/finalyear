// This file defines the data model for a single chat message.
class ChatMessage {
  final String text; // The content of the message.
  final bool isUser; // True if the message is from the user, false if from the bot.

  ChatMessage({required this.text, required this.isUser});
}
