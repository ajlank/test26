import 'package:flutter/material.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

enum TajweedStopSymbolKey {
  mustStop,
  betterToStop,
  pauseAtOne,
  slightPause,
  stopOrContinue,
  dontStop,
  betterToContinue,
}

class TajweedStopSymbol {
  final String symbolSvgPath;
  final TajweedStopSymbolKey key;
  final int occurrences;
  final int priority;

  const TajweedStopSymbol({
    required this.symbolSvgPath,
    required this.key,
    required this.occurrences,
    this.priority = 0,
  });
}

enum TajweedRuleKey {
  hamzatAlWasl,
  laamShamsiyyah,
  maddaNormal,
  maddaPermissible,
  maddaNecessary,
  idghamWoGhunnah,
  silent,
  ghunnah,
  qalqalah,
  ikhfa,
  maddaMunfasil,
  maddaMuttasil,
  idghamGhunnah,
  ikhfaShafawi,
  idghamShafawi,
  iqlab,
  izhar,
  tafkheem,
  tarqeeq,
  maddTamkeen,
}

class TajweedRule {
  final String id;
  final TajweedRuleKey key;
  final String? ruleLetters;
  final String? ruleTip;
  final String examples;
  final List<String> links;
  final List<String> alias;
  final String color;
  final int surahNumber;
  final int ayahNumber;

  const TajweedRule({
    required this.id,
    required this.key,
    this.ruleLetters,
    this.ruleTip,
    required this.examples,
    required this.links,
    this.alias = const [],
    required this.color,
    required this.surahNumber,
    required this.ayahNumber,
  });

  Color get colorValue => _hexToColor(color);
}

Color _hexToColor(String hexColor) {
  final String hex = hexColor.replaceFirst('#', '');
  return Color(int.parse('FF$hex', radix: 16));
}

class TajweedData {
  TajweedData._();

  static final Map<String, String> colors = {
    'ham_wasl': '#AAAAAA',
    'laam_shamsiyah': '#AAAAAA',
    'madda_normal': '#537FFF',
    'madda_permissible': '#4050FF',
    'madda_necessary': '#000EBC',
    'idgham_wo_ghunnah': '#169200',
    'slnt': '#AAAAAA',
    'ghunnah': '#FF7E1E',
    'qalaqah': '#DD0008',
    'ikhafa': '#9400A8',
    'madda_obligatory_monfasel': '#2144C1',
    'madda_obligatory_mottasel': '#2144C1',
    'idgham_ghunnah': '#169200',
    'ikhafa_shafawi': '#D500B7',
    'idgham_shafawi': '#26BFFD',
    'iqlab': '#A1A1A1',
    'izhar': '#AAAAAA',
    'tafkheem': '#AAAAAA',
    'tarqeeq': '#AAAAAA',
    'madd_al_tamkeen': '#AAAAAA',
  };

  static const List<TajweedStopSymbol> stopSymbols = [
    TajweedStopSymbol(
      symbolSvgPath: SvgPath.icMustStop,
      key: TajweedStopSymbolKey.mustStop,
      occurrences: 22,
      priority: 1,
    ),
    TajweedStopSymbol(
      symbolSvgPath: SvgPath.icBetterToStop,
      key: TajweedStopSymbolKey.betterToStop,
      occurrences: 603,
      priority: 2,
    ),
    TajweedStopSymbol(
      symbolSvgPath: SvgPath.icPauseAtOne,
      key: TajweedStopSymbolKey.pauseAtOne,
      occurrences: 12,
      priority: 3,
    ),
    TajweedStopSymbol(
      symbolSvgPath: SvgPath.icASlightPause,
      key: TajweedStopSymbolKey.slightPause,
      occurrences: 7,
      priority: 4,
    ),
    TajweedStopSymbol(
      symbolSvgPath: SvgPath.icStopOrContinue,
      key: TajweedStopSymbolKey.stopOrContinue,
      occurrences: 1972,
      priority: 5,
    ),
    TajweedStopSymbol(
      symbolSvgPath: SvgPath.icDontStop,
      key: TajweedStopSymbolKey.dontStop,
      occurrences: 68,
      priority: 6,
    ),
    TajweedStopSymbol(
      symbolSvgPath: SvgPath.icBetterToContinue,
      key: TajweedStopSymbolKey.betterToContinue,
      occurrences: 1682,
      priority: 7,
    ),
  ];

