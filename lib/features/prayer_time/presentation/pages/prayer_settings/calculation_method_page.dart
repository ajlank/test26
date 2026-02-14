import 'package:flutter/material.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/prayer_settings/prayer_settings_widgets.dart';

/// Calculation method data model
class CalculationMethod {
  const CalculationMethod({
    required this.id,
    required this.name,
    required this.fajrAngle,
    required this.ishaAngle,
    this.organization,
  });

  final String id;
  final String name;
  final double fajrAngle;
  final double ishaAngle;
  final String? organization;

  String get anglesDisplay => 'Fajr: $fajrAngle° / Isha\'a: $ishaAngle°';

  /// Convert to map for returning from navigation
  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'angles': anglesDisplay,
    'fajrAngle': fajrAngle,
    'ishaAngle': ishaAngle,
  };

  /// Find method by ID
  static CalculationMethod? findById(String id) {
    try {
      return allMethods.firstWhere((m) => m.id == id);
    } catch (_) {
      return null;
    }
  }

  /// All available calculation methods
  static const List<CalculationMethod> allMethods = [
    CalculationMethod(
      id: 'mwl',
      name: 'Muslim World League (MWL)',
      fajrAngle: 18.0,
      ishaAngle: 17.0,
      organization: 'Muslim World League',
    ),
    CalculationMethod(
      id: 'isna',
      name: 'Islamic Society of North America (ISNA)',
      fajrAngle: 15.0,
      ishaAngle: 15.0,
      organization: 'ISNA',
    ),
    CalculationMethod(
      id: 'egypt',
      name: 'Egyptian General Authority of Survey',
      fajrAngle: 19.5,
      ishaAngle: 17.5,
      organization: 'Egypt',
    ),
    CalculationMethod(
      id: 'makkah',
      name: 'Umm Al-Qura University, Makkah',
      fajrAngle: 18.5,
      ishaAngle: 90.0, // 90 min after Maghrib
      organization: 'Umm Al-Qura',
    ),
    CalculationMethod(
      id: 'karachi',
      name: 'University of Islamic Sciences, Karachi',
      fajrAngle: 18.0,
      ishaAngle: 18.0,
      organization: 'Karachi',
    ),
    CalculationMethod(
      id: 'tehran',
      name: 'Institute of Geophysics, Tehran',
      fajrAngle: 17.7,
      ishaAngle: 14.0,
      organization: 'Tehran',
    ),
    CalculationMethod(
      id: 'jafari',
      name: 'Shia Ithna-Ashari, Leva Institute, Qum',
      fajrAngle: 16.0,
      ishaAngle: 14.0,
      organization: 'Jafari',
    ),
    CalculationMethod(
      id: 'singapore',
      name: 'Majlis Ugama Islam Singapura',
      fajrAngle: 20.0,
      ishaAngle: 18.0,
      organization: 'Singapore',
    ),
    CalculationMethod(
      id: 'france',
      name: 'Union of Islamic Organisations of France',
      fajrAngle: 12.0,
      ishaAngle: 12.0,
      organization: 'France',
    ),
    CalculationMethod(
      id: 'turkey',
      name: 'Diyanet İşleri Başkanlığı, Turkey',
      fajrAngle: 18.0,
      ishaAngle: 17.0,
      organization: 'Turkey',
    ),
  ];
}

/// Page for selecting prayer time calculation method.
class CalculationMethodPage extends StatefulWidget {
  const CalculationMethodPage({super.key, this.initialMethodId = 'mwl'});

  /// The initially selected method ID
  final String initialMethodId;

  @override
  State<CalculationMethodPage> createState() => _CalculationMethodPageState();
}

class _CalculationMethodPageState extends State<CalculationMethodPage> {
  late String _selectedId;

  @override
  void initState() {
    super.initState();
    _selectedId = widget.initialMethodId;
  }

  void _onSelect(String id) {
    setState(() => _selectedId = id);
    // Pop with the selected method data
    final method = CalculationMethod.findById(id);
    if (method != null) {
      Navigator.of(context).pop(method.toMap());
    }
  }

  @override
  Widget build(BuildContext context) {
    final options = CalculationMethod.allMethods
        .map(
          (method) => SelectionOption<String>(
            id: method.id,
            title: method.name,
            subtitle: method.anglesDisplay,
          ),
        )
        .toList();

    return BaseSelectionPage<String>(
      title: 'Calculation Method',
      options: options,
      selectedId: _selectedId,
      onSelect: _onSelect,
      showInfoButton: true,
      onInfoTap: () => _showInfoDialog(context),
    );
  }

  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Calculation Methods'),
        content: const Text(
          'Different organizations use different angles for calculating Fajr and Isha prayer times. '
          'The angles determine when twilight begins (Fajr) and ends (Isha). '
          'Choose the method that is commonly used in your region or that your local mosque follows.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
