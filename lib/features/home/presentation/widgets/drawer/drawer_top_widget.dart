import 'package:flutter/material.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/l10n/app_localizations.dart';

class DrawerTopWidget extends StatelessWidget {
  const DrawerTopWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final AppLocalizations l10n = context.l10n;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: screenWidth * 0.07),
      padding: const EdgeInsets.only(left: fifteenPx),
      child: Row(
        children: [
          // App Logo
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/images/app_logo.png',
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          gapW15,
          // App Name and Version
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.oneUmmah,
                style: theme.textTheme.headlineMedium!.copyWith(
                  fontSize: context.headlineMediumFontSize,
                ),
              ),

              gapH5,
              FutureBuilder<PackageInfo>(
                future: PackageInfo.fromPlatform(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Text(
                      l10n
                          .version(snapshot.data!.version)
                          .toLocalizedNumber(context),
                      style: theme.textTheme.bodySmall,
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ),
          const Spacer(),
          // Close button
          IconButton(
            splashColor: Colors.transparent,
            onPressed: () => Navigator.of(context).pop(),
            icon: Container(
              padding: padding4,
              decoration: BoxDecoration(
                color: context.colors.primaryColor10,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.close, size: 20, color: theme.primaryColor),
            ),
          ),
          gapW20,
        ],
      ),
    );
  }
}
