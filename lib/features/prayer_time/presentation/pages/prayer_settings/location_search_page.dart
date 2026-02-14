import 'dart:async';

import 'package:flutter/material.dart';
import 'package:one_ummah/core/config/app_theme_color.dart';
import 'package:one_ummah/core/di/service_locator.dart';
import 'package:one_ummah/core/static/svg_path.dart';
import 'package:one_ummah/core/static/ui_const.dart';
import 'package:one_ummah/core/utils/adaptive_text_size.dart';
import 'package:one_ummah/core/utils/extensions/extensions.dart';
import 'package:one_ummah/features/prayer_time/data/datasources/location_search_data_source.dart';
import 'package:one_ummah/shared/components/inputs/user_input_field/src/user_input_field_widget.dart';
import 'package:one_ummah/shared/external_libs/svg_image.dart';

/// Page for searching and selecting a location for prayer times.
class LocationSearchPage extends StatefulWidget {
  const LocationSearchPage({super.key});

  @override
  State<LocationSearchPage> createState() => _LocationSearchPageState();
}

class _LocationSearchPageState extends State<LocationSearchPage> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  final LocationSearchDataSource _dataSource =
      locate<LocationSearchDataSource>();

  // Typing animation variables
  String _animatedHintText = 'Search countries...';
  String _currentHintText = '';
  bool _isTypingAnimation = true;
  int _charIndex = 0;
  Timer? _typingTimer;

  // Search state
  bool _isLoading = true;
  List<CountryData> _allCountries = [];
  List<CountryData> _filteredCountries = [];
  CountryData? _selectedCountry;
  List<CityData> _cities = [];
  List<CityData> _filteredCities = [];
  Timer? _debounceTimer;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _loadCountries();
    _startTypingAnimation();
  }

  @override
  void dispose() {
    _typingTimer?.cancel();
    _debounceTimer?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadCountries() async {
    setState(() => _isLoading = true);
    final countries = await _dataSource.getCountries();
    if (mounted) {
      setState(() {
        _allCountries = countries;
        _filteredCountries = countries;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadCities(CountryData country, {String? searchQuery}) async {
    setState(() => _isLoading = true);
    final cities = await _dataSource.searchCities(
      countrySlug: country.slug,
      near: searchQuery,
      limit: 50,
    );
    if (mounted) {
      setState(() {
        _cities = cities;
        _filteredCities = cities;
        _isLoading = false;
      });
    }
  }

  void _startTypingAnimation() {
    const typingSpeed = Duration(milliseconds: 100);
    const deletingSpeed = Duration(milliseconds: 50);
    const pauseAfterTyping = Duration(milliseconds: 1500);
    const pauseAfterDeleting = Duration(milliseconds: 500);

    void animateTyping() {
      if (!mounted) return;

      if (_isTypingAnimation) {
        if (_charIndex < _animatedHintText.length) {
          setState(() {
            _charIndex++;
            _currentHintText = _animatedHintText.substring(0, _charIndex);
          });
          _typingTimer = Timer(typingSpeed, animateTyping);
        } else {
          _typingTimer = Timer(pauseAfterTyping, () {
            if (!mounted) return;
            setState(() {
              _isTypingAnimation = false;
            });
            animateTyping();
          });
        }
      } else {
        if (_charIndex > 0) {
          setState(() {
            _charIndex--;
            _currentHintText = _animatedHintText.substring(0, _charIndex);
          });
          _typingTimer = Timer(deletingSpeed, animateTyping);
        } else {
          _typingTimer = Timer(pauseAfterDeleting, () {
            if (!mounted) return;
            setState(() {
              _isTypingAnimation = true;
            });
            animateTyping();
          });
        }
      }
    }

    animateTyping();
  }

  void _updateHintText(String text) {
    _typingTimer?.cancel();
    _charIndex = 0;
    _currentHintText = '';
    _animatedHintText = text;
    _isTypingAnimation = true;
    _startTypingAnimation();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase().trim();

    _debounceTimer?.cancel();

    if (_selectedCountry == null) {
      // Filter countries
      setState(() {
        if (query.isEmpty) {
          _filteredCountries = _allCountries;
        } else {
          _filteredCountries = _allCountries
              .where(
                (country) =>
                    country.name.toLowerCase().contains(query) ||
                    country.iso.toLowerCase().contains(query),
              )
              .toList();
        }
      });
    } else {
      // Search cities with debounce
      _debounceTimer = Timer(const Duration(milliseconds: 300), () {
        if (query.isEmpty) {
          setState(() => _filteredCities = _cities);
        } else {
          // Filter locally first
          setState(() {
            _filteredCities = _cities
                .where((city) => city.name.toLowerCase().contains(query))
                .toList();
          });
          // Then fetch from API with 'near' parameter for better results
          _loadCities(_selectedCountry!, searchQuery: query);
        }
      });
    }
  }

  void _selectCountry(CountryData country) {
    setState(() {
      _selectedCountry = country;
      _searchController.clear();
      _filteredCities = [];
    });
    _updateHintText('Search cities in ${country.name}...');
    _loadCities(country);
  }

  void _selectCity(CityData city) {
    Navigator.of(context).pop(city);
  }

  void _goBackToCountries() {
    setState(() {
      _selectedCountry = null;
      _cities = [];
      _filteredCities = [];
      _searchController.clear();
      _filteredCountries = _allCountries;
    });
    _updateHintText('Search countries...');
  }

  void _clearSearch() {
    _searchController.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchHeader(context, themeColor),
            if (_selectedCountry != null)
              _buildSelectedCountryHeader(context, themeColor),
            Expanded(
              child: _isLoading
                  ? _buildLoadingState(themeColor)
                  : _selectedCountry == null
                  ? _buildCountryList(context, themeColor)
                  : _buildCityList(context, themeColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchHeader(BuildContext context, AppThemeColor themeColor) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
      decoration: BoxDecoration(
        color: themeColor.cardBgColor,
        border: Border(
          bottom: BorderSide(color: themeColor.borderColor, width: 1),
        ),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (_selectedCountry != null) {
                _goBackToCountries();
              } else {
                context.navigatorPop();
              }
            },
            child: Container(
              padding: padding8,
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                size: twentyPx,
                color: themeColor.titleColor,
              ),
            ),
          ),
          gapW8,
          Expanded(
            child: UserInputField(
              textEditingController: _searchController,
              focusNode: _focusNode,
              hintText: _currentHintText,
              showPrefixIcon: true,
              prefixIconPath: SvgPath.icSearch,
              prefixIconColor: themeColor.subTitleColor,
              showSuffixIcon: _searchController.text.isNotEmpty,
              suffixIconPath: SvgPath.icClose,
              suffixIconColor: themeColor.subTitleColor,
              onTapSuffixIcon: _clearSearch,
              fillColor: themeColor.backgroundColor,
              borderColor: themeColor.borderColor,
              borderRadius: radius10,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: twelvePx,
                vertical: twelvePx,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectedCountryHeader(
    BuildContext context,
    AppThemeColor themeColor,
  ) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: twelvePx, vertical: twelvePx),
      color: themeColor.primaryColor.withValues(alpha: 0.1),
      child: Row(
        children: [
          Icon(
            Icons.flag_rounded,
            size: twentyPx,
            color: themeColor.primaryColor,
          ),
          gapW8,
          Expanded(
            child: Text(
              _selectedCountry!.name,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: context.bodyMediumFontSize,
                fontWeight: FontWeight.w600,
                color: themeColor.primaryColor,
              ),
            ),
          ),
          GestureDetector(
            onTap: _goBackToCountries,
            child: Container(
              padding: padding4,
              decoration: BoxDecoration(
                color: themeColor.primaryColor.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(fourPx),
              ),
              child: Icon(
                Icons.close_rounded,
                size: sixteenPx,
                color: themeColor.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoadingState(AppThemeColor themeColor) {
    return Center(
      child: CircularProgressIndicator(color: themeColor.primaryColor),
    );
  }

  Widget _buildCountryList(BuildContext context, AppThemeColor themeColor) {
    if (_filteredCountries.isEmpty) {
      return _buildEmptyState(context, themeColor, 'No countries found');
    }

    return ListView.separated(
      padding: paddingV8,
      itemCount: _filteredCountries.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        color: themeColor.borderColor,
        indent: sixteenPx,
        endIndent: sixteenPx,
      ),
      itemBuilder: (context, index) {
        final country = _filteredCountries[index];
        return _CountryListItem(
          country: country,
          onTap: () => _selectCountry(country),
        );
      },
    );
  }

  Widget _buildCityList(BuildContext context, AppThemeColor themeColor) {
    if (_filteredCities.isEmpty) {
      return _buildEmptyState(context, themeColor, 'No cities found');
    }

    return ListView.separated(
      padding: paddingV8,
      itemCount: _filteredCities.length,
      separatorBuilder: (context, index) => Divider(
        height: 1,
        color: themeColor.borderColor,
        indent: sixteenPx,
        endIndent: sixteenPx,
      ),
      itemBuilder: (context, index) {
        final city = _filteredCities[index];
        return _CityListItem(city: city, onTap: () => _selectCity(city));
      },
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    AppThemeColor themeColor,
    String message,
  ) {
    final theme = Theme.of(context);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgImage(
            SvgPath.icBoxSearch,
            width: eightyPx,
            height: eightyPx,
            color: themeColor.subTitleColor.withValues(alpha: 0.5),
          ),
          gapH16,
          Text(
            message,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: context.bodyMediumFontSize,
              color: themeColor.subTitleColor,
            ),
          ),
          gapH8,
          Text(
            'Try searching with a different keyword',
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: context.bodySmallFontSize,
              color: themeColor.subTitleColor.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class _CountryListItem extends StatelessWidget {
  const _CountryListItem({required this.country, required this.onTap});

  final CountryData country;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: paddingH12V12,
          child: Row(
            children: [
              Container(
                width: fortyPx,
                height: fortyPx,
                decoration: BoxDecoration(
                  color: themeColor.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    country.iso,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontSize: context.labelExtraSmallFontSize,
                      fontWeight: FontWeight.w600,
                      color: themeColor.primaryColor,
                    ),
                  ),
                ),
              ),
              gapW12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      country.name,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w500,
                        color: themeColor.titleColor,
                      ),
                    ),
                    gapH2,
                    Text(
                      'Capital: ${country.capitalName}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: context.bodySmallFontSize,
                        color: themeColor.subTitleColor,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: themeColor.subTitleColor,
                size: twentyFourPx,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CityListItem extends StatelessWidget {
  const _CityListItem({required this.city, required this.onTap});

  final CityData city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppThemeColor themeColor = context.colors;
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: paddingH12V12,
          child: Row(
            children: [
              Container(
                width: fortyPx,
                height: fortyPx,
                decoration: BoxDecoration(
                  color: themeColor.primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.location_on_rounded,
                  color: themeColor.primaryColor,
                  size: twentyPx,
                ),
              ),
              gapW12,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      city.displayName,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontSize: context.bodyMediumFontSize,
                        fontWeight: FontWeight.w500,
                        color: themeColor.titleColor,
                      ),
                    ),
                    gapH2,
                    Text(
                      city.countryName,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontSize: context.bodySmallFontSize,
                        color: themeColor.subTitleColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
