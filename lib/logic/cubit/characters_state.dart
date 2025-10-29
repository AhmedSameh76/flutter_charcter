part of 'characters_cubit.dart';

@immutable
abstract class CharactersState {}

class CharactersInitial extends CharactersState {}

class CharacterLodded extends CharactersState {
  final List<Character> characters;
  CharacterLodded(this.characters);
}
