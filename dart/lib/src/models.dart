/// Response models for the Text to Emoji API.

/// API Response wrapper.
class TexttoemojiResponse {
  final String status;
  final dynamic error;
  final TexttoemojiData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TexttoemojiResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TexttoemojiResponse.fromJson(Map<String, dynamic> json) => TexttoemojiResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TexttoemojiData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Text to Emoji API.

class TexttoemojiData {
  List<String>? emojis;
  List<TexttoemojiDataMatchedemojisItem>? matchedEmojis;

  TexttoemojiData({
    this.emojis,
    this.matchedEmojis,
  });

  factory TexttoemojiData.fromJson(Map<String, dynamic> json) => TexttoemojiData(
      emojis: (json['emojis'] as List?)?.cast<String>(),
      matchedEmojis: (json['matchedEmojis'] as List?)?.map((e) => TexttoemojiDataMatchedemojisItem.fromJson(e)).toList(),
    );
}

class TexttoemojiDataMatchedemojisItem {
  String? emoji;
  String? name;
  String? match;
  num? relevance;

  TexttoemojiDataMatchedemojisItem({
    this.emoji,
    this.name,
    this.match,
    this.relevance,
  });

  factory TexttoemojiDataMatchedemojisItem.fromJson(Map<String, dynamic> json) => TexttoemojiDataMatchedemojisItem(
      emoji: json['emoji'],
      name: json['name'],
      match: json['match'],
      relevance: json['relevance'],
    );
}

class TexttoemojiRequest {
  String text;

  TexttoemojiRequest({
    required this.text,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
    };
}
