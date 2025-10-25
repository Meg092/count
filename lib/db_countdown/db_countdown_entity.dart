import 'dart:typed_data';

class BackgroundInfo {
  final int id;
  final String createdAt;

  const BackgroundInfo({required this.id, required this.createdAt});

  factory BackgroundInfo.fromMap(Map<String, dynamic> map) {
    return BackgroundInfo(
      id: map['id'] as int,
      createdAt: map['created_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'created_at': createdAt};
  }
}

class Background {
  final int? id;
  final Uint8List backgroundData;
  final String createdAt;

  const Background({
    this.id,
    required this.backgroundData,
    required this.createdAt,
  });

  factory Background.fromMap(Map<String, dynamic> map) {
    return Background(
      id: map['id'] as int?,
      backgroundData: map['background_data'] as Uint8List,
      createdAt: map['created_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'background_data': backgroundData,
      'created_at': createdAt,
    };
  }
}

class CountdownEvent {
  final int? id;
  final String type;
  final String title;
  final String? eventTime;
  final String? startTime;
  final String? endTime;
  final String displayUnit;
  final int backgroundId;
  final String createdAt;
  final String updatedAt;

  const CountdownEvent({
    this.id,
    required this.type,
    required this.title,
    this.eventTime,
    this.startTime,
    this.endTime,
    required this.displayUnit,
    required this.backgroundId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CountdownEvent.fromMap(Map<String, dynamic> map) {
    return CountdownEvent(
      id: map['id'] as int?,
      type: map['type'] as String,
      title: map['title'] as String,
      eventTime: map['event_time'] as String?,
      startTime: map['start_time'] as String?,
      endTime: map['end_time'] as String?,
      displayUnit: map['display_unit'] as String,
      backgroundId: map['background_id'] as int,
      createdAt: map['created_at'] as String,
      updatedAt: map['updated_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'type': type,
      'title': title,
      'event_time': eventTime,
      'start_time': startTime,
      'end_time': endTime,
      'display_unit': displayUnit,
      'background_id': backgroundId,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class AppSettings {
  final int? id;
  final int currentBackgroundId;
  final String updatedAt;

  const AppSettings({
    this.id,
    required this.currentBackgroundId,
    required this.updatedAt,
  });

  factory AppSettings.fromMap(Map<String, dynamic> map) {
    return AppSettings(
      id: map['id'] as int?,
      currentBackgroundId: map['current_background_id'] as int,
      updatedAt: map['updated_at'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'current_background_id': currentBackgroundId,
      'updated_at': updatedAt,
    };
  }
}
