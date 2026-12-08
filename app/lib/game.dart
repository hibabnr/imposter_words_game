import 'dart:math';

class WordPair {
  final String theme;
  final String normalWord;
  final String imposterWord;

  const WordPair(this.theme, this.normalWord, this.imposterWord);
}

class Player {
  final String name;
  String word = '';
  bool isImposter = false;

  Player(this.name);
}

class Game {
  final List<Player> players;
  final WordPair pair;

  Game._(this.players, this.pair);

  factory Game.start(List<String> names, List<WordPair> pairs) {
    final random = Random();
    final pair = pairs[random.nextInt(pairs.length)];
    final players = names.map((n) => Player(n)).toList();
    final imposter = players[random.nextInt(players.length)];

    for (final p in players) {
      p.isImposter = identical(p, imposter);
      p.word = p.isImposter ? pair.imposterWord : pair.normalWord;
    }
    return Game._(players, pair);
  }
}