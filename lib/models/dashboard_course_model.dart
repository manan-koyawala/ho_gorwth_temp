class DashboardCoursesModel {
  final GetPublicCourses? getPublicCourses;

  DashboardCoursesModel({required this.getPublicCourses});

  factory DashboardCoursesModel.fromJson(Map<String, dynamic> json) {
    return DashboardCoursesModel(
      getPublicCourses: json["getPublicCourses"] == null
          ? null
          : GetPublicCourses.fromJson(json["getPublicCourses"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "getPublicCourses": getPublicCourses?.toJson(),
      };
}

class GetPublicCourses {
  final List<Records>? records;

  GetPublicCourses({required this.records});

  factory GetPublicCourses.fromJson(Map<String, dynamic> json) {
    return GetPublicCourses(
      records: json["records"] == null
          ? null
          : List<Records>.from(
              json["records"].map((record) => Records.fromJson(record)),
            ),
    );
  }

  Map<String, dynamic> toJson() => {
        "records": records?.map((record) => record.toJson()).toList(),
      };
}

class Records {
  final String id;
  final String name;
  final int amount;
  final int sellPrice;
  final CourseType courseType;
  final String costType;
  final CourseMode? courseMode;
  final CourseLevel? courseLevel;
  final List<Images> images;

  Records({
    required this.id,
    required this.name,
    required this.amount,
    required this.sellPrice,
    required this.costType,
    required this.courseType,
    this.courseMode,
    this.courseLevel,
    required this.images,
  });

  factory Records.fromJson(Map<String, dynamic> json) {
    var imagesList = json['images'] as List;
    List<Images> images =
        imagesList.map((imageJson) => Images.fromJson(imageJson)).toList();

    return Records(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      amount: json["amount"] ?? 0,
      sellPrice: json["sellPrice"] ?? 0,
      costType: json["costType"] ?? "FREE",
      courseType: CourseType.fromJson(json["courseType"]),
      courseMode: json["courseMode"] != null
          ? CourseMode.fromJson(json["courseMode"])
          : null,
      images: images,
      courseLevel: json["courseLevel"] != null
          ? CourseLevel.fromJson(json["courseLevel"])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "amount": amount,
        "sellPrice": sellPrice,
        "costType": costType,
        "courseType": courseType.toJson(),
        "courseMode": courseMode?.toJson(),
        "images": images.map((image) => image.toJson()).toList(),
      };
}

class CourseLevel {
  final String id;
  final String name;

  CourseLevel({required this.id, required this.name});

  factory CourseLevel.fromJson(Map<String, dynamic> json) {
    return CourseLevel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class CourseMode {
  final String id;
  final String name;

  CourseMode({required this.id, required this.name});

  factory CourseMode.fromJson(Map<String, dynamic> json) {
    return CourseMode(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}

class CourseType {
  final String name;
  final String slug;

  CourseType({required this.name, required this.slug});

  factory CourseType.fromJson(Map<String, dynamic> json) {
    return CourseType(
      name: json["name"] ?? "",
      slug: json["slug"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "name": name,
        "slug": slug,
      };
}

class Images {
  final String original;

  Images({required this.original});

  factory Images.fromJson(Map<String, dynamic> json) {
    return Images(
      original: json["original"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "original": original,
      };
}
