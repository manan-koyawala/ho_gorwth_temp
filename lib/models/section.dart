class Section {
  final int id;
  final String title;
  final List<Content> content;

  Section({required this.title, required this.content, required this.id});
  factory Section.fromJson(Map<String, dynamic> json) {
    return Section(
        title: json["title"],
        id: json["id"],
        content: (json["content"] as List)
            .map((element) => Content.fromJson(element))
            .toList());
  }
}

class Content {
  final int id;
  final String label;
  final String length;

  Content({required this.label, required this.id, required this.length});

  factory Content.fromJson(Map<String, dynamic> json) {
    return Content(
        label: json["label"], length: json["length"], id: json["id"]);
  }
}
