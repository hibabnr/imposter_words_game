import 'game.dart';

void main() {
  final pairs = [
    WordPair('Fruits', 'Banana', 'Lemon'),
    WordPair('Drinks', 'Coffee', 'Tea'),
    WordPair('Animals', 'Cat', 'Dog'),
  ];

  final game = Game.start(['Ali', 'Sara', 'Omar', 'Lina'], pairs);

  for (final p in game.players) {
    print('${p.name}: ${p.word} ${p.isImposter ? "(imposter)" : ""}');
  }
}