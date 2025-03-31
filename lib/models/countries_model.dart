class CountriesModel {
  final List<GetCountriesWithCode> getCountriesWithCode;

  CountriesModel({required this.getCountriesWithCode});

  factory CountriesModel.fromJson(Map<String, dynamic> json) {
    return CountriesModel(
      getCountriesWithCode: json["getCountriesWithCode"] == null
          ? []
          : json["getCountriesWithCode"] == null
              ? []
              : List<GetCountriesWithCode>.from(json["getCountriesWithCode"]
                  .map((e) => GetCountriesWithCode.fromJson(e))),
    );
  }
}

class GetCountriesWithCode {
  final String id;
  final String countryName;
  final String countryStdCode;
  final String countryCode;
  final List<States> states;

  GetCountriesWithCode(
      {required this.id,
      required this.countryName,
      required this.countryStdCode,
      required this.countryCode,
      required this.states});

  factory GetCountriesWithCode.fromJson(Map<String, dynamic> json) {
    return GetCountriesWithCode(
      id: json["id"] ?? "",
      countryName: json["countryName"] ?? "",
      countryStdCode: json["countryStdCode"] ?? "",
      countryCode: json["countryCode"] ?? "",
      states: json["states"] == null
          ? []
          : List<States>.from(json["states"].map((e) => States.fromJson(e))),
    );
  }
}

class States {
  final String id;
  final String countryId;
  final String stateName;
  final String stateCode;
  final List<City> cities;

  States(
      {required this.id,
      required this.countryId,
      required this.stateName,
      required this.stateCode,
      required this.cities});

  factory States.fromJson(Map<String, dynamic> json) {
    return States(
      id: json["id"] ?? "",
      countryId: json["countryId"] ?? "",
      stateName: json["stateName"] ?? "",
      stateCode: json["stateCode"] ?? "",
      cities: json["cities"] == null
          ? []
          : List<City>.from(json["cities"].map((e) => City.fromJson(e))),
    );
  }
}

class City {
  final String id;
  final String stateId;
  final String cityName;

  City({required this.id, required this.stateId, required this.cityName});

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
        id: json["id"] ?? "",
        stateId: json["stateId"] ?? "",
        cityName: json["cityName"] ?? "");
  }
}
