import '../models/user_model.dart';

// Esta clase actúa como un "repositorio" en memoria.
// Al ser estática, la lista `users` persiste mientras la app está viva.
class FormDataService {
  static final List<User> users = [];
}
