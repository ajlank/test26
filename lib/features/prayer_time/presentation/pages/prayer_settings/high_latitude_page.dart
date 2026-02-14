import 'package:flutter/material.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/prayer_settings/prayer_settings_widgets.dart';

/// High latitude method data with ID and display name mapping
class HighLatitudeMethod {
  const HighLatitudeMethod({required this.id, required this.name});

  final String id;
  final String name;

  static const List<HighLatitudeMethod> allMethods = [
    HighLatitudeMethod(id: 'none', name: 'None'),
    HighLatitudeMethod(id: 'angle', name: 'Angle-based method'),
    HighLatitudeMethod(id: 'middle', name: 'Middle of the night'),
    HighLatitudeMethod(id: 'seventh', name: 'One-seventh of the night'),
  ];

  static String getNameById(String id) {
    return allMethods
        .firstWhere(
          (m) => m.id == id,
          orElse: () =>
              const HighLatitudeMethod(id: 'angle', name: 'Angle-based method'),
        )
        .name;
  }
}

/// Page for selecting high latitude adjustment method.
class HighLatitudePage extends StatefulWidget {
  const HighLatitudePage({super.key, this.initialMethodId = 'angle'});

  /// The initially selected method ID
  final String initialMethodId;

  @override
  State<HighLatitudePage> createState() => _HighLatitudePageState();
}

class _HighLatitudePageState extends State<HighLatitudePage> {
  late String _selectedId;

  static final List<SelectionOption<String>> _options = [
    const SelectionOption<String>(
      id: 'none',
      title: 'None',
      subtitle: 'No adjustment',
      description:
          'Use this if you live in a region where the sun rises and sets '
          'normally throughout the year (latitudes below 48°).',
    ),
    const SelectionOption<String>(
      id: 'angle',
      title: 'Angle-based method',
      subtitle: 'Recommended for most high latitude locations',
      description:
          'This method divides the night into portions based on the angle '
          'used for Fajr/Isha. It provides reasonable prayer times even when '
          'twilight persists throughout the night.',
    ),
    const SelectionOption<String>(
      id: 'middle',
      title: 'Middle of the night',
      subtitle: 'Fajr and Isha at middle of night',
      description:
          'Fajr is set at the middle of the night, and Isha is set at the '
          'middle point between Maghrib and midnight. Suitable for extreme latitudes.',
    ),
    const SelectionOption<String>(
      id: 'seventh',
      title: 'One-seventh of the night',
      subtitle: 'Traditional method',
      description:
          'Fajr is set at one-seventh of the night before Fajr, and Isha is '
          'set at one-seventh of the night after Maghrib. Based on the hadith '
          'about the night being divided into seven parts.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedId = widget.initialMethodId;
  }

  void _onSelect(String id) {
    setState(() => _selectedId = id);
    // Pop with the selected method ID and display name
    final name = HighLatitudeMethod.getNameById(id);
    Navigator.of(context).pop({'id': id, 'name': name});
  }

  @override
  Widget build(BuildContext context) {
    return BaseSelectionPage<String>(
      title: 'High Latitude Adjustment',
      options: _options,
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
        title: const Text('High Latitude'),
        content: const Text(
          'In locations above 48° latitude, the sun may not go below the horizon '
          'far enough to produce true twilight during summer months. This makes '
          'it impossible to calculate Fajr and Isha using standard methods.\n\n'
          'High latitude adjustments provide alternative calculation methods '
          'for these extreme locations.',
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
