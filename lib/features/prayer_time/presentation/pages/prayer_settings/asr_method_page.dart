import 'package:flutter/material.dart';
import 'package:one_ummah/features/prayer_time/presentation/widgets/prayer_settings/prayer_settings_widgets.dart';

/// Page for selecting Asr calculation method (Shafi/Hanafi).
class AsrMethodPage extends StatefulWidget {
  const AsrMethodPage({super.key, this.initialMethodId = 'shafi'});

  /// The initially selected method ID ('shafi' or 'hanafi')
  final String initialMethodId;

  @override
  State<AsrMethodPage> createState() => _AsrMethodPageState();
}

class _AsrMethodPageState extends State<AsrMethodPage> {
  late String _selectedId;

  static final List<SelectionOption<String>> _options = [
    const SelectionOption<String>(
      id: 'shafi',
      title: 'Shafi, Maliki, Hanbali',
      subtitle: 'Earlier Asr timing',
      description:
          'Commonly practiced in: Brunei, Indonesia, Jordan, Kuwait, Malaysia, '
          'North and West Africa, Palestine, Jordan, Qatar, Saudi Arabia, '
          'Singapore, Somalia, Southern Egypt, United Arab Emirates, Yemen, etc.',
    ),
    const SelectionOption<String>(
      id: 'hanafi',
      title: 'Hanafi',
      subtitle: 'Later Asr timing',
      description:
          'Commonly practiced in: Afghanistan, Balkans, Bangladesh, Central Asia, '
          'China, India, Iraq, Levant, Pakistan, Russia, Syria, Turkey, etc.',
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
    final displayName = id == 'hanafi' ? 'Hanafi' : 'Shafi, Maliki, Hanbali';
    Navigator.of(context).pop({'id': id, 'name': displayName});
  }

  @override
  Widget build(BuildContext context) {
    return BaseSelectionPage<String>(
      title: 'Asr Calculation Method',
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
        title: const Text('Asr Calculation'),
        content: const Text(
          'The Shafi, Maliki, and Hanbali schools calculate Asr when the shadow '
          'of an object equals its length plus its shadow at noon.\n\n'
          'The Hanafi school calculates Asr when the shadow equals twice the '
          'length of the object plus its shadow at noon, resulting in a later time.',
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
