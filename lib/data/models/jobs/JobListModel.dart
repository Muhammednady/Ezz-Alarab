class JobListModel {
  final String? message;
  final List<JobItem>? items;
  final MetaData? meta;

  JobListModel({this.message, this.items, this.meta});

  factory JobListModel.fromJson(Map<String, dynamic> json) {
    return JobListModel(
      message: json['message'] as String?,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((item) => JobItem.fromJson(item))
              .toList(),
      meta: json['meta'] != null ? MetaData.fromJson(json['meta']) : null,
    );
  }
}

class JobItem {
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
  final String? statusForFilter;

  JobItem({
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
    this.statusForFilter,
  });

  factory JobItem.fromJson(Map<String, dynamic> json) {
    return JobItem(
      id: json['id'] as int?,
      jobTitle: json['job_title'] as String?,
      jobType: json['job_type'] as String?,
      jobLocationType: json['job_location_type'] as String?,
      logo: json['logo'] as String?,
      vendorName: json['vendor_name'] as String?,
      stateName: json['state_name'] as String?,
      salaryRange: json['salary_range'] as String?,
      description: json['description'] as String?,
      status: json['status'] as String?,
      statusForFilter: json['status_for_filter'] as String?,
    );
  }
}

class MetaData {
  final Pagination? pagination;
  final Links? links;

  MetaData({this.pagination, this.links});

  factory MetaData.fromJson(Map<String, dynamic> json) {
    return MetaData(
      pagination:
          json['pagination'] != null
              ? Pagination.fromJson(json['pagination'])
              : null,
      links: json['links'] != null ? Links.fromJson(json['links']) : null,
    );
  }
}

class Pagination {
  final int? total;
  final int? count;
  final int? perPage;
  final int? currentPage;
  final int? totalPages;

  Pagination({
    this.total,
    this.count,
    this.perPage,
    this.currentPage,
    this.totalPages,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      total: json['total'] as int?,
      count: json['count'] as int?,
      perPage: json['per_page'] as int?,
      currentPage: json['current_page'] as int?,
      totalPages: json['total_pages'] as int?,
    );
  }
}

class Links {
  final String? self;
  final String? first;
  final String? last;
  final String? next;
  final String? prev;

  Links({this.self, this.first, this.last, this.next, this.prev});

  factory Links.fromJson(Map<String, dynamic> json) {
    return Links(
      self: json['self'] as String?,
      first: json['first'] as String?,
      last: json['last'] as String?,
      next: json['next'] as String?,
      prev: json['prev'] as String?,
    );
  }
}
