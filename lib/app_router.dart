import 'package:breacking_bad_app/business_logic/cubit/characters_cubit.dart';
import 'package:breacking_bad_app/constants/strings.dart';
import 'package:breacking_bad_app/data/model/character_model.dart';
import 'package:breacking_bad_app/data/repository/characters_repository.dart';
import 'package:breacking_bad_app/data/web_services/characters_web_services.dart';
import 'package:breacking_bad_app/presentation/screens/character_details_screen.dart';
import 'package:breacking_bad_app/presentation/screens/characters_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  late CharactersRepository charactersRepository;
  late CharactersCubit charactersCubit;

  AppRouter() {
    charactersRepository = CharactersRepository(
      charactersWebServices: CharactersWebServices(),
    );
    charactersCubit = CharactersCubit(charactersRepository);
  }

  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case charactersScreen:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create: (BuildContext context) => charactersCubit,
                child: CharactersScreen(),
              ),
        );

      case characterDetailsScreen:
      final character = settings.arguments as Character;
        return MaterialPageRoute(
          builder: (_) => CharacterDetailsScreen(character: character),
        );
    }
     return null; 
  }
}
