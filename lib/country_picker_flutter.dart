library csc_picker_plus;

import 'dart:developer';

import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import 'package:flutter/material.dart';

import 'dropdown_with_search.dart';
import 'model/select_status_model.dart';

enum Layout { vertical, horizontal }

enum CountryFlag { SHOW_IN_DROP_DOWN_ONLY, ENABLE, DISABLE }

enum Countrys {
  Afghanistan,
  Aland_Islands,
  Albania,
  Algeria,
  American_Samoa,
  Andorra,
  Angola,
  Anguilla,
  Antarctica,
  Antigua_And_Barbuda,
  Argentina,
  Armenia,
  Aruba,
  Australia,
  Austria,
  Azerbaijan,
  Bahamas_The,
  Bahrain,
  Bangladesh,
  Barbados,
  Belarus,
  Belgium,
  Belize,
  Benin,
  Bermuda,
  Bhutan,
  Bolivia,
  Bosnia_and_Herzegovina,
  Botswana,
  Bouvet_Island,
  Brazil,
  British_Indian_Ocean_Territory,
  Brunei,
  Bulgaria,
  Burkina_Faso,
  Burundi,
  Cambodia,
  Cameroon,
  Canada,
  Cape_Verde,
  Cayman_Islands,
  Central_African_Republic,
  Chad,
  Chile,
  China,
  Christmas_Island,
  Cocos_Keeling_Islands,
  Colombia,
  Comoros,
  Congo,
  Congo_The_Democratic_Republic_Of_The,
  Cook_Islands,
  Costa_Rica,
  Cote_D_Ivoire_Ivory_Coast,
  Croatia_Hrvatska,
  Cuba,
  Cyprus,
  Czech_Republic,
  Denmark,
  Djibouti,
  Dominica,
  Dominican_Republic,
  East_Timor,
  Ecuador,
  Egypt,
  El_Salvador,
  Equatorial_Guinea,
  Eritrea,
  Estonia,
  Ethiopia,
  Falkland_Islands,
  Faroe_Islands,
  Fiji_Islands,
  Finland,
  France,
  French_Guiana,
  French_Polynesia,
  French_Southern_Territories,
  Gabon,
  Gambia_The,
  Georgia,
  Germany,
  Ghana,
  Gibraltar,
  Greece,
  Greenland,
  Grenada,
  Guadeloupe,
  Guam,
  Guatemala,
  Guernsey_and_Alderney,
  Guinea,
  Guinea_Bissau,
  Guyana,
  Haiti,
  Heard_Island_and_McDonald_Islands,
  Honduras,
  Hong_Kong_S_A_R,
  Hungary,
  Iceland,
  India,
  Indonesia,
  Iran,
  Iraq,
  Ireland,
  Italy,
  Jamaica,
  Japan,
  Jersey,
  Jordan,
  Kazakhstan,
  Kenya,
  Kiribati,
  Korea_North,
  Korea_South,
  Kuwait,
  Kyrgyzstan,
  Laos,
  Latvia,
  Lebanon,
  Lesotho,
  Liberia,
  Libya,
  Liechtenstein,
  Lithuania,
  Luxembourg,
  Macau_S_A_R,
  Macedonia,
  Madagascar,
  Malawi,
  Malaysia,
  Maldives,
  Mali,
  Malta,
  Man_Isle_of,
  Marshall_Islands,
  Martinique,
  Mauritania,
  Mauritius,
  Mayotte,
  Mexico,
  Micronesia,
  Moldova,
  Monaco,
  Mongolia,
  Montenegro,
  Montserrat,
  Morocco,
  Mozambique,
  Myanmar,
  Namibia,
  Nauru,
  Nepal,
  Bonaire_Sint_Eustatius_and_Saba,
  Netherlands_The,
  New_Caledonia,
  New_Zealand,
  Nicaragua,
  Niger,
  Nigeria,
  Niue,
  Norfolk_Island,
  Northern_Mariana_Islands,
  Norway,
  Oman,
  Pakistan,
  Palau,
  Palestinian_Territory_Occupied,
  Panama,
  Papua_new_Guinea,
  Paraguay,
  Peru,
  Philippines,
  Pitcairn_Island,
  Poland,
  Portugal,
  Puerto_Rico,
  Qatar,
  Reunion,
  Romania,
  Russia,
  Rwanda,
  Saint_Helena,
  Saint_Kitts_And_Nevis,
  Saint_Lucia,
  Saint_Pierre_and_Miquelon,
  Saint_Vincent_And_The_Grenadines,
  Saint_Barthelemy,
  Saint_Martin_French_part,
  Samoa,
  San_Marino,
  Sao_Tome_and_Principe,
  Saudi_Arabia,
  Senegal,
  Serbia,
  Seychelles,
  Sierra_Leone,
  Singapore,
  Slovakia,
  Slovenia,
  Solomon_Islands,
  Somalia,
  South_Africa,
  South_Georgia,
  South_Sudan,
  Spain,
  Sri_Lanka,
  Sudan,
  Suriname,
  Svalbard_And_Jan_Mayen_Islands,
  Swaziland,
  Sweden,
  Switzerland,
  Syria,
  Taiwan,
  Tajikistan,
  Tanzania,
  Thailand,
  Togo,
  Tokelau,
  Tonga,
  Trinidad_And_Tobago,
  Tunisia,
  Turkey,
  Turkmenistan,
  Turks_And_Caicos_Islands,
  Tuvalu,
  Uganda,
  Ukraine,
  United_Arab_Emirates,
  United_Kingdom,
  United_States,
  United_States_Minor_Outlying_Islands,
  Uruguay,
  Uzbekistan,
  Vanuatu,
  Vatican_City_State_Holy_See,
  Venezuela,
  Vietnam,
  Virgin_Islands_British,
  Virgin_Islands_US,
  Wallis_And_Futuna_Islands,
  Western_Sahara,
  Yemen,
  Zambia,
  Zimbabwe,
  Kosovo,
  Curacao,
  Sint_Maarten_Dutch_part,
}

