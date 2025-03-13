class DownloadCertificateModel {
  final String downloadCertificate;

  DownloadCertificateModel({required this.downloadCertificate});

  factory DownloadCertificateModel.fromJson(Map<String, dynamic> json) {
    return DownloadCertificateModel(
        downloadCertificate: json["downloadCertificate"]);
  }
}
