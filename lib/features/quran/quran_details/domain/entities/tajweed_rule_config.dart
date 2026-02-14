import 'package:flutter/material.dart';

enum TajweedRule {
  idghamWithGhunnah(1),
  idghamWithoutGhunnah(2),
  iqlab(3),
  izhar(4),
  ikhfa(5),
  meemIzhar(6),
  meemIdgham(7),
  maddMuttasil(8),
  maddMunfasil(9),
  maddAridh(10),
  maddLaazim(11),
  qalqalah(12),
  ghunnah(13),
  hamzatulWasl(14),
  hamzatulQat(15),
  idghamMutajanisayn(16),
  idghamMutaqaribayn(17),
  tafkhim(18);

  const TajweedRule(this.id);
  final int id;

  static TajweedRule? fromId(int id) {
    for (final rule in TajweedRule.values) {
      if (rule.id == id) return rule;
    }
    return null;
  }
}

class TajweedRuleConfig {
  const TajweedRuleConfig._();

  static const Map<TajweedRule, Color> ruleColors = {
    TajweedRule.izhar: Color(0xFFEF4444),
    TajweedRule.iqlab: Color(0xFF9333EA),
    TajweedRule.ikhfa: Color(0xFFEA580C),
    TajweedRule.idghamWithGhunnah: Color(0xFF16A34A),
    TajweedRule.idghamWithoutGhunnah: Color(0xFF0EA5E9),
    TajweedRule.meemIzhar: Color(0xFF14B8A6),
    TajweedRule.meemIdgham: Color(0xFF22C55E),
    TajweedRule.maddMuttasil: Color(0xFF8B5CF6),
    TajweedRule.maddMunfasil: Color(0xFFA78BFA),
    TajweedRule.maddAridh: Color(0xFF0EA5A6),
    TajweedRule.maddLaazim: Color(0xFFDB2777),
    TajweedRule.qalqalah: Color(0xFFB91C1C),
    TajweedRule.ghunnah: Color(0xFF0891B2),
    TajweedRule.hamzatulWasl: Color(0xFFCFD6DF),
    TajweedRule.hamzatulQat: Color(0xFF334155),
    TajweedRule.tafkhim: Color(0xFFB71BC0),
    TajweedRule.idghamMutajanisayn: Color(0xFF22C55E),
    TajweedRule.idghamMutaqaribayn: Color(0xFF84CC16),
  };

  static const Map<TajweedRule, String> ruleDisplayNames = {
    TajweedRule.idghamWithGhunnah: 'Idgham with Ghunnah',
    TajweedRule.idghamWithoutGhunnah: 'Idgham without Ghunnah',
    TajweedRule.iqlab: 'Iqlab (Sound conversion)',
    TajweedRule.izhar: 'Izhar (Clear pronunciation)',
    TajweedRule.ikhfa: 'Ikhfa (Hidden pronunciation)',
    TajweedRule.meemIzhar: 'Meem Izhar',
    TajweedRule.meemIdgham: 'Meem Idgham',
    TajweedRule.maddMuttasil: 'Madd Muttasil',
    TajweedRule.maddMunfasil: 'Madd Munfasil',
    TajweedRule.maddAridh: 'Madd Aridh',
    TajweedRule.maddLaazim: 'Madd Lazim',
    TajweedRule.qalqalah: 'Qalqalah (Echo sound)',
    TajweedRule.ghunnah: 'Ghunnah (Nasal sound)',
    TajweedRule.hamzatulWasl: 'Hamzatul Wasl',
    TajweedRule.hamzatulQat: 'Hamzatul Qat',
    TajweedRule.idghamMutajanisayn: 'Idgham Mutajanisayn',
    TajweedRule.idghamMutaqaribayn: 'Idgham Mutaqaribayn',
    TajweedRule.tafkhim: 'Tafkhim',
  };

  static Color getColorForRule(TajweedRule rule) {
    return ruleColors[rule] ?? const Color(0xFF000000);
  }

  static String getDisplayName(TajweedRule rule) {
    return ruleDisplayNames[rule] ?? 'Unknown';
  }
}