/// Enum for language selection for countries and states
enum CountryStateLanguage { arabic, englishOrNative }

/// Enum for language selection for cities
enum CityLanguage { native }

const Map<Countrys, int> Countries = {
  Countrys.Afghanistan: 0,
  Countrys.Aland_Islands: 1,
  Countrys.Albania: 2,
  Countrys.Algeria: 3,
  Countrys.American_Samoa: 4,
  Countrys.Andorra: 5,
  Countrys.Angola: 6,
  Countrys.Anguilla: 7,
  Countrys.Antarctica: 8,
  Countrys.Antigua_And_Barbuda: 9,
  Countrys.Argentina: 10,
  Countrys.Armenia: 11,
  Countrys.Aruba: 12,
  Countrys.Australia: 13,
  Countrys.Austria: 14,
  Countrys.Azerbaijan: 15,
  Countrys.Bahamas_The: 16,
  Countrys.Bahrain: 17,
  Countrys.Bangladesh: 18,
  Countrys.Barbados: 19,
  Countrys.Belarus: 20,
  Countrys.Belgium: 21,
  Countrys.Belize: 22,
  Countrys.Benin: 23,
  Countrys.Bermuda: 24,
  Countrys.Bhutan: 25,
  Countrys.Bolivia: 26,
  Countrys.Bosnia_and_Herzegovina: 27,
  Countrys.Botswana: 28,
  Countrys.Bouvet_Island: 29,
  Countrys.Brazil: 30,
  Countrys.British_Indian_Ocean_Territory: 31,
  Countrys.Brunei: 32,
  Countrys.Bulgaria: 33,
  Countrys.Burkina_Faso: 34,
  Countrys.Burundi: 35,
  Countrys.Cambodia: 36,
  Countrys.Cameroon: 37,
  Countrys.Canada: 38,
  Countrys.Cape_Verde: 39,
  Countrys.Cayman_Islands: 40,
  Countrys.Central_African_Republic: 41,
  Countrys.Chad: 42,
  Countrys.Chile: 43,
  Countrys.China: 44,
  Countrys.Christmas_Island: 45,
  Countrys.Cocos_Keeling_Islands: 46,
  Countrys.Colombia: 47,
  Countrys.Comoros: 48,
  Countrys.Congo: 49,
  Countrys.Congo_The_Democratic_Republic_Of_The: 50,
  Countrys.Cook_Islands: 51,
  Countrys.Costa_Rica: 52,
  Countrys.Cote_D_Ivoire_Ivory_Coast: 53,
  Countrys.Croatia_Hrvatska: 54,
  Countrys.Cuba: 55,
  Countrys.Cyprus: 56,
  Countrys.Czech_Republic: 57,
  Countrys.Denmark: 58,
  Countrys.Djibouti: 59,
  Countrys.Dominica: 60,
  Countrys.Dominican_Republic: 61,
  Countrys.East_Timor: 62,
  Countrys.Ecuador: 63,
  Countrys.Egypt: 64,
  Countrys.El_Salvador: 65,
  Countrys.Equatorial_Guinea: 66,
  Countrys.Eritrea: 67,
  Countrys.Estonia: 68,
  Countrys.Ethiopia: 69,
  Countrys.Falkland_Islands: 70,
  Countrys.Faroe_Islands: 71,
  Countrys.Fiji_Islands: 72,
  Countrys.Finland: 73,
  Countrys.France: 74,
  Countrys.French_Guiana: 75,
  Countrys.French_Polynesia: 76,
  Countrys.French_Southern_Territories: 77,
  Countrys.Gabon: 78,
  Countrys.Gambia_The: 79,
  Countrys.Georgia: 80,
  Countrys.Germany: 81,
  Countrys.Ghana: 82,
  Countrys.Gibraltar: 83,
  Countrys.Greece: 84,
  Countrys.Greenland: 85,
  Countrys.Grenada: 86,
  Countrys.Guadeloupe: 87,
  Countrys.Guam: 88,
  Countrys.Guatemala: 89,
  Countrys.Guernsey_and_Alderney: 90,
  Countrys.Guinea: 91,
  Countrys.Guinea_Bissau: 92,
  Countrys.Guyana: 93,
  Countrys.Haiti: 94,
  Countrys.Heard_Island_and_McDonald_Islands: 95,
  Countrys.Honduras: 96,
  Countrys.Hong_Kong_S_A_R: 97,
  Countrys.Hungary: 98,
  Countrys.Iceland: 99,
  Countrys.India: 100,
  Countrys.Indonesia: 101,
  Countrys.Iran: 102,
  Countrys.Iraq: 103,
  Countrys.Ireland: 104,
  Countrys.Italy: 106,
  Countrys.Jamaica: 107,
  Countrys.Japan: 108,
  Countrys.Jersey: 109,
  Countrys.Jordan: 110,
  Countrys.Kazakhstan: 111,
  Countrys.Kenya: 112,
  Countrys.Kiribati: 113,
  Countrys.Korea_North: 114,
  Countrys.Korea_South: 115,
  Countrys.Kuwait: 116,
  Countrys.Kyrgyzstan: 117,
  Countrys.Laos: 118,
  Countrys.Latvia: 119,
  Countrys.Lebanon: 120,
  Countrys.Lesotho: 121,
  Countrys.Liberia: 122,
  Countrys.Libya: 123,
  Countrys.Liechtenstein: 124,
  Countrys.Lithuania: 125,
  Countrys.Luxembourg: 126,
  Countrys.Macau_S_A_R: 127,
  Countrys.Macedonia: 128,
  Countrys.Madagascar: 129,
  Countrys.Malawi: 130,
  Countrys.Malaysia: 131,
  Countrys.Maldives: 132,
  Countrys.Mali: 133,
  Countrys.Malta: 134,
  Countrys.Man_Isle_of: 135,
  Countrys.Marshall_Islands: 136,
  Countrys.Martinique: 137,
  Countrys.Mauritania: 138,
  Countrys.Mauritius: 139,
  Countrys.Mayotte: 140,
  Countrys.Mexico: 141,
  Countrys.Micronesia: 142,
  Countrys.Moldova: 143,
  Countrys.Monaco: 144,
  Countrys.Mongolia: 145,
  Countrys.Montenegro: 146,
  Countrys.Montserrat: 147,
  Countrys.Morocco: 148,
  Countrys.Mozambique: 149,
  Countrys.Myanmar: 150,
  Countrys.Namibia: 151,
  Countrys.Nauru: 152,
  Countrys.Nepal: 153,
  Countrys.Bonaire_Sint_Eustatius_and_Saba: 154,
  Countrys.Netherlands_The: 155,
  Countrys.New_Caledonia: 156,
  Countrys.New_Zealand: 157,
  Countrys.Nicaragua: 158,
  Countrys.Niger: 159,
  Countrys.Nigeria: 160,
  Countrys.Niue: 161,
  Countrys.Norfolk_Island: 162,
  Countrys.Northern_Mariana_Islands: 163,
  Countrys.Norway: 164,
  Countrys.Oman: 165,
  Countrys.Pakistan: 166,
  Countrys.Palau: 167,
  Countrys.Palestinian_Territory_Occupied: 168,
  Countrys.Panama: 169,
  Countrys.Papua_new_Guinea: 170,
  Countrys.Paraguay: 171,
  Countrys.Peru: 172,
  Countrys.Philippines: 173,
  Countrys.Pitcairn_Island: 174,
  Countrys.Poland: 175,
  Countrys.Portugal: 176,
  Countrys.Puerto_Rico: 177,
  Countrys.Qatar: 178,
  Countrys.Reunion: 179,
  Countrys.Romania: 180,
  Countrys.Russia: 181,
  Countrys.Rwanda: 182,
  Countrys.Saint_Helena: 183,
  Countrys.Saint_Kitts_And_Nevis: 184,
  Countrys.Saint_Lucia: 185,
  Countrys.Saint_Pierre_and_Miquelon: 186,
  Countrys.Saint_Vincent_And_The_Grenadines: 187,
  Countrys.Saint_Barthelemy: 188,
  Countrys.Saint_Martin_French_part: 189,
  Countrys.Samoa: 190,
  Countrys.San_Marino: 191,
  Countrys.Sao_Tome_and_Principe: 192,
  Countrys.Saudi_Arabia: 193,
  Countrys.Senegal: 194,
  Countrys.Serbia: 195,
  Countrys.Seychelles: 196,
  Countrys.Sierra_Leone: 197,
  Countrys.Singapore: 198,
  Countrys.Slovakia: 199,
  Countrys.Slovenia: 200,
  Countrys.Solomon_Islands: 201,
  Countrys.Somalia: 202,
  Countrys.South_Africa: 203,
  Countrys.South_Georgia: 204,
  Countrys.South_Sudan: 205,
  Countrys.Spain: 206,
  Countrys.Sri_Lanka: 207,
  Countrys.Sudan: 208,
  Countrys.Suriname: 209,
  Countrys.Svalbard_And_Jan_Mayen_Islands: 210,
  Countrys.Swaziland: 211,
  Countrys.Sweden: 212,
  Countrys.Switzerland: 213,
  Countrys.Syria: 214,
  Countrys.Taiwan: 215,
  Countrys.Tajikistan: 216,
  Countrys.Tanzania: 217,
  Countrys.Thailand: 218,
  Countrys.Togo: 219,
  Countrys.Tokelau: 220,
  Countrys.Tonga: 221,
  Countrys.Trinidad_And_Tobago: 222,
  Countrys.Tunisia: 223,
  Countrys.Turkey: 224,
  Countrys.Turkmenistan: 225,
  Countrys.Turks_And_Caicos_Islands: 226,
  Countrys.Tuvalu: 227,
  Countrys.Uganda: 228,
  Countrys.Ukraine: 229,
  Countrys.United_Arab_Emirates: 230,
  Countrys.United_Kingdom: 231,
  Countrys.United_States: 232,
  Countrys.United_States_Minor_Outlying_Islands: 233,
  Countrys.Uruguay: 234,
  Countrys.Uzbekistan: 235,
  Countrys.Vanuatu: 236,
  Countrys.Vatican_City_State_Holy_See: 237,
  Countrys.Venezuela: 238,
  Countrys.Vietnam: 239,
  Countrys.Virgin_Islands_British: 240,
  Countrys.Virgin_Islands_US: 241,
  Countrys.Wallis_And_Futuna_Islands: 242,
  Countrys.Western_Sahara: 243,
  Countrys.Yemen: 244,
  Countrys.Zambia: 245,
  Countrys.Zimbabwe: 246,
  Countrys.Kosovo: 247,
  Countrys.Curacao: 248,
  Countrys.Sint_Maarten_Dutch_part: 249,
};

