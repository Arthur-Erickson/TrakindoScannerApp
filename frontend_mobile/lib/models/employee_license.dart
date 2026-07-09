class EmployeeLicense {
  final String idNo;
  final String fullName;
  final String department;
  final String section;
  final String licenseCode;
  final String licenseDescription;
  final String areaDescription;
  final String issueDate;
  final String expiryDate;
  final String status;
  final String authority;
  final String kimperNo;
  final String jabatan;

  EmployeeLicense({
    required this.idNo,
    required this.fullName,
    required this.department,
    required this.section,
    required this.licenseCode,
    required this.licenseDescription,
    required this.areaDescription,
    required this.issueDate,
    required this.expiryDate,
    required this.status,
    required this.authority,
    required this.kimperNo,
    required this.jabatan,
  });

  factory EmployeeLicense.fromJson(Map<String, dynamic> json) {
    return EmployeeLicense(
      idNo: json['idNo'] ?? json['IdNo'] ?? '',
      fullName: json['fullName'] ?? json['FullName'] ?? '',
      department: json['department'] ?? json['Department'] ?? '',
      section: json['section'] ?? json['Section'] ?? '',
      licenseCode: json['licenseCode'] ?? json['LicenseCode'] ?? '',
      licenseDescription:
          json['licenseDescription'] ?? json['LicenseDescription'] ?? '',
      areaDescription: json['areaDescription'] ?? json['AreaDescription'] ?? '',
      issueDate: json['issueDate'] ?? json['IssueDate'] ?? '',
      expiryDate: json['expiryDate'] ?? json['ExpiryDate'] ?? '',
      status: json['status'] ?? json['Status'] ?? '',
      authority: json['authority'] ?? json['Authority'] ?? '',
      kimperNo: json['kimperNo'] ?? json['KimperNo'] ?? '',
      jabatan: json['jabatan'] ?? json['Jabatan'] ?? '',
    );
  }
}
