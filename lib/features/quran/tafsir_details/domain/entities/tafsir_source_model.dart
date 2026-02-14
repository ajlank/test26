import 'package:equatable/equatable.dart';

/// Download status enum for tafsir sources
enum TafsirDownloadStatus {
  /// Not downloaded yet
  notDownloaded,

  /// Currently downloading
  downloading,

  /// Queued for download
  queued,

  /// Successfully downloaded
  downloaded,
}

/// Model for Tafsir Source data
/// Represents a single tafsir source with download information
class TafsirSourceModel extends Equatable {
  final String id;
  final String name;
  final String authorEn;
  final String authorBn;
  final String language;
  final String languageCode;
  final String sizeEn;
  final String sizeBn;
  final bool isSelected;
  final bool isVisibleInTabBar;

  /// Download status of the tafsir
  final TafsirDownloadStatus downloadStatus;

  /// Download progress (0-100)
  final int downloadProgress;

  /// Position in download queue (1-based, 0 if not queued)
  final int queuePosition;

  /// Whether this is a bundled/default tafsir that cannot be deleted
  final bool isBundled;

  /// Download URL for the tafsir database
  final String? downloadUrl;

  const TafsirSourceModel({
    required this.id,
    required this.name,
    required this.authorEn,
    required this.authorBn,
    required this.language,
    required this.languageCode,
    required this.sizeEn,
    required this.sizeBn,
    this.isSelected = false,
    this.isVisibleInTabBar = true,
    this.downloadStatus = TafsirDownloadStatus.notDownloaded,
    this.downloadProgress = 0,
    this.queuePosition = 0,
    this.isBundled = false,
    this.downloadUrl,
  });

  /// Check if tafsir is currently downloading
  bool get isDownloading => downloadStatus == TafsirDownloadStatus.downloading;

  /// Check if tafsir is queued
  bool get isQueued => downloadStatus == TafsirDownloadStatus.queued;

  /// Check if tafsir is downloaded
  bool get isDownloaded => downloadStatus == TafsirDownloadStatus.downloaded;

  /// Check if tafsir can be deleted (not bundled and downloaded)
  bool get canBeDeleted => !isBundled && isDownloaded;

  /// Create a copy with modified fields
  TafsirSourceModel copyWith({
    String? id,
    String? name,
    String? authorEn,
    String? authorBn,
    String? language,
    String? languageCode,
    String? sizeEn,
    String? sizeBn,
    bool? isSelected,
    bool? isVisibleInTabBar,
    TafsirDownloadStatus? downloadStatus,
    int? downloadProgress,
    int? queuePosition,
    bool? isBundled,
    String? downloadUrl,
  }) {
    return TafsirSourceModel(
      id: id ?? this.id,
      name: name ?? this.name,
      authorEn: authorEn ?? this.authorEn,
      authorBn: authorBn ?? this.authorBn,
      language: language ?? this.language,
      languageCode: languageCode ?? this.languageCode,
      sizeEn: sizeEn ?? this.sizeEn,
      sizeBn: sizeBn ?? this.sizeBn,
      isSelected: isSelected ?? this.isSelected,
      isVisibleInTabBar: isVisibleInTabBar ?? this.isVisibleInTabBar,
      downloadStatus: downloadStatus ?? this.downloadStatus,
      downloadProgress: downloadProgress ?? this.downloadProgress,
      queuePosition: queuePosition ?? this.queuePosition,
      isBundled: isBundled ?? this.isBundled,
      downloadUrl: downloadUrl ?? this.downloadUrl,
    );
  }

  /// Create from JSON map
  factory TafsirSourceModel.fromJson(Map<String, dynamic> json) {
    return TafsirSourceModel(
      id: json['id'] as String,
      name: json['name'] as String,
      authorEn: json['authorEn'] as String? ?? '',
      authorBn: json['authorBn'] as String? ?? '',
      language: json['language'] as String,
      languageCode: json['languageCode'] as String,
      sizeEn: json['sizeEn'] as String? ?? '',
      sizeBn: json['sizeBn'] as String? ?? '',
      isSelected: json['isSelected'] as bool? ?? false,
      isVisibleInTabBar: json['isVisibleInTabBar'] as bool? ?? true,
      downloadStatus: TafsirDownloadStatus.values.firstWhere(
        (e) => e.name == json['downloadStatus'],
        orElse: () => TafsirDownloadStatus.notDownloaded,
      ),
      downloadProgress: json['downloadProgress'] as int? ?? 0,
      queuePosition: json['queuePosition'] as int? ?? 0,
      isBundled: json['isBundled'] as bool? ?? false,
      downloadUrl: json['downloadUrl'] as String?,
    );
  }

  /// Convert to JSON map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'authorEn': authorEn,
      'authorBn': authorBn,
      'language': language,
      'languageCode': languageCode,
      'sizeEn': sizeEn,
      'sizeBn': sizeBn,
      'isSelected': isSelected,
      'isVisibleInTabBar': isVisibleInTabBar,
      'downloadStatus': downloadStatus.name,
      'downloadProgress': downloadProgress,
      'queuePosition': queuePosition,
      'isBundled': isBundled,
      'downloadUrl': downloadUrl,
    };
  }

  @override
  List<Object?> get props => [
    id,
    name,
    authorEn,
    authorBn,
    language,
    languageCode,
    sizeEn,
    sizeBn,
    isSelected,
    isVisibleInTabBar,
    downloadStatus,
    downloadProgress,
    queuePosition,
    isBundled,
    downloadUrl,
  ];
}
