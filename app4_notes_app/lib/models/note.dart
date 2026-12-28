class Note {
  Note({required this.title, required this.body, required this.time,
      this.done = false, this.pinned = false});
  String title;
  String body;
  DateTime time;
  bool done;
  bool pinned;

  Map<String, dynamic> toJson() => {
        'title': title, 'body': body, 'time': time.toIso8601String(),
        'done': done, 'pinned': pinned,
      };

  factory Note.fromJson(Map<String, dynamic> j) => Note(
        title: j['title'], body: j['body'], time: DateTime.parse(j['time']),
        done: j['done'], pinned: j['pinned']);
}