extension _PublicTranslator on String {
  String tr(CountryStateLanguage language) {
    bool isArabic = language == CountryStateLanguage.arabic;
    switch (this) {
      case "Search Country":
        if (isArabic) return "ابحث عن دولة";
        return "Search Country";
      case "Search State":
        if (isArabic) return "ابحث عن ولاية (منطقة)";
        return "Search State";
      case "Search City":
        if (isArabic) return "ابحث عن مدينة";
        return "Search City";
      case "Country":
        if (isArabic) return "الدولة";
        return "Country";
      case "State":
        if (isArabic) return "الولاية (المنطقة)";
        return "State";
      case "City":
        if (isArabic) return "المدينة";
        return "City";
      default:
        return this;
    }
  }
}

class CountryPicker extends StatefulWidget {
  /// Country Picker Constructor
  const CountryPicker({
    super.key,
    this.onCountryChanged,
    this.onStateChanged,
    this.onCityChanged,
    this.selectedItemStyle,
    this.dropdownHeadingStyle,
    this.dropdownItemStyle,
    this.dropdownDecoration,
    this.disabledDropdownDecoration,
    this.searchBarRadius,
    this.dropdownDialogRadius,
    this.flagState = CountryFlag.ENABLE,
    this.layout = Layout.horizontal,
    this.countryStateLanguage = CountryStateLanguage.englishOrNative,
    this.cityLanguage = CityLanguage.native,
    this.showStates = true,
    this.showCities = true,
    this.defaultCountry,
    this.currentCountry,
    this.currentState,
    this.currentCity,
    this.disableCountry = false,
    this.countrySearchPlaceholder = "Search Country",
    this.stateSearchPlaceholder = "Search State",
    this.citySearchPlaceholder = "Search City",
    this.countryDropdownLabel = "Country",
    this.stateDropdownLabel = "State",
    this.cityDropdownLabel = "City",
    this.countryFilter,
  });

