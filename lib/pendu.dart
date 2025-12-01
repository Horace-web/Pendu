import 'package:dart_console/dart_console.dart';
import 'player.dart';
import 'game.dart';
import 'utils.dart';

class HangmanGame{
  
final console = Console();

void startTwoPlayersMode() {
  console.writeLine("Mode joueur vs joueur !\n");

  String name1 = "";
  String name2 = "";
 

  // NOM JOUEUR 1
  while (true) {
    console.write("Entrez le nom du Joueur 1 : ");
    name1 = console.readLine()!.trim();

    if (isValidName(name1)) {
      break;
    } else {
      console.writeLine(" Nom invalide. Utilisez seulement lettres et espaces.");
    }
  }

  // NOM JOUEUR 2
  while (true) {
    console.write("Entrez le nom du Joueur 2 : ");
    name2 = console.readLine()!.trim();

    if (isValidName(name2)) {
      break;
    } else {
      console.writeLine(" Nom invalide. Utilisez seulement lettres et espaces.");
    }
  }

  // Création des joueurs
  Player player1 = Player(name1);
  Player player2 = Player(name2);

  console.writeLine("\nSuper ! ${player1.name} et ${player2.name}, le jeu commence.\n");

  bool continuer = true;

  while (continuer) {
  // Round 1
  startRound(player1, player2);
  console.writeLine("\n--- Score après Round 1 ---");
  console.writeLine("${player1.name} : ${player1.score}");
  console.writeLine("${player2.name} : ${player2.score}\n");

  // Vérifier si on continue avant le round 2
  console.write("Voulez-vous continuer pour le Round 2 ? (O/N) : ");
  String answerRound2 = console.readLine()!.trim().toUpperCase();
  if (answerRound2 != "O") break;

  // Round 2 (rôles inversés)
  startRound(player2, player1);
  console.writeLine("\n--- Score après Round 2 ---");
  console.writeLine("${player1.name} : ${player1.score}");
  console.writeLine("${player2.name} : ${player2.score}\n");

  // Déclarer le vainqueur du match
  if (player1.score > player2.score) {
    console.writeLine("${player1.name} gagne le match !");
  } else if (player2.score > player1.score) {
    console.writeLine("${player2.name} gagne le match !");
  } else {
    console.writeLine(" Match nul !");
  }

  // Vérifier si on continue pour un autre match
  console.write("\nVoulez-vous lancer un autre match ? (O/N) : ");
  String answerMatch = console.readLine()!.trim().toUpperCase();
  continuer = answerMatch == "O";
}

  // Déclarer le vainqueur final du jeu
    if (player1.score > player2.score) {
      console.writeLine("${player1.name} gagne le jeu !");
    } else if (player2.score > player1.score) {
      console.writeLine("${player2.name} gagne le jeu !");
    } else {
      console.writeLine("Jeu nul !");
    }
  console.writeLine("\nMerci d'avoir joué ! 🎮");
}

void startOnePlayerMode() {
   String name = "";
  console.writeLine("=== MODE SOLO ===");
  while(true){
    console.write("Entrez votre nom : ");
    name = console.readLine()!.trim();

    if (isValidName(name)) {
      break;
    } else {
      console.writeLine("Nom invalide. Utilisez seulement lettres et espaces.");
    }
  }
  


  Player player = Player(name);

  bool continuer = true;

  while (continuer) {
    startSoloRound(player);

    console.writeLine("\nScore actuel : ${player.score}");

    console.write("\nVoulez-vous jouer un autre round ? (O/N) : ");
    String answer = console.readLine()!.trim().toUpperCase();
    continuer = answer == "O";
  }

  console.writeLine("\nMerci d'avoir joué, ${player.name} !");
  console.writeLine("Score final : ${player.score}\n");
}
}


