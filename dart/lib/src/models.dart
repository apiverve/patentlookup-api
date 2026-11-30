/// Response models for the Patent Lookup API.

/// API Response wrapper.
class PatentlookupResponse {
  final String status;
  final dynamic error;
  final PatentlookupData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  PatentlookupResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory PatentlookupResponse.fromJson(Map<String, dynamic> json) => PatentlookupResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? PatentlookupData.fromJson(json['data']) : null,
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

/// Response data for the Patent Lookup API.

class PatentlookupData {
  String? patentNumber;
  String? type;
  String? kind;
  String? title;
  String? abstract;
  String? grantDate;
  String? filingDate;
  String? applicationNumber;
  num? claimsCount;
  List<PatentlookupDataAssigneesItem>? assignees;
  List<PatentlookupDataInventorsItem>? inventors;
  String? primaryCpc;
  List<PatentlookupDataClassificationsItem>? classifications;
  num? citedPatentsCount;
  List<PatentlookupDataCitedpatentsItem>? citedPatents;
  num? citedByCount;
  List<PatentlookupDataCitedbyItem>? citedBy;
  String? source;
  PatentlookupDataDataasof? dataAsOf;

  PatentlookupData({
    this.patentNumber,
    this.type,
    this.kind,
    this.title,
    this.abstract,
    this.grantDate,
    this.filingDate,
    this.applicationNumber,
    this.claimsCount,
    this.assignees,
    this.inventors,
    this.primaryCpc,
    this.classifications,
    this.citedPatentsCount,
    this.citedPatents,
    this.citedByCount,
    this.citedBy,
    this.source,
    this.dataAsOf,
  });

  factory PatentlookupData.fromJson(Map<String, dynamic> json) => PatentlookupData(
      patentNumber: json['patentNumber'],
      type: json['type'],
      kind: json['kind'],
      title: json['title'],
      abstract: json['abstract'],
      grantDate: json['grantDate'],
      filingDate: json['filingDate'],
      applicationNumber: json['applicationNumber'],
      claimsCount: json['claimsCount'],
      assignees: (json['assignees'] as List?)?.map((e) => PatentlookupDataAssigneesItem.fromJson(e)).toList(),
      inventors: (json['inventors'] as List?)?.map((e) => PatentlookupDataInventorsItem.fromJson(e)).toList(),
      primaryCpc: json['primaryCpc'],
      classifications: (json['classifications'] as List?)?.map((e) => PatentlookupDataClassificationsItem.fromJson(e)).toList(),
      citedPatentsCount: json['citedPatentsCount'],
      citedPatents: (json['citedPatents'] as List?)?.map((e) => PatentlookupDataCitedpatentsItem.fromJson(e)).toList(),
      citedByCount: json['citedByCount'],
      citedBy: (json['citedBy'] as List?)?.map((e) => PatentlookupDataCitedbyItem.fromJson(e)).toList(),
      source: json['source'],
      dataAsOf: json['dataAsOf'] != null ? PatentlookupDataDataasof.fromJson(json['dataAsOf']) : null,
    );
}

class PatentlookupDataAssigneesItem {
  String? name;
  String? country;
  String? type;

  PatentlookupDataAssigneesItem({
    this.name,
    this.country,
    this.type,
  });

  factory PatentlookupDataAssigneesItem.fromJson(Map<String, dynamic> json) => PatentlookupDataAssigneesItem(
      name: json['name'],
      country: json['country'],
      type: json['type'],
    );
}

class PatentlookupDataInventorsItem {
  String? name;
  String? city;
  String? state;
  String? country;

  PatentlookupDataInventorsItem({
    this.name,
    this.city,
    this.state,
    this.country,
  });

  factory PatentlookupDataInventorsItem.fromJson(Map<String, dynamic> json) => PatentlookupDataInventorsItem(
      name: json['name'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
    );
}

class PatentlookupDataClassificationsItem {
  String? code;
  String? title;

  PatentlookupDataClassificationsItem({
    this.code,
    this.title,
  });

  factory PatentlookupDataClassificationsItem.fromJson(Map<String, dynamic> json) => PatentlookupDataClassificationsItem(
      code: json['code'],
      title: json['title'],
    );
}

class PatentlookupDataCitedpatentsItem {
  String? patentNumber;
  String? date;
  dynamic citedBy;

  PatentlookupDataCitedpatentsItem({
    this.patentNumber,
    this.date,
    this.citedBy,
  });

  factory PatentlookupDataCitedpatentsItem.fromJson(Map<String, dynamic> json) => PatentlookupDataCitedpatentsItem(
      patentNumber: json['patentNumber'],
      date: json['date'],
      citedBy: json['citedBy'],
    );
}

class PatentlookupDataCitedbyItem {
  String? patentNumber;
  String? grantDate;

  PatentlookupDataCitedbyItem({
    this.patentNumber,
    this.grantDate,
  });

  factory PatentlookupDataCitedbyItem.fromJson(Map<String, dynamic> json) => PatentlookupDataCitedbyItem(
      patentNumber: json['patentNumber'],
      grantDate: json['grantDate'],
    );
}

class PatentlookupDataDataasof {
  String? patents;
  String? maintenanceFees;

  PatentlookupDataDataasof({
    this.patents,
    this.maintenanceFees,
  });

  factory PatentlookupDataDataasof.fromJson(Map<String, dynamic> json) => PatentlookupDataDataasof(
      patents: json['patents'],
      maintenanceFees: json['maintenanceFees'],
    );
}

class PatentlookupRequest {
  String patent;

  PatentlookupRequest({
    required this.patent,
  });

  Map<String, dynamic> toJson() => {
      'patent': patent,
    };
}
