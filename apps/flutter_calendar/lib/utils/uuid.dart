import 'dart:math';

/// Very small UUID generator for demo purposes.
/// Do NOT use this in production; replace with package:uuid.
String generateUuid() {
  final rand = Random.secure();
  final bytes = List<int>.generate(16, (_) => rand.nextInt(256));
  return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
}