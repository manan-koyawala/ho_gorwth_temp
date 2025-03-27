class CountriesQuery {
  static String getCountriesQuery() {
    return """

    query {
      getCountriesWithCode {
        id
        countryName
        countryStdCode
        countryCode
        states {
          id
          countryId
          stateName
          stateCode
          cities{
            id
            stateId
            cityName
          }
        }
      }
    }

    """;
  }
}
