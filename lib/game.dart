import 'package:dart_console/dart_console.dart';
import 'input.dart';
import 'utils.dart';
import 'player.dart';
import 'dart:math';

final console = Console();

final List<String> wordList = [
  "puzzle",
  "ordinateur",
  "developpeur",
  "dart",
  "console",
  "banane",
  "chocolat",
  "mobile"
];

final Random random = Random();

void startRound(Player player1, Player player2) {
  console.writeLine("=== Nouveau Round ===\n");

  //  Player 1 entre le mot secret
  final secretWord = masquedWord(player1.name).toUpperCase();

  // Créer la version masquée du mot
  List<String> hidden = createHiddenWord(secretWord);

  // Calculer les chances
  int chances = secretWord.length * 2;
  console.writeLine("\n${player2.name}, vous avez $chances chances pour deviner le mot.\n");

  // 4Afficher le mot masqué initial
  console.writeLine("Mot à deviner : ${hidden.join(" ")}\n");

  // Boucle du jeu pour Player 2
  while (chances > 0 && hidden.contains('_')) {
    // Demander une lettre
    String letter = askLetter(player2.name).toUpperCase();

    // Vérifier si la lettre est dans le mot
    if (secretWord.contains(letter)) {
      revealLetter(secretWord, hidden, letter);
      console.writeLine("Bien joué !");
    } else {
      console.writeLine("Raté !");
    }

    // Décrémenter les chances
    chances--;

    // Afficher l'état actuel du mot et les chances restantes
    console.writeLine("Mot actuel : ${hidden.join(" ")}");
    console.writeLine("Chances restantes : $chances\n");
  }

  //  Déclarer victoire ou défaite
  if (!hidden.contains('_')) {
  console.writeLine("Félicitations ${player2.name}, vous avez trouvé le mot !");
  player2.score += 10; // augmenter le score
} else {
  console.writeLine("Dommage ! Le mot était : $secretWord");
}
}

bool startSoloRound(Player player) {
  console.writeLine("=== ROUND SOLO ===\n");

  final word = wordList[random.nextInt(wordList.length)].toUpperCase();
  List<String> guessed = List.filled(word.length, "_");
  int chances = word.length * 2;

  while (chances > 0 && guessed.contains("_")) {
    console.writeLine("\nMot : ${guessed.join(" ")}");
    console.writeLine("Chances restantes : $chances\n");

    console.write("Lettre : ");
    String input = console.readLine()!.trim().toUpperCase();

     if (!isValidLetter(input)) {
      console.writeLine("Entrée invalide. Veuillez entrer une lettre alphabétique.");
      continue;
    }


    if (word.contains(input)) {
      for (int i = 0; i < word.length; i++) {
        if (word[i] == input) guessed[i] = input;
      }
      console.writeLine("Bien joué !");
    } else {
      console.writeLine("Raté !");
    }

    chances--; 
  }

  if (!guessed.contains("_")) {
    console.writeLine("\n Bravo ${player.name}, tu as trouvé le mot : $word !");
    player.score += 10;
    return true;
  } else {
    console.writeLine("\n Perdu ! Le mot était : $word");
    return false;
  }
}
