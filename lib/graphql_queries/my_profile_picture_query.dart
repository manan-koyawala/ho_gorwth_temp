class MyProfilePictureQuery {
  static String setMyProfilePictureQuery(
    String name,
    String content,
  ) {
    return '''
    mutation {
      UpdateImage(
        imageUploadInput: { newImage: { name: "$name", content: "$content" } }
      )
    }
    ''';
  }
}
