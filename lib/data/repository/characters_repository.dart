import 'dart:developer';

import 'package:breacking_bad_app/data/model/character_model.dart';
import 'package:breacking_bad_app/data/web_services/characters_web_services.dart';

class CharactersRepository {
  CharactersRepository({required this.charactersWebServices});

  final CharactersWebServices charactersWebServices;

  Future<List<Character>> getAllCharacters() async {
    try {
      final data = await charactersWebServices.getAllCharacters();
      
      if (data.containsKey('results') && data['results'] is List) {
        final result = Result.fromJson(data);
        return result.characters ?? [];
      }
      
      return [];
    } catch (e) {
      log('Error in repository: $e');
      rethrow; 
    }
  }

  
}