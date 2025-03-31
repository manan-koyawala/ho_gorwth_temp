import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/base_url/base_url.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

class Repository {
  static HttpLink httpLink = HttpLink(BaseUrl.graphqlBaseUrl);

  static AuthLink authLink = AuthLink(
      getToken: () async => 'Bearer ${CommonSharedPreferences.getUserToken()}');

  static Link link = CommonSharedPreferences.getUserToken().isNotEmpty
      ? authLink.concat(httpLink)
      : httpLink;

  static GraphQLClient client = GraphQLClient(
      queryRequestTimeout: Duration(seconds: 100),
      link: link,
      cache: GraphQLCache(),
      defaultPolicies: DefaultPolicies(
        query: Policies(
            cacheReread: CacheRereadPolicy.ignoreAll,
            fetch: FetchPolicy.noCache),
        mutate: Policies(
            cacheReread: CacheRereadPolicy.ignoreAll,
            fetch: FetchPolicy.noCache),
      ));
  static updateData({bool useTempToken = false}) {
    if (useTempToken) {
      authLink = AuthLink(
          getToken: () async =>
              'Bearer ${CommonSharedPreferences.getUserTempToken()}');
      link = CommonSharedPreferences.getUserTempToken().isNotEmpty
          ? authLink.concat(httpLink)
          : httpLink;
    } else {
      authLink = AuthLink(
          getToken: () async =>
              'Bearer ${CommonSharedPreferences.getUserToken()}');
      link = CommonSharedPreferences.getUserToken().isNotEmpty
          ? authLink.concat(httpLink)
          : httpLink;
    }

    client = GraphQLClient(
        link: link,
        cache: GraphQLCache(),
        queryRequestTimeout: Duration(seconds: 100),
        defaultPolicies: DefaultPolicies(
          query: Policies(
              cacheReread: CacheRereadPolicy.ignoreAll,
              fetch: FetchPolicy.noCache),
          mutate: Policies(
              cacheReread: CacheRereadPolicy.ignoreAll,
              fetch: FetchPolicy.noCache),
        ));
  }

  static setProfileImgUrl(imageUrl) {}
}
