class DownloadCertificateQuery {
  static String getDownloadCertificateQuery(String course_id) {
    return """
    mutation {
      downloadCertificate(course_id: "$course_id") 
    }
    """;
  }
}