  final ValueChanged<String>? onCountryChanged;
  final ValueChanged<String?>? onStateChanged;
  final ValueChanged<String?>? onCityChanged;

  final String? currentCountry;
  final String? currentState;
  final String? currentCity;

  final CountryStateLanguage countryStateLanguage;
  final CityLanguage cityLanguage;

  final bool disableCountry;

  ///Parameters to change style of CSC Picker
  final TextStyle? selectedItemStyle, dropdownHeadingStyle, dropdownItemStyle;
  final BoxDecoration? dropdownDecoration, disabledDropdownDecoration;
  final bool showStates, showCities;
  final CountryFlag flagState;
  final Layout layout;
  final double? searchBarRadius;
  final double? dropdownDialogRadius;

  final Countrys? defaultCountry;

  final String countrySearchPlaceholder;
  final String stateSearchPlaceholder;
  final String citySearchPlaceholder;

  final String countryDropdownLabel;
  final String stateDropdownLabel;
  final String cityDropdownLabel;

  final List<Countrys>? countryFilter;

  @override
  CountryPickerState createState() => CountryPickerState();
}

class CountryPickerState extends State<CountryPicker> {
  final List<String?> _cities = [];
  // final List<String?> _country = [];
  final List<Country?> _countryModels = [];
  // final List<String?> _states = [];
  final List<Region?> _statesModels = [];
  List<Countrys> _countryFilter = [];

