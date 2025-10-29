import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_charcter/Data/api/web_serives.dart';
import 'package:flutter_charcter/Data/model/characters.dart';
import 'package:flutter_charcter/Data/repositry/character_repositry.dart';
import 'package:flutter_charcter/constants/string.dart';
import 'package:flutter_charcter/logic/cubit/characters_cubit.dart';
import 'package:flutter_charcter/presentation/screens/characterdeatiles.dart';
import 'package:flutter_charcter/presentation/screens/characters.dart';

class AppRouter {
  late CharacterRepositry characterRepositry;
  late CharactersCubit charactersCubit;

  AppRouter() {
    characterRepositry = CharacterRepositry(WebSerives());
    charactersCubit = CharactersCubit(characterRepositry);
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case characterScreen:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create: (BuildContext contxt) => charactersCubit,
                child: const CharactersScreen(),
              ),
        );
      case characterDetails:
        final character = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) => CharacterDetails(character: character),
        );
    }
    return null;
  }
}
