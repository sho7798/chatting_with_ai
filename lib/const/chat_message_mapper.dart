import '../../data/models/response_model.dart';
import '../../data/models/chat_request_model.dart';

Messages toMessage(Message message) {
  return Messages(role: message.role, content: message.content);
}
