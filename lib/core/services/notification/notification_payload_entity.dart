/// Notification payload entity
class NotificationPayloadEntity {
  final String id;
  final String title;
  final String body;
  final String? icon;
  final String? headerImageUrl;
  final String? subtitle;
  final String? link;
  final bool openInBrowser;
  final String? linkButtonText;
  final int? surahId;
  final int? ayahId;
  final bool isAyah;
  final Map<String, String?> rawData;

  const NotificationPayloadEntity({
    required this.id,
    required this.title,
    required this.body,
    this.icon,
    this.headerImageUrl,
    this.subtitle,
    this.link,
    this.openInBrowser = false,
    this.linkButtonText,
    this.surahId,
    this.ayahId,
    this.isAyah = false,
    this.rawData = const {},
  });

  factory NotificationPayloadEntity.empty() {
    return const NotificationPayloadEntity(id: '', title: '', body: '');
  }

  factory NotificationPayloadEntity.fromMap(Map<String, String?> map) {
    final String link = (map['link'] ?? '').trim();
    final int surahId = int.tryParse(map['surah_id'] ?? '-1') ?? -1;
    final int ayahId = int.tryParse(map['ayah_id'] ?? '-1') ?? -1;
    final bool isAyah = ayahId > 0;

    return NotificationPayloadEntity(
      id: map['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: (map['title'] ?? '').isEmpty
          ? map['notification_title'] ?? ''
          : map['title'] ?? '',
      body: map['body'] ?? map['message'] ?? '',
      icon: map['icon'],
      headerImageUrl: map['header_image_url'],
      subtitle: map['subtitle'],
      link: link.isNotEmpty ? link : null,
      openInBrowser: link.isNotEmpty,
      linkButtonText: map['link_text'],
      surahId: surahId > 0 ? surahId : null,
      ayahId: ayahId > 0 ? ayahId : null,
      isAyah: isAyah,
      rawData: map,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'body': body,
      'icon': icon,
      'header_image_url': headerImageUrl,
      'subtitle': subtitle,
      'link': link,
      'open_in_browser': openInBrowser,
      'link_text': linkButtonText,
      'surah_id': surahId?.toString(),
      'ayah_id': ayahId?.toString(),
      'is_ayah': isAyah,
    };
  }

  @override
  String toString() {
    return 'NotificationPayloadEntity(id: $id, title: $title, body: $body)';
  }
}

/// Extension to convert Map to NotificationPayloadEntity
extension JsonMapToNotificationPayload on Map<String, String?> {
  NotificationPayloadEntity toNotificationPayload() {
    return NotificationPayloadEntity.fromMap(this);
  }
}
