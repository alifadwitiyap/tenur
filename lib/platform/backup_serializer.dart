import 'dart:convert';

class BackupSerializer {
  static const schemaVersion = 1;
  String encode(Map<String, dynamic> data) {
    final body = <String, dynamic>{...data, 'schemaVersion': schemaVersion};
    return jsonEncode(
        <String, dynamic>{...body, 'integrity': _digest(jsonEncode(body))});
  }

  Map<String, dynamic> decode(String s) {
    final v = jsonDecode(s);
    if (v is! Map ||
        v['schemaVersion'] != schemaVersion ||
        v['integrity'] is! String) {
      throw const FormatException('Unsupported backup');
    }
    final body = Map<String, dynamic>.from(v)..remove('integrity');
    if (v['integrity'] != _digest(jsonEncode(body))) {
      throw const FormatException('Backup integrity check failed');
    }
    return body;
  }
}

String _digest(String s) {
  var h = 2166136261;
  for (final u in utf8.encode(s)) {
    h = ((h ^ u) * 16777619) & 0xffffffff;
  }
  return h.toRadixString(16);
}
