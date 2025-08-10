class Note {
  int? id;
  String title;
  String content;
  DateTime lastModified;
  bool isStarred;
  int folderId; // 0 = root folder

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.lastModified,
    this.isStarred = false,
    this.folderId = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'lastModified': lastModified.millisecondsSinceEpoch,
      'isStarred': isStarred,
      'folderId': folderId,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      lastModified: DateTime.fromMillisecondsSinceEpoch(map['lastModified']),
      isStarred: map['isStarred'],
      folderId: map['folderId'],
    );
  }
}
