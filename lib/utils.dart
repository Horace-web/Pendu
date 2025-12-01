bool isValidWord(String word) {
  final pattern = RegExp(r'^[a-zA-Z\s]+$'); 
  return pattern.hasMatch(word);
}
List<String> createHiddenWord(String word) {
  return List.filled(word.length, '_');
}
void revealLetter(String word, List<String> hidden, String letter) {
  for (int i = 0; i < word.length; i++) {
    if (word[i] == letter) {
      hidden[i] = letter;
    }
  }
}
bool isValidLetter(String input) {
  return input.length == 1 && RegExp(r'^[A-Z]$', caseSensitive: false).hasMatch(input);
}
bool isValidName(String name) {
  final regex = RegExp(r"^[A-Za-zÀ-ÖØ-öø-ÿ ]+$");
  return name.trim().isNotEmpty && regex.hasMatch(name);
}

