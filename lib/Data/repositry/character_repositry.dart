import 'package:flutter_charcter/Data/api/web_serives.dart';
import 'package:flutter_charcter/Data/model/characters.dart';

class CharacterRepositry {
  final WebSerives webSerives;
  CharacterRepositry(this.webSerives);

  Future<List<Character>> getAllCharacter() async {
    final characters = await webSerives.getAllCharacter();
    return characters
        .map((character) => Character.fromJson(character))
        .toList();
  }
}
