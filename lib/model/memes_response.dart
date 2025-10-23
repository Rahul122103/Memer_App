/// Top-level response
class MemeResponse {
  final bool success;
  final MemeData data;

  MemeResponse({required this.success, required this.data});

  factory MemeResponse.fromJson(Map<String, dynamic> json) {
    return MemeResponse(
      success: json['success'] as bool,
      data: MemeData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {'success': success, 'data': data.toJson()};
  }

  @override
  String toString() => 'MemeResponse(success: $success, data: $data)';
}

/// Inner data object containing the list of memes
class MemeData {
  final List<Meme> memes;

  MemeData({required this.memes});

  factory MemeData.fromJson(Map<String, dynamic> json) {
    final raw = json['memes'] as List<dynamic>? ?? <dynamic>[];
    return MemeData(
      memes: raw.map((e) => Meme.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'memes': memes.map((m) => m.toJson()).toList()};
  }

  @override
  String toString() => 'MemeData(memes: ${memes.length})';
}

/// Single meme item
class Meme {
  final String id;
  final String name;
  final String url;
  final int width;
  final int height;
  final int boxCount;
  final int captions;

  Meme({
    required this.id,
    required this.name,
    required this.url,
    required this.width,
    required this.height,
    required this.boxCount,
    required this.captions,
  });

  factory Meme.fromJson(Map<String, dynamic> json) {
    // Defensive parsing in case numbers come as strings
    int parseInt(dynamic value) {
      if (value is int) return value;
      if (value is String) return int.tryParse(value) ?? 0;
      return 0;
    }

    return Meme(
      id: json['id'] as String,
      name: json['name'] as String,
      url: json['url'] as String,
      width: parseInt(json['width']),
      height: parseInt(json['height']),
      boxCount: parseInt(json['box_count']),
      captions: parseInt(json['captions']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'width': width,
      'height': height,
      'box_count': boxCount,
      'captions': captions,
    };
  }

  @override
  String toString() => 'Meme(id: $id, name: $name)';
}
