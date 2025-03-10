class CourseDetailsModel {
  final Records? getPublicCourseById;

  CourseDetailsModel({required this.getPublicCourseById});

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      getPublicCourseById: json["getPublicCourseById"] == null
          ? null
          : Records.fromJson(json["getPublicCourseById"]),
    );
  }

  Map<String, dynamic> toJson() => {
        "getPublicCourseById": getPublicCourseById?.toJson(),
      };
}

class Records {
  final String id;
  final String name;
  final String shortDescription;
  final String description;
  final bool hasCertificate;
  final bool hasQuiz;
  final String requirements;
  final int totalUserRatings;
  final double averageStarCount;
  final bool completed;
  final bool enrollmentStatus;
  final bool inCart;
  final int eligiblePercentageForCertificate;
  final int courseEnrollmentCount;
  final int ratingCounts;
  final double progressPercentage;

  final int amount;
  final int sellPrice;
  final CourseType courseType;
  final String costType;
  final CourseMode? courseMode;
  final CourseLevel? courseLevel;
  final List<CourseLanguages> courseLanguages;
  final List<Mentor> mentor;
  final List<Objectives> objectives;
  final List<CourseSkills> courseSkills;
  final List<Highlights> highlights;
  final String previewVideo;
  final List<CoursePreviewSection> section;

  final List<Images> images;

  Records({
    required this.section,
    required this.previewVideo,
    required this.highlights,
    required this.totalUserRatings,
    required this.averageStarCount,
    required this.completed,
    required this.enrollmentStatus,
    required this.inCart,
    required this.eligiblePercentageForCertificate,
    required this.courseEnrollmentCount,
    required this.ratingCounts,
    required this.progressPercentage,
    required this.courseSkills,
    required this.shortDescription,
    required this.objectives,
    required this.description,
    required this.hasCertificate,
    required this.hasQuiz,
    required this.requirements,
    required this.courseLevel,
    required this.courseLanguages,
    required this.mentor,
    required this.id,
    required this.name,
    required this.amount,
    required this.sellPrice,
    required this.costType,
    required this.courseType,
    required this.courseMode,
    required this.images,
  });

