import 'package:dio/dio.dart';

abstract class NisabDataSource {
  Future<NisabData> fetchNisabData();
}

class NisabData {
  final double goldPricePerGram;
  final double silverPricePerGram;
  final double nisabGold;
  final double nisabSilver;
  final String currency;
  final DateTime lastUpdated;
  final double goldWeight;
  final double silverWeight;

  const NisabData({
    required this.goldPricePerGram,
    required this.silverPricePerGram,
    required this.nisabGold,
    required this.nisabSilver,
    required this.currency,
    required this.lastUpdated,
    this.goldWeight = 87.48,
    this.silverWeight = 612.36,
  });

  double get nisabThreshold =>
      nisabSilver < nisabGold ? nisabSilver : nisabGold;
}

class NisabDataSourceImpl implements NisabDataSource {
  final Dio _dio;

  static const String _apiKey =
      'kNyZdEMmzUyXulFmxkbL3dsvBJdcwTpHntIsrDBPIBnABItz';
  static const String _baseUrl = 'https://islamicapi.com/api/v1/zakat-nisab/';

  NisabDataSourceImpl(this._dio);

  @override
  Future<NisabData> fetchNisabData() async {
    try {
      final response = await _dio.get(
        _baseUrl,
        queryParameters: {
          'standard': 'classical',
          'currency': 'bdt',
          'unit': 'g',
          'api_key': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data;
        final gold = data['gold'] as Map<String, dynamic>;
        final silver = data['silver'] as Map<String, dynamic>;

        final double goldPrice = (gold['unit_price'] as num).toDouble();
        final double silverPrice = (silver['unit_price'] as num).toDouble();
        final double goldNisab = (gold['nisab'] as num).toDouble();
        final double silverNisab = (silver['nisab'] as num).toDouble();
        final double goldWeight = (gold['weight'] as num).toDouble();
        final double silverWeight = (silver['weight'] as num).toDouble();

        final String timestamp = data['last_updated'] as String? ?? '';
        final DateTime lastUpdated = timestamp.isNotEmpty
            ? DateTime.tryParse(timestamp) ?? DateTime.now()
            : DateTime.now();

        return NisabData(
          goldPricePerGram: goldPrice,
          silverPricePerGram: silverPrice,
          nisabGold: goldNisab,
          nisabSilver: silverNisab,
          currency: 'BDT',
          lastUpdated: lastUpdated,
          goldWeight: goldWeight,
          silverWeight: silverWeight,
        );
      }

      return _getFallbackNisab();
    } catch (e) {
      return _getFallbackNisab();
    }
  }

  NisabData _getFallbackNisab() {
    const double fallbackGoldPrice = 10500.0;
    const double fallbackSilverPrice = 140.0;
    const double goldWeight = 87.48;
    const double silverWeight = 612.36;

    return NisabData(
      goldPricePerGram: fallbackGoldPrice,
      silverPricePerGram: fallbackSilverPrice,
      nisabGold: fallbackGoldPrice * goldWeight,
      nisabSilver: fallbackSilverPrice * silverWeight,
      currency: 'BDT',
      lastUpdated: DateTime.now(),
      goldWeight: goldWeight,
      silverWeight: silverWeight,
    );
  }
}