  String _selectedCity = 'City';
  String? _selectedCountry;
  String _selectedState = 'State';
  // var responses;

  @override
  void initState() {
    super.initState();
    setDefaults();
    if (widget.countryFilter != null) {
      _countryFilter = widget.countryFilter!;
    }
    getCountries();
    _selectedCity = widget.cityDropdownLabel.tr(widget.countryStateLanguage);
    _selectedState = widget.stateDropdownLabel.tr(widget.countryStateLanguage);
  }

  Future<void> setDefaults() async {
    if (widget.currentCountry != null) {
      setState(() => _selectedCountry = widget.currentCountry);
      if (widget.showStates) await getStates();
    }

    if (widget.currentState != null) {
      setState(() => _selectedState = widget.currentState!);
      if (widget.showCities) await getCities();
    }

    if (widget.currentCity != null) {
      setState(() => _selectedCity = widget.currentCity!);
    }
  }

  void _setDefaultCountry() {
    if (widget.defaultCountry != null) {
      log(_countryModels[Countries[widget.defaultCountry]!]?.name ?? '');
      _onSelectedCountry(
        _countryModels[Countries[widget.defaultCountry]!]!.name!,
      );
    }
  }

  ///Read JSON country data from assets
  Future<dynamic> getResponse() async {
    var res = await rootBundle.loadString(
      'packages/country_picker_flutter/lib/assets/countries.json',
    );
    return jsonDecode(res);
  }