  factory Records.fromJson(Map<String, dynamic> json) {
    var imagesList = json['images'] as List;
    var mentorList = json['mentors'] as List;
    var objectiveList = json['objectives'] as List;
    var courseSkillList = json['courseSkills'] as List;
    var courseLanguagesList = json['courseLanguages'] as List;
    var highlightsList = json['highlights'] as List;
    var coursePreviwSectionsList = json['sections'] as List;
    List<Images> images =
        imagesList.map((imageJson) => Images.fromJson(imageJson)).toList();
    List<Mentor> mentors =
        mentorList.map((mentor) => Mentor.fromJson(mentor["mentor"])).toList();
    List<Objectives> objectivesList = objectiveList
        .map((objective) => Objectives.fromJson(objective))
        .toList();
    List<CourseSkills> courseSkillssList =
        courseSkillList.map((skill) => CourseSkills.fromJson(skill)).toList();
    List<CourseLanguages> courseLanguagessList = courseLanguagesList
        .map((language) => CourseLanguages.fromJson(language))
        .toList();
    List<Highlights> highlightssList = highlightsList
        .map((highlight) => Highlights.fromJson(highlight))
        .toList();
    List<CoursePreviewSection> coursePreviwSectionssList =
        coursePreviwSectionsList
            .map((s) => CoursePreviewSection.fromJson(s))
            .toList();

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
      shortDescription: json["shortDescription"] ?? "",
      description: json["description"] ?? "",
      hasCertificate: json["hasCertificate"] ?? false,
      hasQuiz: json["hasQuiz"] ?? false,
      requirements: json["requirements"],
      courseLevel: json["courseLevel"] == null
          ? null
          : CourseLevel.fromJson(json["courseLevel"]),
      courseLanguages: courseLanguagessList,
      mentor: mentors,
      objectives: objectivesList,
      courseSkills: courseSkillssList,
      totalUserRatings: json["totalUserRatings"] ?? 0,
      averageStarCount: json["averageStarCount"].toDouble() ?? 0.0,
      completed: json["completed"] ?? false,
      eligiblePercentageForCertificate:
          json["eligiblePercentageForCertificate"] ?? false,
      courseEnrollmentCount: json["courseEnrollmentCount"] ?? 0,
      enrollmentStatus: json["enrollmentStatus"] ?? false,
      inCart: json["InCart"] ?? false,
      progressPercentage: json["progressPercentage"].toDouble() ?? 0.0,
      ratingCounts: json["ratingCounts"] ?? 0,
      highlights: highlightssList,
      previewVideo: json["previewVideo"] ?? "",
      section: coursePreviwSectionssList,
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

class Highlights {
  final String highlightText;

  Highlights({required this.highlightText});

  factory Highlights.fromJson(Map<String, dynamic> json) {
    return Highlights(
      highlightText: json["highlightText"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "highlightText": highlightText,
      };
}

class Mentor {
  final String fullName;
  final String email;
  final List<UserProfile> userProfile;

  Mentor(
      {required this.fullName, required this.email, required this.userProfile});

  factory Mentor.fromJson(Map<String, dynamic> json) {
    var userProfileList = json["userProfile"] as List;
    List<UserProfile> userProfile = userProfileList
        .map((profile) => UserProfile.fromJson(profile))
        .toList();

    return Mentor(
      fullName: json["fullName"] ?? "",
      email: json["email"] ?? "",
      userProfile: userProfile,
    );
  }

  Map<String, dynamic> toJson() => {
        "fullName": fullName,
        "email": email,
        "userProfile": userProfile.map((profile) => profile.toJson()).toList()
      };
}

class UserProfile {
  final String userId;
  final String description;
  final String gender;
  final String image_url;

  UserProfile({
    required this.userId,
    required this.description,
    required this.gender,
    required this.image_url,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      userId: json["userId"] ?? "",
      description: json["description"] ?? "",
      gender: json["gender"] ?? "",
      image_url: json["imageUrl"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "description": description,
        "gender": gender,
        "imageUrl": image_url,
      };
}

class CourseSkills {
  final String id;
  final String name;
  final String slug;

  CourseSkills({required this.id, required this.name, required this.slug});

  factory CourseSkills.fromJson(Map<String, dynamic> json) {
    return CourseSkills(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      slug: json["slug"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
      };
}

class Objectives {
  final String objective;

  factory Objectives.fromJson(Map<String, dynamic> json) {
    return Objectives(
      objective: json["objective"] ?? "",
    );
  }

  Objectives({required this.objective});

  Map<String, dynamic> toJson() => {
        "objective": objective,
      };
}

class CourseLanguages {
  final String id;
  final String name;
  final String slug;

  CourseLanguages({required this.id, required this.name, required this.slug});

  factory CourseLanguages.fromJson(Map<String, dynamic> json) {
    return CourseLanguages(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      slug: json["slug"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
      };
}

class CourseLevel {
  final String id;
  final String name;
  final String slug;

  CourseLevel({required this.id, required this.name, required this.slug});

  factory CourseLevel.fromJson(Map<String, dynamic> json) {
    return CourseLevel(
      id: json["id"] ?? "",
      name: json["name"] ?? "",
      slug: json["slug"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "slug": slug,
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

// just showing the content of the particular course
class CoursePreviewSection {
  final bool completed;
  final String name;
  final String id;
  final String introduction;
  final String sortNumber;
  final List<CoursePreviewLesson> lessons;

  CoursePreviewSection({
    required this.completed,
    required this.name,
    required this.id,
    required this.introduction,
    required this.sortNumber,
    required this.lessons,
  });

  factory CoursePreviewSection.fromJson(Map<String, dynamic> json) {
    var lessonsList = json["lessons"] as List;
    List<CoursePreviewLesson> coursePreviewLessons = lessonsList
        .map((lesson) => CoursePreviewLesson.fromJson(lesson))
        .toList();

    return CoursePreviewSection(
      id: json["id"] ?? "",
      introduction: json["introduction"] ?? "",
      name: json["name"] ?? "",
      sortNumber: json["sortNumber"] ?? "",
      completed: json["completed"] ?? false,
      lessons: coursePreviewLessons,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "introduction": introduction,
        "name": name,
        "sortNumber": sortNumber,
      };
}

class CoursePreviewLesson {
  final String description;
  final double duration;
  final String id;
  final String introduction;
  final String name;
  final String type;
  final String sortNumber;

  CoursePreviewLesson({
    required this.description,
    required this.duration,
    required this.id,
    required this.introduction,
    required this.name,
    required this.type,
    required this.sortNumber,
  });

  factory CoursePreviewLesson.fromJson(Map<String, dynamic> json) {
    return CoursePreviewLesson(
      description: json["description"] ?? "",
      duration: json["duration"] == null ? 0.0 : json["duration"].toDouble(),
      id: json["id"] ?? "",
      introduction: json["introduction"] ?? "",
      name: json["name"] ?? "",
      type: json["type"] ?? "",
      sortNumber: json["sortNumber"].toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        "description": description,
        "duration": duration,
        "id": id,
        "introduction": introduction,
        "name": name,
        "type": type,
        "sortNumber": sortNumber,
      };
}