  static const List<TajweedRule> rules = [
    TajweedRule(
      id: 'ham_wasl',
      key: TajweedRuleKey.hamzatAlWasl,
      ruleLetters: 'ٱ',
      examples:
          "ذ[َٲ](madda_normal)لِكَ [ٱ](ham_wasl)لْكِتَ[ـٰ](madda_normal)بُ لَا رَيْبَ‌ۛ فِيهِ‌ۛ هُ[دًى ل](idgham_wo_ghunnah)ِّلْمُتَّق[ِي](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 2,
      links: [
        'https://www.ibnulyemenarabic.com/arabic-language/free-arabic-language-lessons/silent-alif-al-wasl/',
        'https://shaykhi.com/hamzaul-wasl/',
        'https://riwaqalquran.com/blog/hamzatul-wasl/',
      ],
      alias: ['connecting hamza'],
      color: '#AAAAAA',
    ),
    TajweedRule(
      id: 'laam_shamsiyah',
      key: TajweedRuleKey.laamShamsiyyah,
      examples:
          "ٱلَّذِينَ يُؤْمِنُونَ بِ[ٱ](ham_wasl)لْغَيْبِ وَيُقِيمُونَ [ٱ](ham_wasl)[ل](laam_shamsiyah)صَّلَ[و](slnt)[ٲ](madda_normal)ةَ وَمِ[مّ](ghunnah)َا رَزَ[قْ](qalaqah)نَ[ـٰ](madda_normal)هُمْ يُ[نف](ikhafa)ِق[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 3,
      links: ['https://mualim-alquran.com/en/laam-shamsiyyah'],
      color: '#AAAAAA',
    ),
    TajweedRule(
      id: 'madda_normal',
      key: TajweedRuleKey.maddaNormal,
      examples:
          "وَ[ٱ](ham_wasl)لَّذِينَ يُؤْمِنُونَ بِم[َآ](madda_obligatory) أُ[نز](ikhafa)ِلَ إِلَيْكَ وَم[َآ](madda_obligatory) أُ[نز](ikhafa)ِلَ مِ[ن ق](ikhafa)َ[بْ](qalaqah)لِكَ وَبِ[ٱ](ham_wasl)لْأَخِرَةِ هُمْ يُوقِن[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 4,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/small-letters-in-quran',
        'https://alphabet.quranacademy.org/en/lesson/tajweed/madd-rules/madd-rules',
      ],
      color: '#537FFF',
    ),
    TajweedRule(
      id: 'madda_permissible',
      key: TajweedRuleKey.maddaPermissible,
      examples:
          "أُ[وْ](slnt)لَ[ـٰٓ](madda_obligatory)ئِكَ عَلَىٰ هُ[دًى م](idgham_ghunnah)ّ[ِن ر](idgham_wo_ghunnah)َّبِّهِمْ‌ۖ وَأُ[وْ](slnt)لَ[ـٰٓ](madda_obligatory)ئِكَ هُمُ [ٱ](ham_wasl)لْمُفْلِح[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 5,
      links: [],
      color: '#4050FF',
    ),
    TajweedRule(
      id: 'madda_necessary',
      key: TajweedRuleKey.maddaNecessary,
      examples: "ا[لٓ](madda_necessary)[مٓ](madda_necessary)",
      surahNumber: 2,
      ayahNumber: 1,
      links: [],
      color: '#000EBC',
    ),
    TajweedRule(
      id: 'idgham_wo_ghunnah',
      key: TajweedRuleKey.idghamWoGhunnah,
      ruleLetters: '(ل,ر) < (نْ or ـًـٍـٌ)',
      examples:
          "وَإِذَا قِيلَ لَهُمْ ءَامِنُو[اْ](slnt) كَم[َآ](madda_obligatory) ءَامَنَ [ٱ](ham_wasl)[ل](laam_shamsiyah)[نّ](ghunnah)َاسُ قَال[ُوٓ](madda_obligatory)[اْ](slnt) أَنُؤْمِنُ كَم[َآ](madda_obligatory) ءَامَنَ [ٱ](ham_wasl)[ل](laam_shamsiyah)سُّفَه[َا](madda_obligatory)ٓءُ‌ۗ أَل[َآ](madda_obligatory) إِ[نّ](ghunnah)َهُمْ هُمُ [ٱ](ham_wasl)[ل](laam_shamsiyah)سُّفَه[َا](madda_obligatory)ٓءُ وَلَ[ـٰ](madda_normal)ك[ِن ل](idgham_wo_ghunnah)َّا يَعْلَم[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 13,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/nun-with-sukun-and-tanween/idgham',
        'https://riwaqalquran.com/blog/what-is-idgham-in-tajweed/',
        'https://nooracademy.com/idghaam',
        'https://kalimah-center.com/types-of-idgham/',
      ],
      color: '#169200',
    ),
    TajweedRule(
      id: 'slnt',
      key: TajweedRuleKey.silent,
      examples:
          "خَتَمَ [ٱ](ham_wasl)للَّهُ عَلَىٰ قُلُوبِهِمْ وَعَلَىٰ سَمْعِهِمْ‌ۖ وَعَلَ[ىٰٓ](madda_obligatory) أَ[بْ](qalaqah)صَ[ـٰ](madda_normal)رِهِمْ غِشَ[ـٰ](madda_normal)وَ[ةٌ‌ۖ و](idgham_ghunnah)َلَهُمْ عَذَابٌ عَظ[ِي](madda_permissible)مٌ",
      surahNumber: 2,
      ayahNumber: 7,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/silent-letters',
      ],
      color: '#AAAAAA',
    ),
    TajweedRule(
      id: 'ghunnah',
      key: TajweedRuleKey.ghunnah,
      ruleLetters: 'مّ OR نّ',
      examples:
          "وَمِنَ [ٱ](ham_wasl)[ل](laam_shamsiyah)[نّ](ghunnah)َاسِ م[َن ي](idgham_ghunnah)َقُولُ ءَامَ[نّ](ghunnah)َا بِ[ٱ](ham_wasl)للَّهِ وَبِ[ٱ](ham_wasl)لْيَوْمِ [ٱ](ham_wasl)لْأَخِرِ وَمَا ه[ُم ب](ikhafa_shafawi)ِمُؤْمِن[ِي](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 8,
      links: [],
      color: '#FF7E1E',
    ),
    TajweedRule(
      id: 'qalaqah',
      key: TajweedRuleKey.qalqalah,
      ruleLetters: 'ْق ْط ْب ْج ْد',
      ruleTip:
          'Qalqalah rule apply when any of these letters ق ط ب ج د has Sukun ـْ',
      examples:
          "وَإِنْ خِفْتُمْ أَلَّا تُ[قْ](qalaqah)سِطُو[اْ](slnt) فِى [ٱ](ham_wasl)لْيَتَ[ـٰ](madda_normal)مَىٰ فَ[ٱ](ham_wasl)[نك](ikhafa)ِحُو[اْ](slnt) مَا طَابَ لَك[ُم م](idgham_shafawi)ِّنَ [ٱ](ham_wasl)[ل](laam_shamsiyah)[نّ](ghunnah)ِس[َا](madda_obligatory)ٓءِ مَثْنَىٰ وَثُلَ[ـٰ](madda_normal)ثَ وَرُبَ[ـٰ](madda_normal)عَ‌ۖ فَإِنْ خِفْتُمْ أَلَّا تَعْدِلُو[اْ](slnt) فَو[َٲ](madda_normal)حِدَةً أَوْ مَا مَلَكَتْ أَيْمَ[ـٰ](madda_normal)نُكُمْ‌ۚ ذ[َٲ](madda_normal)لِكَ أَ[دْ](qalaqah)نَ[ىٰٓ](madda_obligatory) أَلَّا تَعُولُو[اْ](slnt)",
      surahNumber: 4,
      ayahNumber: 3,
      links: ['https://bayanulquran-academy.com/qalqalah-in-tajweed/'],
      color: '#DD0008',
    ),
    TajweedRule(
      id: 'ikhafa',
      key: TajweedRuleKey.ikhfa,
      ruleLetters: '(ت,ث,ج,د,ذ,ز,س,ش,ص,ض,ط,ظ,ف,ق,ك) < (نْ or ـًـٍـٌ)',
      examples:
          "فِى قُلُوبِه[ِم م](idgham_shafawi)َّرَ[ضٌ ف](ikhafa)َزَادَهُمُ [ٱ](ham_wasl)للَّهُ مَرَ[ضًا‌ۖ و](idgham_ghunnah)َلَهُمْ عَذَابٌ أَلِي[مُۢ ب](iqlab)ِمَا كَانُو[اْ](slnt) يَكْذِب[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 10,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/nun-with-sukun-and-tanween/ikhfa',
      ],
      color: '#9400A8',
    ),
    TajweedRule(
      id: 'madda_obligatory_monfasel',
      key: TajweedRuleKey.maddaMunfasil,
      examples:
          "وَإِذَا قِيلَ لَهُمْ لَا تُفْسِدُو[اْ](slnt) فِى [ٱ](ham_wasl)لْأَرْضِ قَال[ُوٓ](madda_obligatory)[اْ](slnt) إِ[نّ](ghunnah)َمَا نَحْنُ مُصْلِح[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 11,
      links: [],
      color: '#2144C1',
    ),
    TajweedRule(
      id: 'madda_obligatory_mottasel',
      key: TajweedRuleKey.maddaMuttasil,
      examples:
          "أَل[َآ](madda_obligatory) إِ[نّ](ghunnah)َهُمْ هُمُ [ٱ](ham_wasl)لْمُفْسِدُونَ وَلَ[ـٰ](madda_normal)ك[ِن ل](idgham_wo_ghunnah)َّا يَشْعُر[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 12,
      links: [],
      color: '#2144C1',
    ),
    TajweedRule(
      id: 'idgham_ghunnah',
      key: TajweedRuleKey.idghamGhunnah,
      ruleLetters: '(ي، ن، م، و) < (نْ or ـًـٍـٌ)',
      examples:
          "يَ[ـٰٓ](madda_obligatory)أَيُّهَا [ٱ](ham_wasl)[ل](laam_shamsiyah)[نّ](ghunnah)َاسُ [ٱ](ham_wasl)تَّقُو[اْ](slnt) رَبَّكُمُ [ٱ](ham_wasl)لَّذِى خَلَقَك[ُم م](idgham_shafawi)ّ[ِن ن](idgham_ghunnah)َّفْ[سٍ و](idgham_wo_ghunnah)[َٲ](madda_normal)حِدَ[ةٍ و](idgham_ghunnah)َخَلَقَ مِنْهَا زَوْجَهَا وَبَثَّ مِنْهُمَا رِجَال[اً ك](ikhafa)َثِي[رًا و](idgham_ghunnah)َنِس[َا](madda_obligatory)ٓ[ءً‌ۚ و](idgham_ghunnah)َ[ٱ](ham_wasl)تَّقُو[اْ](slnt) [ٱ](ham_wasl)للَّهَ [ٱ](ham_wasl)لَّذِى تَس[َا](madda_obligatory)ٓءَلُونَ بِه[ِۦ](madda_normal) وَ[ٱ](ham_wasl)لْأَرْحَامَ‌ۚ إِ[نّ](ghunnah)َ [ٱ](ham_wasl)للَّهَ كَانَ عَلَيْكُمْ رَقِيبًا",
      surahNumber: 4,
      ayahNumber: 1,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/nun-with-sukun-and-tanween/idgham',
        'https://riwaqalquran.com/blog/what-is-idgham-in-tajweed/',
        'https://nooracademy.com/idghaam',
      ],
      color: '#169200',
    ),
    TajweedRule(
      id: 'ikhafa_shafawi',
      key: TajweedRuleKey.ikhfaShafawi,
      examples:
          "وَإِذَا لَقُو[اْ](slnt) [ٱ](ham_wasl)لَّذِينَ ءَامَنُو[اْ](slnt) قَال[ُوٓ](madda_obligatory)[اْ](slnt) ءَامَ[نّ](ghunnah)َا وَإِذَا خَلَوْ[اْ](slnt) إِلَىٰ شَيَ[ـٰ](madda_normal)طِينِهِمْ قَال[ُوٓ](madda_obligatory)[اْ](slnt) إِ[نّ](ghunnah)َا مَعَكُمْ إِ[نّ](ghunnah)َمَا نَحْنُ مُسْتَهْزِء[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 14,
      links: [
        'https://kalimah-center.com/ikhfaa-shafawi/',
        'https://rtrjax.wixsite.com/easytajweed/copy-of-chapter-17-hurooful-muqatta',
      ],
      color: '#D500B7',
    ),
    TajweedRule(
      id: 'idgham_shafawi',
      key: TajweedRuleKey.idghamShafawi,
      examples:
          "ٱللَّهُ يَسْتَهْزِئُ بِهِمْ وَيَمُدُّهُمْ فِى طُغْيَ[ـٰ](madda_normal)نِهِمْ يَعْمَه[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 15,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/mim-with-sukun',
        'https://rtrjax.wixsite.com/easytajweed/copy-of-chapter-17-hurooful-muqatta',
      ],
      color: '#26BFFD',
    ),
    TajweedRule(
      id: 'iqlab',
      key: TajweedRuleKey.iqlab,
      ruleLetters: '(ب) < (نْ or ـًـٍـٌ)',
      examples:
          "صُم[ُّۢ ب](iqlab)ُكْمٌ عُمْ[ىٌ ف](ikhafa)َهُمْ لَا يَرْجِع[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 18,
      links: ['https://bayanulquran-academy.com/iqlab-in-tajweed'],
      color: '#A1A1A1',
    ),
    TajweedRule(
      id: 'izhar',
      key: TajweedRuleKey.izhar,
      ruleLetters: '(ا,ح,خ,ع,غ,ه) < (نْ or ـًـٍـٌ)',
      ruleTip:
          'If a Noon Saakin or a Tanween نْ or ـًـٍـٌ is followed by any of throat letters ا,ح,خ,ع,غ,ه, the Noon Saakin or the Tanween is pronounced clearly without ġunnah',
      examples:
          "وَءَامِنُو[اْ](slnt) بِم[َآ](madda_obligatory) أَ[نز](ikhafa)َلْتُ مُصَدِّ[قًا ل](idgham_wo_ghunnah)ِّمَا مَعَكُمْ وَلَا تَكُون[ُوٓ](madda_obligatory)[اْ](slnt) أَوَّلَ كَافِ[رِۭ ب](iqlab)ِه[ِۦ](madda_normal)‌ۖ وَلَا تَشْتَرُو[اْ](slnt) بِـَٔـايَ[ـٰ](madda_normal)تِى ثَمَ[نًا ق](ikhafa)َلِيل[اً و](idgham_ghunnah)َإِيَّ[ـٰ](madda_normal)ىَ فَ[ٱ](ham_wasl)تَّق[ُو](madda_permissible)نِ",
      surahNumber: 2,
      ayahNumber: 41,
      links: [
        'https://mualim-alquran.com/en/iz%CC%A4haar-(noon-saakin-and-tanween)',
        'https://www.quranmyway.com/al-ith-haaral-haliqe/',
        'https://alphabet.quranacademy.org/en/lesson/tajweed/nun-with-sukun-and-tanween/izhar',
      ],
      color: '#AAAAAA',
    ),
    TajweedRule(
      id: 'tafkheem',
      key: TajweedRuleKey.tafkheem,
      examples:
          "يَكَادُ [ٱ](ham_wasl)لْبَرْقُ يَخْطَفُ أَ[بْ](qalaqah)صَ[ـٰ](madda_normal)رَهُمْ‌ۖ كُلَّم[َآ](madda_obligatory) أَض[َا](madda_obligatory)ٓءَ لَه[ُم م](idgham_shafawi)َّشَوْ[اْ](slnt) فِيهِ وَإِذ[َآ](madda_obligatory) أَظْلَمَ عَلَيْهِمْ قَامُو[اْ‌ۚ](slnt) وَلَوْ ش[َا](madda_obligatory)ٓءَ [ٱ](ham_wasl)للَّهُ لَذَهَبَ بِسَمْعِهِمْ وَأَ[بْ](qalaqah)صَ[ـٰ](madda_normal)رِهِمْ‌ۚ إِ[نّ](ghunnah)َ [ٱ](ham_wasl)للَّهَ عَلَىٰ كُلِّ ش[َىْءٍ ق](ikhafa)َد[ِي](madda_permissible)رٌ",
      surahNumber: 2,
      ayahNumber: 20,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/khuruful-istila',
        'https://www.abouttajweed.com/tajweed-rules/53-tafkheem-and-tarqeeq/57-tafkheem-and-tarqeeq-part-1',
      ],
      color: '#AAAAAA',
    ),
    TajweedRule(
      id: 'tarqeeq',
      key: TajweedRuleKey.tarqeeq,
      examples:
          "وَإِذْ قِيلَ لَهُمْ لَا تُفْسِدُو[اْ](slnt) فِى [ٱ](ham_wasl)لْأَرْضِ قَال[ُوٓ](madda_obligatory)[اْ](slnt) إِ[نّ](ghunnah)َمَا نَحْنُ مُصْلِح[ُو](madda_permissible)نَ",
      surahNumber: 2,
      ayahNumber: 11,
      links: [
        'https://alphabet.quranacademy.org/en/lesson/tajweed/khuruful-istila',
        'https://www.abouttajweed.com/tajweed-rules/53-tafkheem-and-tarqeeq/57-tafkheem-and-tarqeeq-part-1',
      ],
      color: '#AAAAAA',
    ),
    TajweedRule(
      id: 'madd_al_tamkeen',
      key: TajweedRuleKey.maddTamkeen,
      examples:
          "وَإِذْ قَالَ مُوسَ[ىٰٓ](madda_obligatory) لِقَوْمِه[ِۦ](madda_normal) يَ[ـٰ](madda_normal)قَوْمِ إِ[نّ](ghunnah)َكُمْ ظَلَمْتُمْ أَ[نف](ikhafa)ُسَك[ُم ب](ikhafa_shafawi)ِ[ٱ](ham_wasl)تِّخَاذِكُمُ [ٱ](ham_wasl)لْعِ[جْ](qalaqah)لَ فَتُوب[ُوٓ](madda_obligatory)[اْ](slnt) إِلَىٰ بَارِئِكُمْ فَ[ٱ](ham_wasl)[قْ](qalaqah)تُل[ُوٓ](madda_obligatory)[اْ](slnt) أَ[نف](ikhafa)ُسَكُمْ ذ[َٲ](madda_normal)لِكُمْ خَيْ[رٌ ل](idgham_wo_ghunnah)َّكُمْ عِ[ند](ikhafa)َ بَارِئِكُمْ فَتَابَ عَلَيْكُمْ‌ۚ إِ[نّ](ghunnah)َهُ[ۥ](madda_normal) هُوَ [ٱ](ham_wasl)[ل](laam_shamsiyah)تَّوَّابُ [ٱ](ham_wasl)[ل](laam_shamsiyah)رَّح[ِي](madda_permissible)مُ",
      surahNumber: 2,
      ayahNumber: 54,
      links: ['https://tajweed.me/2011/07/12/al-madd-al-tamkeen-tajweed-rule/'],
      color: '#AAAAAA',
    ),
  ];
}

