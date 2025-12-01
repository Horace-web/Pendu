import 'package:dart_console/dart_console.dart';
import 'utils.dart';

final console = Console();

String masquedWord(String playerName) {
  console.writeLine("Player $playerName — Entrez le mot secret :");

  String buffer = "";

  while (true) {
    final key = console.readKey();

    // Si entrée => on valide l'entrée
    if (key.controlChar == ControlCharacter.enter) {
      console.writeLine(); // nouvelle ligne
      break;
    }

    // Gérer backspace
    if (key.controlChar == ControlCharacter.backspace) {
      if (buffer.isNotEmpty) {
        buffer = buffer.substring(0, buffer.length - 1);

        // Efface l’étoile affichée
        console.write('\b \b');
      }
      continue;
    }

    // Gérer les caractères normaux
    if (key.char.trim().isNotEmpty) {
      buffer += key.char;
      console.write('*'); // afficher étoile
    }
  }

  if (buffer.trim().isEmpty || !isValidWord(buffer)) {
    console.writeLine("Mot invalide. Utilisez uniquement des lettres .");
    return masquedWord(playerName);
  }

  return buffer.trim().toUpperCase();
}

String askLetter(String playerName) {
  console.write("Joueur $playerName, entrez une lettre : ");

  // readLine avec transformation en majuscule et trim
  final input = console.readLine()?.trim().toUpperCase() ?? "";

  if (input.isEmpty || input.length != 1 || !isValidWord(input)) {
    console.writeLine("Lettre invalide. Réessayez.");
    return askLetter(playerName);
  }

  return input;
}
