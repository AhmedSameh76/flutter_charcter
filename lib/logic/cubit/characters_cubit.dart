import 'package:bloc/bloc.dart';
import 'package:flutter_charcter/Data/model/characters.dart';
import 'package:flutter_charcter/Data/repositry/character_repositry.dart';

import 'package:meta/meta.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  CharactersCubit(this.characterRepositry) : super(CharactersInitial());
  final CharacterRepositry characterRepositry;
  List<Character> characters = [];

  List<Character> getAllCharacter() {
    characterRepositry.getAllCharacter().then((characters) {
      emit(CharacterLodded(characters));
      this.characters = characters;
    });
    return characters;
  }
}