extension TajweedStopSymbolKeyL10n on TajweedStopSymbolKey {
  String name(AppLocalizations l10n) {
    switch (this) {
      case TajweedStopSymbolKey.mustStop:
        return l10n.tajweedMustStop;
      case TajweedStopSymbolKey.betterToStop:
        return l10n.tajweedBetterToStop;
      case TajweedStopSymbolKey.pauseAtOne:
        return l10n.tajweedPauseAtOne;
      case TajweedStopSymbolKey.slightPause:
        return l10n.tajweedSlightPause;
      case TajweedStopSymbolKey.stopOrContinue:
        return l10n.tajweedStopOrContinue;
      case TajweedStopSymbolKey.dontStop:
        return l10n.tajweedDontStop;
      case TajweedStopSymbolKey.betterToContinue:
        return l10n.tajweedBetterToContinue;
    }
  }

  String meaning(AppLocalizations l10n) {
    switch (this) {
      case TajweedStopSymbolKey.mustStop:
        return l10n.tajweedMustStopMeaning;
      case TajweedStopSymbolKey.betterToStop:
        return l10n.tajweedBetterToStopMeaning;
      case TajweedStopSymbolKey.pauseAtOne:
        return l10n.tajweedPauseAtOneMeaning;
      case TajweedStopSymbolKey.slightPause:
        return l10n.tajweedSlightPauseMeaning;
      case TajweedStopSymbolKey.stopOrContinue:
        return l10n.tajweedStopOrContinueMeaning;
      case TajweedStopSymbolKey.dontStop:
        return l10n.tajweedDontStopMeaning;
      case TajweedStopSymbolKey.betterToContinue:
        return l10n.tajweedBetterToContinueMeaning;
    }
  }
}

