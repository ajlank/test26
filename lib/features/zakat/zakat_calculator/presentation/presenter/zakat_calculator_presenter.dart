import 'package:flutter/material.dart';
import 'package:one_ummah/core/base/base_presenter.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/data/datasources/nisab_data_source.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/data/repositories/nisab_repository.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_calculator_ui_state.dart';
import 'package:one_ummah/features/zakat/zakat_calculator/presentation/presenter/zakat_pdf_generator.dart';

/// Field configuration for Zakat Calculator input fields
class ZakatFieldConfig {
  const ZakatFieldConfig({required this.label, required this.controller});

  final String label;
  final TextEditingController controller;
}

/// Step metadata containing title, subtitle, and fields
class ZakatStepMetadata {
  const ZakatStepMetadata({
    required this.title,
    required this.fields,
    this.subtitle = '',
  });

  final String title;
  final String subtitle;
  final List<ZakatFieldConfig> fields;
}

class ZakatCalculatorPresenter extends BasePresenter<ZakatCalculatorUiState>
    with CommonPresenterMixin<ZakatCalculatorUiState> {
  final NisabRepository _nisabRepository;

  ZakatCalculatorPresenter(this._nisabRepository);

  @override
  final Obs<ZakatCalculatorUiState> uiState = Obs(
    ZakatCalculatorUiState.initial(),
  );

  @override
  ZakatCalculatorUiState get currentUiState => uiState.value;

  NisabData? _nisabData;

  @override
  void onInit() {
    super.onInit();
    _fetchNisabData();
  }

  Future<void> _fetchNisabData() async {
    uiState.value = currentUiState.copyWith(isLoading: true);
    try {
      _nisabData = await _nisabRepository.getNisabData();
      uiState.value = currentUiState.copyWith(
        isLoading: false,
        nisabValue: _nisabData!.nisabThreshold,
        goldPricePerGram: _nisabData!.goldPricePerGram,
        silverPricePerGram: _nisabData!.silverPricePerGram,
      );
    } catch (e) {
      uiState.value = currentUiState.copyWith(isLoading: false);
    }
  }

  // =========================================================
  // Input Controllers
  // =========================================================

  /// Step 1: Personal Assets Controllers
  final TextEditingController pGoldSilverController = TextEditingController();
  final TextEditingController pBankDepositsController = TextEditingController();
  final TextEditingController pSharesInsuranceController =
      TextEditingController();
  final TextEditingController pForeignCurrencyController =
      TextEditingController();

  /// Step 2: Business Assets (Sole Proprietorship) Controllers
  final TextEditingController sGoldSilverController = TextEditingController();
  final TextEditingController sBankDepositsController = TextEditingController();
  final TextEditingController sSharesInsuranceController =
      TextEditingController();
  final TextEditingController sForeignCurrencyController =
      TextEditingController();

  /// Step 3: Joint Proprietorship/Partnership Controllers
  final TextEditingController jGoldSilverController = TextEditingController();
  final TextEditingController jBankDepositsController = TextEditingController();
  final TextEditingController jSharesInsuranceController =
      TextEditingController();
  final TextEditingController jForeignCurrencyController =
      TextEditingController();

  /// Step 4: Zakatable assets invested Controller
  final TextEditingController iInvestedAssetsController =
      TextEditingController();

  // =========================================================
  // Step Field Configurations
  // =========================================================

  /// Get field configurations for Step 1: Personal Assets
  List<ZakatFieldConfig> getPersonalAssetsFields() {
    return [
      ZakatFieldConfig(
        label: 'Precious Ornaments: Gold and Silver',
        controller: pGoldSilverController,
      ),
      ZakatFieldConfig(
        label: 'Bank Deposits: Fixed, Savings, Current, etc.',
        controller: pBankDepositsController,
      ),
      ZakatFieldConfig(
        label: 'Shares, Savings, Insurance',
        controller: pSharesInsuranceController,
      ),
      ZakatFieldConfig(
        label: 'Foreign Currency, FC Account',
        controller: pForeignCurrencyController,
      ),
    ];
  }

  /// Get field configurations for Step 2: Business Sole Proprietorship
  List<ZakatFieldConfig> getBusinessSoleFields() {
    return [
      ZakatFieldConfig(
        label: 'Precious Ornaments: Gold and Silver',
        controller: sGoldSilverController,
      ),
      ZakatFieldConfig(
        label: 'Bank Deposits: Fixed, Savings, Current, etc.',
        controller: sBankDepositsController,
      ),
      ZakatFieldConfig(
        label: 'Shares, Savings, Insurance',
        controller: sSharesInsuranceController,
      ),
      ZakatFieldConfig(
        label: 'Foreign Currency, FC Account',
        controller: sForeignCurrencyController,
      ),
    ];
  }

  /// Get field configurations for Step 3: Joint Proprietorship
  List<ZakatFieldConfig> getJointProprietorshipFields() {
    return [
      ZakatFieldConfig(
        label: 'Precious Ornaments: Gold and Silver',
        controller: jGoldSilverController,
      ),
      ZakatFieldConfig(
        label: 'Bank Deposits: Fixed, Savings, Current, etc.',
        controller: jBankDepositsController,
      ),
      ZakatFieldConfig(
        label: 'Shares, Savings, Insurance',
        controller: jSharesInsuranceController,
      ),
      ZakatFieldConfig(
        label: 'Foreign Currency, FC Account',
        controller: jForeignCurrencyController,
      ),
    ];
  }

  /// Get field configuration for Step 4: Assets Invested
  List<ZakatFieldConfig> getAssetsInvestedFields() {
    return [
      ZakatFieldConfig(
        label: 'Zakatable assets invested in industry/business',
        controller: iInvestedAssetsController,
      ),
    ];
  }

  // =========================================================
  // Calculation Methods
  // =========================================================

  double _parseValue(TextEditingController controller) {
    final text = controller.text.trim();
    if (text.isEmpty) return 0.0;
    return double.tryParse(text.replaceAll(',', '')) ?? 0.0;
  }

  double get personalAssetsTotal =>
      _parseValue(pGoldSilverController) +
      _parseValue(pBankDepositsController) +
      _parseValue(pSharesInsuranceController) +
      _parseValue(pForeignCurrencyController);

  double get businessSoleTotal =>
      _parseValue(sGoldSilverController) +
      _parseValue(sBankDepositsController) +
      _parseValue(sSharesInsuranceController) +
      _parseValue(sForeignCurrencyController);

  double get jointProprietorshipTotal =>
      _parseValue(jGoldSilverController) +
      _parseValue(jBankDepositsController) +
      _parseValue(jSharesInsuranceController) +
      _parseValue(jForeignCurrencyController);

  double get investedAssetsTotal => _parseValue(iInvestedAssetsController);

  double get totalZakatableWealth =>
      personalAssetsTotal +
      businessSoleTotal +
      jointProprietorshipTotal +
      investedAssetsTotal;

  void calculateZakat() {
    const double zakatRate = 0.025;
    final double nisabValue = currentUiState.nisabValue;

    final double totalWealth = totalZakatableWealth;
    final double zakatAmount = totalWealth >= nisabValue
        ? totalWealth * zakatRate
        : 0.0;

    uiState.value = currentUiState.copyWith(
      zakatableWealth: totalWealth,
      totalZakat: zakatAmount,
    );
  }

  /// Get step metadata by step type
  ZakatStepMetadata getStepMetadata(ZakatStep step) {
    switch (step) {
      case ZakatStep.personalAssets:
        return ZakatStepMetadata(
          title: 'Personal Assets',
          subtitle: 'Please fill your asset information.',
          fields: getPersonalAssetsFields(),
        );
      case ZakatStep.businessSoleProprietorship:
        return ZakatStepMetadata(
          title: 'Business Assets (Sole Proprietorship)',
          subtitle: 'Please fill your asset information.',
          fields: getBusinessSoleFields(),
        );
      case ZakatStep.jointProprietorship:
        return ZakatStepMetadata(
          title:
              'Joint Proprietorship/Partnership Business Account (Your Share)',
          subtitle: 'Please fill your asset information.',
          fields: getJointProprietorshipFields(),
        );
      case ZakatStep.zakatableAssetsInvested:
        return ZakatStepMetadata(
          title: 'Zakatable assets invested in industry/business',
          subtitle: 'Please fill your asset information.',
          fields: getAssetsInvestedFields(),
        );
      case ZakatStep.resultScreen:
      case ZakatStep.entireReport:
        return ZakatStepMetadata(title: '', subtitle: '', fields: []);
    }
  }

  // =========================================================
  // Animation Queue System
  // =========================================================

  /// Flag to track if animation is currently running
  bool _isAnimating = false;

  /// Queue to store pending navigation requests
  final List<VoidCallback> _navigationQueue = [];

  /// Process navigation queue sequentially
  void _processNavigationQueue() {
    if (_navigationQueue.isEmpty || _isAnimating) {
      return;
    }

    _isAnimating = true;
    final callback = _navigationQueue.removeAt(0);
    callback();

    // Wait for animation to complete before processing next
    Future.delayed(const Duration(milliseconds: 300), () {
      _isAnimating = false;
      _processNavigationQueue(); // Process next in queue
    });
  }

  /// Move to the next step
  void nextStep() {
    _navigationQueue.add(() {
      final ZakatStep current = currentUiState.currentStep;
      ZakatStep nextStep;

      switch (current) {
        case ZakatStep.personalAssets:
          nextStep = ZakatStep.businessSoleProprietorship;
          break;
        case ZakatStep.businessSoleProprietorship:
          nextStep = ZakatStep.jointProprietorship;
          break;
        case ZakatStep.jointProprietorship:
          nextStep = ZakatStep.zakatableAssetsInvested;
          break;
        case ZakatStep.zakatableAssetsInvested:
          calculateZakat();
          nextStep = ZakatStep.resultScreen;
          break;
        case ZakatStep.resultScreen:
          nextStep = ZakatStep.entireReport;
          break;
        case ZakatStep.entireReport:
          return;
      }
      uiState.value = currentUiState.copyWith(
        currentStep: nextStep,
        shouldAnimate: true,
        isForward: true,
      );
    });

    _processNavigationQueue();
  }

  /// Move to the previous step
  void backStep() {
    _navigationQueue.add(() {
      final ZakatStep current = currentUiState.currentStep;
      ZakatStep previousStep;

      switch (current) {
        case ZakatStep.personalAssets:
          return;
        case ZakatStep.businessSoleProprietorship:
          previousStep = ZakatStep.personalAssets;
          break;
        case ZakatStep.jointProprietorship:
          previousStep = ZakatStep.businessSoleProprietorship;
          break;
        case ZakatStep.zakatableAssetsInvested:
          previousStep = ZakatStep.jointProprietorship;
          break;
        case ZakatStep.resultScreen:
          previousStep = ZakatStep.zakatableAssetsInvested;
          break;
        case ZakatStep.entireReport:
          previousStep = ZakatStep.resultScreen;
          break;
      }

      uiState.value = currentUiState.copyWith(
        currentStep: previousStep,
        shouldAnimate: true,
        isForward: false,
      );
    });

    _processNavigationQueue();
  }

  Future<void> downloadReport() async {
    final sections = [
      ZakatReportSection(
        title: 'Personal Assets',
        items: [
          ZakatReportItemData(
            label: 'Precious Ornaments: Gold, Silver, etc.',
            value: _parseValue(pGoldSilverController),
          ),
          ZakatReportItemData(
            label: 'Bank Deposits: Fixed, Savings, Current, etc.',
            value: _parseValue(pBankDepositsController),
          ),
          ZakatReportItemData(
            label: 'Shares, Savings, Insurance',
            value: _parseValue(pSharesInsuranceController),
          ),
          ZakatReportItemData(
            label: 'Foreign Currency, FC Account',
            value: _parseValue(pForeignCurrencyController),
          ),
        ],
      ),
      ZakatReportSection(
        title: 'Business Assets (Sole Proprietorship)',
        items: [
          ZakatReportItemData(
            label: 'Precious Ornaments: Gold, Silver, etc.',
            value: _parseValue(sGoldSilverController),
          ),
          ZakatReportItemData(
            label: 'Bank Deposits: Fixed, Savings, Current, etc.',
            value: _parseValue(sBankDepositsController),
          ),
          ZakatReportItemData(
            label: 'Shares, Savings, Insurance',
            value: _parseValue(sSharesInsuranceController),
          ),
          ZakatReportItemData(
            label: 'Foreign Currency, FC Account',
            value: _parseValue(sForeignCurrencyController),
          ),
        ],
      ),
      ZakatReportSection(
        title: 'Joint Proprietorship/Partnership (Your Share)',
        items: [
          ZakatReportItemData(
            label: 'Precious Ornaments: Gold, Silver, etc.',
            value: _parseValue(jGoldSilverController),
          ),
          ZakatReportItemData(
            label: 'Bank Deposits: Fixed, Savings, Current, etc.',
            value: _parseValue(jBankDepositsController),
          ),
          ZakatReportItemData(
            label: 'Shares, Savings, Insurance',
            value: _parseValue(jSharesInsuranceController),
          ),
          ZakatReportItemData(
            label: 'Foreign Currency, FC Account',
            value: _parseValue(jForeignCurrencyController),
          ),
        ],
      ),
      ZakatReportSection(
        title: 'Zakatable Assets Invested',
        items: [
          ZakatReportItemData(
            label: 'Assets invested in industry/business',
            value: _parseValue(iInvestedAssetsController),
          ),
        ],
      ),
    ];

    await ZakatPdfGenerator.generateAndSavePdf(
      sections: sections,
      totalWealth: currentUiState.zakatableWealth,
      totalZakat: currentUiState.totalZakat,
      nisabValue: currentUiState.nisabValue,
    );
  }
}
