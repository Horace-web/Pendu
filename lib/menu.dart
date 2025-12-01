import 'package:dart_console/dart_console.dart';
import 'pendu.dart'; 

final console = Console();
HangmanGame hangmanGame = HangmanGame();

class MenuOption {
  
void showMenu() {
  while (true) {
    console.writeLine("=====  JEU DU PENDU =====\n");
    console.writeLine("1. Mode Deux Joueurs");
    console.writeLine("2. Mode Joueur vs Ordinateur");
    console.writeLine("3. Quitter");
    console.write("\nEntrez votre choix : ");

    final choice = console.readLine()!.trim();

    switch (choice) {
      case '1':
        hangmanGame.startTwoPlayersMode();
        break;
      case '2':
        hangmanGame.startOnePlayerMode();
        break;
      case '3':
        console.writeLine("\nMerci d'avoir joué !");
        return;
      default:
        console.writeLine("\nChoix invalide. choisissez 1 , 2 ou 3 !");
        
    }
  }
}
}