extension TajweedRuleKeyL10n on TajweedRuleKey {
  String name(AppLocalizations l10n) {
    switch (this) {
      case TajweedRuleKey.hamzatAlWasl:
        return l10n.tajweedHamzatAlWasl;
      case TajweedRuleKey.laamShamsiyyah:
        return l10n.tajweedLaamShamsiyyah;
      case TajweedRuleKey.maddaNormal:
        return l10n.tajweedMaddaNormal;
      case TajweedRuleKey.maddaPermissible:
        return l10n.tajweedMaddaPermissible;
      case TajweedRuleKey.maddaNecessary:
        return l10n.tajweedMaddaNecessary;
      case TajweedRuleKey.idghamWoGhunnah:
        return l10n.tajweedIdghamWoGhunnah;
      case TajweedRuleKey.silent:
        return l10n.tajweedSilent;
      case TajweedRuleKey.ghunnah:
        return l10n.tajweedGhunnah;
      case TajweedRuleKey.qalqalah:
        return l10n.tajweedQalqalah;
      case TajweedRuleKey.ikhfa:
        return l10n.tajweedIkhfa;
      case TajweedRuleKey.maddaMunfasil:
        return l10n.tajweedMaddaMunfasil;
      case TajweedRuleKey.maddaMuttasil:
        return l10n.tajweedMaddaMuttasil;
      case TajweedRuleKey.idghamGhunnah:
        return l10n.tajweedIdghamGhunnah;
      case TajweedRuleKey.ikhfaShafawi:
        return l10n.tajweedIkhfaShafawi;
      case TajweedRuleKey.idghamShafawi:
        return l10n.tajweedIdghamShafawi;
      case TajweedRuleKey.iqlab:
        return l10n.tajweedIqlab;
      case TajweedRuleKey.izhar:
        return l10n.tajweedIzhar;
      case TajweedRuleKey.tafkheem:
        return l10n.tajweedTafkheem;
      case TajweedRuleKey.tarqeeq:
        return l10n.tajweedTarqeeq;
      case TajweedRuleKey.maddTamkeen:
        return l10n.tajweedMaddTamkeen;
    }
  }

