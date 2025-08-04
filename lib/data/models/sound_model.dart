/// نموذج بيانات الصوت
class SoundModel {
  /// المعرف الفريد للصوت
  final String id;
  
  /// اسم الصوت
  final String name;
  
  /// اسم الفنان أو المنشئ
  final String? artist;
  
  /// مدة الصوت بالثواني
  final double duration;
  
  /// رابط ملف الصوت
  final String audioUrl;
  
  /// رابط صورة الغلاف
  final String? coverUrl;
  
  /// عدد مرات استخدام الصوت
  final int usesCount;
  
  /// تاريخ إضافة الصوت
  final DateTime createdAt;
  
  /// إنشاء نموذج صوت جديد
  SoundModel({
    required this.id,
    required this.name,
    this.artist,
    required this.duration,
    required this.audioUrl,
    this.coverUrl,
    this.usesCount = 0,
    required this.createdAt,
  });
  
  /// إنشاء نموذج من JSON
  factory SoundModel.fromJson(Map<String, dynamic> json) {
    return SoundModel(
      id: json['id'],
      name: json['name'],
      artist: json['artist'],
      duration: json['duration']?.toDouble() ?? 0.0,
      audioUrl: json['audio_url'],
      coverUrl: json['cover_url'],
      usesCount: json['uses_count'] ?? 0,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
  
  /// تحويل النموذج إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'artist': artist,
      'duration': duration,
      'audio_url': audioUrl,
      'cover_url': coverUrl,
      'uses_count': usesCount,
      'created_at': createdAt.toIso8601String(),
    };
  }
  
  /// إنشاء نسخة معدلة من النموذج
  SoundModel copyWith({
    String? id,
    String? name,
    String? artist,
    double? duration,
    String? audioUrl,
    String? coverUrl,
    int? usesCount,
    DateTime? createdAt,
  }) {
    return SoundModel(
      id: id ?? this.id,
      name: name ?? this.name,
      artist: artist ?? this.artist,
      duration: duration ?? this.duration,
      audioUrl: audioUrl ?? this.audioUrl,
      coverUrl: coverUrl ?? this.coverUrl,
      usesCount: usesCount ?? this.usesCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}