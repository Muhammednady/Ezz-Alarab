class DetailsOfJobModel {
  final String? message;
  final JobDetails? job;

  DetailsOfJobModel({this.message, this.job});

  factory DetailsOfJobModel.fromJson(Map<String, dynamic> json) {
    return DetailsOfJobModel(
      message: json['message'],
      job: json['job'] != null ? JobDetails.fromJson(json['job']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'job': job?.toJson()};
  }
}

class JobDetails {
  final int? id;
  final String? jobTitle;
  final String? jobType;
  final String? jobLocationType;
  final String? logo;
  final String? vendorName;
  final String? stateName;
  final String? salaryRange;
  final String? description;
  final String? status;
  final Applications? applications;
  final String? status_for_filter;

  JobDetails({
    this.status_for_filter,
    this.id,
    this.jobTitle,
    this.jobType,
    this.jobLocationType,
    this.logo,
    this.vendorName,
    this.stateName,
    this.salaryRange,
    this.description,
    this.status,
    this.applications,
  });

  factory JobDetails.fromJson(Map<String, dynamic> json) {
    return JobDetails(
      status_for_filter: json['status_for_filter'],
      id: json['id'],
      jobTitle: json['job_title'],
      jobType: json['job_type'],
      jobLocationType: json['job_location_type'],
      logo: json['logo'],
      vendorName: json['vendor_name'],
      stateName: json['state_name'],
      salaryRange: json['salary_range'],
      description: json['description'],
      status: json['status'],
      applications:
          json['applications'] != null
              ? Applications.fromJson(json['applications'])
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'job_title': jobTitle,
      'job_type': jobType,
      'job_location_type': jobLocationType,
      'logo': logo,
      'vendor_name': vendorName,
      'state_name': stateName,
      'salary_range': salaryRange,
      'description': description,
      'status': status,
      'applications': applications?.toJson(),
      'status_for_filter': status_for_filter,
    };
  }
}

class Applications {
  final List<dynamic>? items;

  Applications({this.items});

  factory Applications.fromJson(Map<String, dynamic> json) {
    return Applications(
      items: json['items'] != null ? List<dynamic>.from(json['items']) : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {'items': items};
  }
}