  ///get countries from json response
  Future<List<Country?>> getCountries() async {
    _countryModels.clear();
    var countries = await getResponse() as List;
    if (_countryFilter.isNotEmpty) {
      for (var element in _countryFilter) {
        var result = countries[Countries[element]!];
        if (result != null) addCountryToList(result);
      }
    } else {
      for (var data in countries) {
        addCountryToList(data);
      }
    }
    _setDefaultCountry();

    if (widget.countryStateLanguage == CountryStateLanguage.arabic) {
      _countryModels.sort((a, b) => a!.nameAr!.compareTo(b?.nameAr ?? ''));
    } else {
      _countryModels.sort((a, b) => a!.name!.compareTo(b?.name ?? ''));
    }
    return _countryModels;
  }

  ///Add a country to country list
  void addCountryToList(data) {
    var model = Country();
    model.name = data['name'];
    model.nameAr = data['name_ar'];
    model.emoji = data['emoji'];

    // change the selectedCountry to corresponding name in the specified language
    if (model.name == _selectedCountry || model.nameAr == _selectedCountry) {
      _selectedCountry =
          widget.countryStateLanguage == CountryStateLanguage.arabic
          ? model.nameAr
          : model.name;
    }

    if (!mounted) return;
    setState(() {
      if (widget.flagState == CountryFlag.ENABLE ||
          widget.flagState == CountryFlag.SHOW_IN_DROP_DOWN_ONLY) {
        if (widget.countryStateLanguage == CountryStateLanguage.arabic) {
          model.nameAr = "${model.emoji!}    ${model.nameAr!}";
        } else {
          model.name = "${model.emoji!}    ${model.name!}";
        }
      }
      _countryModels.add(model);
    });
  }

  Future<List<Country>> getSelectedCountryData() async {
    // log(_selectedCountry ?? 'No Selected Country');
    var response = await getResponse();
    var country =
        widget.flagState == CountryFlag.ENABLE ||
            widget.flagState == CountryFlag.SHOW_IN_DROP_DOWN_ONLY
        ? response
              .map((map) => Country.fromJson(map))
              .where(
                (country) =>
                    country.emoji + "    " + country.name == _selectedCountry ||
                    country.emoji + "    " + country.nameAr == _selectedCountry,
              )
              .toList()
        : response
              .map((map) => Country.fromJson(map))
              .where(
                (country) =>
                    country.name == _selectedCountry ||
                    country.nameAr == _selectedCountry,
              )
              .toList();

    return country.cast<Country>();
  }

