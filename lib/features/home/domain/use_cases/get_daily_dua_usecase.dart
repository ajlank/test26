import 'package:one_ummah/features/home/domain/entities/daily_dua_display.dart';

/// Use case for retrieving the daily dua to display on home screen
///
/// For now, returns static demo data. In the future, this can be
/// integrated with DuaRepository to fetch from database.
class GetDailyDuaUseCase {
  const GetDailyDuaUseCase();

  /// Returns the daily dua for display on the home screen
  DailyDuaDisplay call() {
    // Static demo data - can be replaced with database fetch later
    return const DailyDuaDisplay(
      arabicText:
          'لَا إِلَٰهَ إِلَّا ٱللَّهُ وَحْدَهُۥ لَا شَرِيكَ لَهُۥ، لَهُ ٱلْمُلْكُ وَلَهُ ٱلْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَىْءٍۢ قَدِيرٌ ...',
      translation:
          'None has the right to be worshipped but Allah alone, Who has no partner. His is the dominion an...',
      reference: 'Bukhari: 6404',
    );
  }
}