  String description(AppLocalizations l10n) {
    switch (this) {
      case TajweedRuleKey.hamzatAlWasl:
        return l10n.tajweedHamzatAlWaslDesc;
      case TajweedRuleKey.laamShamsiyyah:
        return l10n.tajweedLaamShamsiyyahDesc;
      case TajweedRuleKey.maddaNormal:
        return l10n.tajweedMaddaNormalDesc;
      case TajweedRuleKey.maddaPermissible:
        return l10n.tajweedMaddaPermissibleDesc;
      case TajweedRuleKey.maddaNecessary:
        return l10n.tajweedMaddaNecessaryDesc;
      case TajweedRuleKey.idghamWoGhunnah:
        return l10n.tajweedIdghamWoGhunnahDesc;
      case TajweedRuleKey.silent:
        return l10n.tajweedSilentDesc;
      case TajweedRuleKey.ghunnah:
        return l10n.tajweedGhunnahDesc;
      case TajweedRuleKey.qalqalah:
        return l10n.tajweedQalqalahDesc;
      case TajweedRuleKey.ikhfa:
        return l10n.tajweedIkhfaDesc;
      case TajweedRuleKey.maddaMunfasil:
        return l10n.tajweedMaddaMunfasilDesc;
      case TajweedRuleKey.maddaMuttasil:
        return l10n.tajweedMaddaMuttasilDesc;
      case TajweedRuleKey.idghamGhunnah:
        return l10n.tajweedIdghamGhunnahDesc;
      case TajweedRuleKey.ikhfaShafawi:
        return l10n.tajweedIkhfaShafawiDesc;
      case TajweedRuleKey.idghamShafawi:
        return l10n.tajweedIdghamShafawiDesc;
      case TajweedRuleKey.iqlab:
        return l10n.tajweedIqlabDesc;
      case TajweedRuleKey.izhar:
        return l10n.tajweedIzharDesc;
      case TajweedRuleKey.tafkheem:
        return l10n.tajweedTafkheemDesc;
      case TajweedRuleKey.tarqeeq:
        return l10n.tajweedTarqeeqDesc;
      case TajweedRuleKey.maddTamkeen:
        return l10n.tajweedMaddTamkeenDesc;
    }
  }
}