  ///get states from json response
  Future<List<Region?>> getStates() async {
    _statesModels.clear();
    var country = await getSelectedCountryData();
    var takeState = country.map((e) => e.state).toList();
    var states = takeState as List;
    // log("Selected States:  ${states}");

    for (var f in states) {
      if (!mounted) continue;
      setState(() {
        _statesModels.addAll(f);
      });
    }

    if (widget.countryStateLanguage == CountryStateLanguage.arabic) {
      _statesModels.sort((a, b) => a!.nameAr!.compareTo(b?.nameAr ?? ''));
    } else {
      _statesModels.sort((a, b) => a!.name!.compareTo(b!.name!));
    }
    return _statesModels;
  }

  ///get cities from json response
  Future<List<String?>> getCities() async {
    _cities.clear();
    var country = await getSelectedCountryData();
    var selectedStates = country.map((e) => e.state).toList();

    for (var selectedState in selectedStates) {
      var state = selectedState?.where((item) {
        var stateName =
            widget.countryStateLanguage == CountryStateLanguage.englishOrNative
            ? item.name
            : item.nameAr;
        return stateName == _selectedState;
      });
      // log('States Names: ${state?.first.toJson()}');
      var stateCities = state?.map((item) => item.city).toList();
      stateCities?.forEach((ci) {
        if (!mounted) return;
        setState(() {
          var citiesName = ci?.map((item) => item.name).toList();
          for (var cityName in citiesName ?? []) {
            //print(cityName.toString());
            _cities.add(cityName.toString());
          }
        });
      });
    }
    _cities.sort((a, b) => a!.compareTo(b!));
    return _cities;
  }

  /// get methods to catch newly selected country state and city and populate state based on country, and city based on state
  void _onSelectedCountry(String value) {
    if (!mounted) return;
    setState(() {
      if (widget.flagState == CountryFlag.SHOW_IN_DROP_DOWN_ONLY) {
        try {
          widget.onCountryChanged?.call(value.substring(6).trim());
        } catch (e) {
          log('Error: $e');
        }
      } else {
        widget.onCountryChanged?.call(value);
      }
      // code added in if condition
      if (value != _selectedCountry) {
        _statesModels.clear();
        _cities.clear();
        _selectedState = widget.stateDropdownLabel.tr(
          widget.countryStateLanguage,
        );
        _selectedCity = widget.cityDropdownLabel.tr(
          widget.countryStateLanguage,
        );
        if (widget.showStates) widget.onStateChanged?.call(null);
        if (widget.showCities) widget.onCityChanged?.call(null);
        _selectedCountry = value;
        if (widget.showStates) getStates();
      } else {
        if (widget.showStates) widget.onStateChanged?.call(_selectedState);
        if (widget.showCities) widget.onCityChanged?.call(_selectedCity);
      }
    });
  }

  void _onSelectedState(String value) {
    if (!mounted) return;
    setState(() {
      widget.onStateChanged?.call(value);
      //code added in if condition
      if (value != _selectedState) {
        _cities.clear();
        _selectedCity = widget.cityDropdownLabel.tr(
          widget.countryStateLanguage,
        );
        if (widget.showCities) widget.onCityChanged?.call(null);
        _selectedState = value;
        if (widget.showCities) getCities();
      } else {
        if (widget.showCities) widget.onCityChanged?.call(_selectedCity);
      }
    });
  }

