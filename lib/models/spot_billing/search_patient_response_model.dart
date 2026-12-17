import 'dart:convert';

SearchPatientResponseModel searchPatientResponseModelFromJson(String str) =>
    SearchPatientResponseModel.fromJson(json.decode(str));

String searchPatientResponseModelToJson(SearchPatientResponseModel data) =>
    json.encode(data.toJson());

class SearchPatientResponseModel {
  bool? success;
  List<PatientsList>? patientsList;
  int? totalRecords;
  int? pageNumber;
  int? pageSize;
  int? totalPages;

  SearchPatientResponseModel({
    this.success,
    this.patientsList,
    this.totalRecords,
    this.pageNumber,
    this.pageSize,
    this.totalPages,
  });

  factory SearchPatientResponseModel.fromJson(Map<String, dynamic> json) =>
      SearchPatientResponseModel(
        success: json["Success"],
        patientsList: json["Patients_List"] == null
            ? []
            : List<PatientsList>.from(
                json["Patients_List"].map((x) => PatientsList.fromJson(x)),
              ),
        totalRecords: (json["TotalRecords"] as num?)?.toInt(),
        pageNumber: (json["PageNumber"] as num?)?.toInt(),
        pageSize: (json["PageSize"] as num?)?.toInt(),
        totalPages: (json["TotalPages"] as num?)?.toInt(),
      );

  Map<String, dynamic> toJson() => {
    "Success": success,
    "Patients_List": patientsList?.map((x) => x.toJson()).toList() ?? [],
    "TotalRecords": totalRecords,
    "PageNumber": pageNumber,
    "PageSize": pageSize,
    "TotalPages": totalPages,
  };
}

class PatientsList {
  num? discAmt;
  num? scharge;
  String? patId;
  String? namePrefix;
  String? patName;
  String? patAddress;
  String? patEmail;
  String? patPhno;
  num? patAge;
  String? patAgehead;
  String? patGender;
  String? passport;
  DateTime? dob;

  PatientsList({
    this.discAmt,
    this.scharge,
    this.patId,
    this.namePrefix,
    this.patName,
    this.patAddress,
    this.patEmail,
    this.patPhno,
    this.patAge,
    this.patAgehead,
    this.patGender,
    this.passport,
    this.dob,
  });

  factory PatientsList.fromJson(Map<String, dynamic> json) => PatientsList(
    discAmt: (json["DiscAmt"] as num?) ?? 0,
    scharge: (json["Scharge"] as num?) ?? 0,
    patId: json["patId"]?.toString(),
    namePrefix: json["NamePrefix"]?.toString(),
    patName: json["patName"]?.toString(),
    patAddress: json["patAddress"]?.toString(),
    patEmail: json["patEmail"]?.toString(),
    patPhno: json["patPhno"]?.toString(),
    patAge: json["patAge"] is num
        ? json["patAge"]
        : num.tryParse(json["patAge"]?.toString() ?? ''),
    patAgehead: json["patAgehead"]?.toString(),
    patGender: json["patGender"]?.toString(),
    passport: json["Passport"]?.toString(),
    dob: json["Dob"] == null || json["Dob"].toString().isEmpty
        ? null
        : DateTime.tryParse(json["Dob"].toString()),
  );

  Map<String, dynamic> toJson() => {
    "DiscAmt": discAmt,
    "Scharge": scharge,
    "patId": patId,
    "NamePrefix": namePrefix,
    "patName": patName,
    "patAddress": patAddress,
    "patEmail": patEmail,
    "patPhno": patPhno,
    "patAge": patAge,
    "patAgehead": patAgehead,
    "patGender": patGender,
    "Passport": passport,
    "Dob": dob?.toIso8601String(),
  };

  @override
  String toString() {
    return 'PatientsList('
        'patId: $patId, '
        'patName: $patName, '
        'patAge: $patAge, '
        'patGender: $patGender, '
        'patPhno: $patPhno'
        ')';
  }
}
