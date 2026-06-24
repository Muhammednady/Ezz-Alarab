class NewJob {
  final String? jobTitle;
  final String? jobType;
  final String? jobLocationType;
  final String? salaryRange;
  final String? description;

  const NewJob({
    this.jobTitle,
    this.jobType,
    this.jobLocationType,
    this.salaryRange,
    this.description,
  });

  factory NewJob.fromJson(Map<String, dynamic> json) {
    return NewJob(
      jobTitle: json['job_title'] as String?,
      jobType: json['job_type'] as String?,
      jobLocationType: json['job_location_type'] as String?,
      salaryRange: json['salary_range'] as String?,
      description: json['description'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'job_title': jobTitle,
      'job_type': jobType,
      'job_location_type': jobLocationType,
      'salary_range': salaryRange,
      'description': description,
    };
  }

  NewJob copyWith({
    String? jobTitle,
    String? jobType,
    String? jobLocationType,
    String? salaryRange,
    String? description,
  }) {
    return NewJob(
      jobTitle: jobTitle ?? this.jobTitle,
      jobType: jobType ?? this.jobType,
      jobLocationType: jobLocationType ?? this.jobLocationType,
      salaryRange: salaryRange ?? this.salaryRange,
      description: description ?? this.description,
    );
  }
}