  void _onSelectedCity(String value) {
    if (!mounted) return;
    setState(() {
      //code added in if condition
      if (value != _selectedCity) {
        _selectedCity = value;
        widget.onCityChanged?.call(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: widget.layout == Layout.vertical
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                countryDropdown(),
                widget.showStates ? const SizedBox(height: 10.0) : Container(),
                widget.showStates ? stateDropdown() : Container(),
                widget.showStates && widget.showCities
                    ? const SizedBox(height: 10.0)
                    : Container(),
                widget.showStates && widget.showCities
                    ? cityDropdown()
                    : Container(),
              ],
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Expanded(child: countryDropdown()),
                    widget.showStates
                        ? const SizedBox(width: 10.0)
                        : Container(),
                    widget.showStates
                        ? Expanded(child: stateDropdown())
                        : Container(),
                  ],
                ),
                const SizedBox(height: 10.0),
                widget.showStates && widget.showCities
                    ? cityDropdown()
                    : Container(),
              ],
            ),
    );
  }

  ///Country Dropdown Widget
  Widget countryDropdown() {
    return DropdownWithSearch(
      title: widget.countryDropdownLabel.tr(widget.countryStateLanguage),
      placeHolder: widget.countrySearchPlaceholder.tr(
        widget.countryStateLanguage,
      ),
      selectedItemStyle: widget.selectedItemStyle,
      dropdownHeadingStyle: widget.dropdownHeadingStyle,
      itemStyle: widget.dropdownItemStyle,
      decoration: widget.dropdownDecoration,
      disabledDecoration: widget.disabledDropdownDecoration,
      disabled: _countryModels.isEmpty || widget.disableCountry ? true : false,
      dialogRadius: widget.dropdownDialogRadius,
      searchBarRadius: widget.searchBarRadius,
      label: widget.countrySearchPlaceholder.tr(widget.countryStateLanguage),
      items: _countryModels.map((dropDownStringItem) {
        return dropDownStringItem;
      }).toList(),
      isArabic: widget.countryStateLanguage == CountryStateLanguage.arabic,
      selected:
          _selectedCountry ??
          widget.countryDropdownLabel.tr(widget.countryStateLanguage),
      //selected: _selectedCountry != null ? _selectedCountry : "Country",
      //onChanged: (value) => _onSelectedCountry(value),
      onChanged: (value) {
        log("countryChanged $value $_selectedCountry");
        if (value != null) {
          _onSelectedCountry(value);
        }
      },
    );
  }

  ///State Dropdown Widget
  Widget stateDropdown() {
    return DropdownWithSearch(
      title: widget.stateDropdownLabel.tr(widget.countryStateLanguage),
      placeHolder: widget.stateSearchPlaceholder.tr(
        widget.countryStateLanguage,
      ),
      disabled: _statesModels.isEmpty ? true : false,
      items: _statesModels.map((dropDownStringItem) {
        return dropDownStringItem;
      }).toList(),
      isArabic: widget.countryStateLanguage == CountryStateLanguage.arabic,
      selectedItemStyle: widget.selectedItemStyle,
      dropdownHeadingStyle: widget.dropdownHeadingStyle,
      itemStyle: widget.dropdownItemStyle,
      decoration: widget.dropdownDecoration,
      dialogRadius: widget.dropdownDialogRadius,
      searchBarRadius: widget.searchBarRadius,
      disabledDecoration: widget.disabledDropdownDecoration,
      selected: _selectedState,
      label: widget.stateSearchPlaceholder.tr(widget.countryStateLanguage),
      //onChanged: (value) => _onSelectedState(value),
      onChanged: (value) {
        //print("stateChanged $value $_selectedState");
        value != null
            ? _onSelectedState(value)
            : _onSelectedState(_selectedState);
      },
    );
  }

  ///City Dropdown Widget
  Widget cityDropdown() {
    return DropdownWithSearch(
      title: widget.cityDropdownLabel.tr(widget.countryStateLanguage),
      placeHolder: widget.citySearchPlaceholder.tr(widget.countryStateLanguage),
      disabled: _cities.isEmpty ? true : false,
      items: _cities.map((String? dropDownStringItem) {
        return dropDownStringItem;
      }).toList(),
      selectedItemStyle: widget.selectedItemStyle,
      dropdownHeadingStyle: widget.dropdownHeadingStyle,
      itemStyle: widget.dropdownItemStyle,
      decoration: widget.dropdownDecoration,
      dialogRadius: widget.dropdownDialogRadius,
      searchBarRadius: widget.searchBarRadius,
      disabledDecoration: widget.disabledDropdownDecoration,
      selected: _selectedCity,
      label: widget.citySearchPlaceholder.tr(widget.countryStateLanguage),
      //onChanged: (value) => _onSelectedCity(value),
      onChanged: (value) {
        //print("cityChanged $value $_selectedCity");
        value != null ? _onSelectedCity(value) : _onSelectedCity(_selectedCity);
      },
    );
  }
}
