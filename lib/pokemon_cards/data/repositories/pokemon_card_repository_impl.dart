import 'package:dio/dio.dart';
import 'package:pokecard_dex/pokemon_cards/data/models/pokemon_card_model.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

class PokemonCardRepositoryImpl implements PokemonCardRepository {
  PokemonCardRepositoryImpl({
    Dio? dio,
    this.maxRetries = 3,
    this.baseDelayMs = 500,
  }) : _dio = dio ?? Dio();

  final Dio _dio;
  final String _baseUrl = 'https://api.pokemontcg.io/v2';

  // Caché en memoria simple: lista de cartas ya obtenidas.
  final List<PokemonCard> _cache = <PokemonCard>[];

  // Configuración de reintentos y backoff
  final int maxRetries;
  final int baseDelayMs;

  @override
  Future<List<PokemonCard>> getCards({
    required int page,
    int pageSize = 20,
  }) async {
  var attempt = 0;
    while (true) {
      try {
        final response = await _dio.get<Map<String, dynamic>>(
          '$_baseUrl/cards',
          queryParameters: {
            'page': page,
            'pageSize': pageSize,
            'orderBy': 'name',
          },
        );

        if (response.statusCode == 200 && response.data != null) {
          final results = response.data!['data'] as List<dynamic>;
          final cards = results
              .map((cardData) => PokemonCardModel.fromJson(
                  cardData as Map<String, dynamic>)
                .toEntity())
              .toList(growable: false);

          // Actualizar caché: agregamos las cartas si no existen
          for (final c in cards) {
            if (!_cache.any((e) => e.id == c.id)) {
              _cache.add(c);
            }
          }

          return cards;
        }

        throw Exception('Failed to load Pokémon cards');
      } on DioException catch (e) {
        attempt++;
        final isLastAttempt = attempt > maxRetries;

        // Si hay datos en caché, retornarlos inmediatamente para mantener UX
        if (_cache.isNotEmpty) {
          return List<PokemonCard>.from(_cache);
        }

        if (isLastAttempt) {
          throw Exception('Failed to load Pokémon cards: ${e.message}');
        }

  // Backoff exponencial antes del siguiente intento
  final delayMs = baseDelayMs * (1 << (attempt - 1));
  await Future<void>.delayed(Duration(milliseconds: delayMs));
        // y reintentar
      }
    }
  }
}
