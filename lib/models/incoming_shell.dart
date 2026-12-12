import 'profile.dart';


class IncomingShell {
  final String id;
  final Profile from;      
  final String message;
  final String status;     // 'pending' / 'accepted' / 'declined'

  const IncomingShell({
    required this.id,
    required this.from,
    required this.message,
    required this.status,
  });
}