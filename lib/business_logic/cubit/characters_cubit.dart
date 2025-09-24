import 'package:bloc/bloc.dart';
import 'package:breacking_bad_app/data/model/character_model.dart';
import 'package:breacking_bad_app/data/repository/characters_repository.dart';
import 'package:meta/meta.dart';

part 'characters_state.dart';

class CharactersCubit extends Cubit<CharactersState> {
  final CharactersRepository charactersRepository;

  List<Character> characters = [];

  CharactersCubit(this.charactersRepository) : super(CharactersInitial()){
    getAllCharacters();
  }


  Future<void> getAllCharacters() async {
    try {
      final charactersList = await charactersRepository.getAllCharacters();
      characters = charactersList;
      emit(CharactersLoaded(characters: characters));
    } catch (e) {
      emit(CharactersInitial()); 
    }
  }
}
