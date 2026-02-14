import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/core/base/presentable_widget_builder.dart';
import 'package:one_ummah/core/config/app_color.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/qiblah/presentation/presenter/qiblah_presenter.dart';
import 'package:one_ummah/features/qiblah/presentation/presenter/qiblah_ui_state.dart';
import 'package:one_ummah/features/qiblah/presentation/widgets/compass_calibration_overlay.dart';
import 'package:one_ummah/features/qiblah/presentation/widgets/qiblah_compass_widget.dart';
import 'package:one_ummah/features/qiblah/presentation/widgets/qiblah_info_display.dart';

class QiblahCompassPage extends StatefulWidget {
  const QiblahCompassPage({super.key});

  @override
  State<QiblahCompassPage> createState() => _QiblahCompassPageState();
}

class _QiblahCompassPageState extends State<QiblahCompassPage> {
  late final QiblahPresenter _presenter;

  @override
  void initState() {
    super.initState();
    _presenter = loadPresenter(locate<QiblahPresenter>());
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return PresentableWidgetBuilder<QiblahPresenter>(
      presenter: _presenter,
      builder: () {
        final state = _presenter.currentUiState;

        return Scaffold(
          backgroundColor: themeColor.backgroundColor,
          appBar: AppBar(
            backgroundColor: AppColor.homeAppBarBgColor,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios, color: AppColor.white),
              onPressed: () => context.navigatorPop(),
            ),
            title: Text(
              'Qiblah Direction',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
            actions: [
              if (state.hasCompass && state.isCalibrationNeeded)
                IconButton(
                  icon: const Icon(Icons.tune, color: AppColor.white),
                  onPressed: _presenter.showCalibration,
                  tooltip: 'Calibrate Compass',
                ),
            ],
          ),
          body: Stack(
            children: [
              _buildContent(state, themeColor),
              if (state.showCalibrationOverlay)
                CompassCalibrationOverlay(
                  onDismiss: _presenter.hideCalibration,
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildContent(QiblahUiState state, AppThemeColor themeColor) {
    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppColor.homeAppBarBgColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(twentyFourPx),
                bottomRight: Radius.circular(twentyFourPx),
              ),
            ),
            child: Column(
              children: [
                gapH16,
                if (state.isAligned) _buildAlignedBadge(),
                gapH8,
                Text(
                  'Point your phone towards Qiblah',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColor.white.withValues(alpha: 0.9),
                    fontSize: fourteenPx,
                  ),
                ),
                gapH20,
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!state.hasCompass) _buildNoCompassMessage(themeColor),
                  QiblahCompassWidget(
                    compassHeading: state.compassRotation,
                    qiblahBearing: state.qiblahDirection?.bearingToKaaba ?? 0,
                    isAligned: state.isAligned,
                    size: MediaQuery.of(context).size.width * 0.75,
                  ),
                  gapH8,
                  if (!state.hasCompass)
                    Padding(
                      padding: paddingH20,
                      child: Text(
                        'Face ${state.qiblahDirection?.formattedBearing ?? ""} ${state.qiblahDirection?.cardinalDirection ?? ""}',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: themeColor.titleColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          Padding(
            padding: paddingH12,
            child: QiblahInfoDisplay(
              direction: state.qiblahDirection,
              accuracyLevel: state.accuracyLevel,
            ),
          ),
          gapH20,
        ],
      ),
    );
  }

  Widget _buildAlignedBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColor.successColor,
        borderRadius: radius20,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_circle, color: AppColor.white, size: 18),
          gapW8,
          Text(
            'Facing Qiblah',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColor.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoCompassMessage(AppThemeColor themeColor) {
    return Padding(
      padding: padding16,
      child: Container(
        padding: padding12,
        decoration: BoxDecoration(
          color: AppColor.warningColor.withValues(alpha: 0.1),
          borderRadius: radius12,
          border: Border.all(
            color: AppColor.warningColor.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.info_outline,
              color: AppColor.warningColor,
              size: 20,
            ),
            gapW12,
            Expanded(
              child: Text(
                'Your device does not have a compass sensor. Showing calculated Qiblah direction.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: themeColor.titleColor,
                  fontSize: twelvePx,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
