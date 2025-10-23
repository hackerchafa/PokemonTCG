/*
  Este archivo declara la interfaz del repositorio para las cartas de Pokémon.

  Razon: mantenemos una interfaz con un único método por ahora para definir
  el contrato (obtener cartas). La abstracción facilita la inyección de
  dependencias y la sustitución por implementaciones de prueba o remotas en
  el futuro.
*/
// Razón: Se mantiene una interfaz con un único método para definir el
// contrato y facilitar la inyección de dependencias / mocks en pruebas.
// ignore_for_file: one_member_abstracts

import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';

abstract class PokemonCardRepository {
  Future<List<PokemonCard>> getCards({required int page, int pageSize = 20});
}
