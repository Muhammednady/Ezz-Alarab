import 'get_jobs.dart';

class AppliedJobsModel {
  String? message;
  List<AppliedJob>? appliedJobs;
  Meta? meta;

  AppliedJobsModel({this.message, this.appliedJobs, this.meta});

  AppliedJobsModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['items'] != null) {
      appliedJobs = <AppliedJob>[];
      json['items'].forEach((v) {
        appliedJobs!.add(new AppliedJob.fromJson(v));
      });
    }
    meta = json['meta'] != null ? new Meta.fromJson(json['meta']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.appliedJobs != null) {
      data['items'] = this.appliedJobs!.map((v) => v.toJson()).toList();
    }
    if (this.meta != null) {
      data['meta'] = this.meta!.toJson();
    }
    return data;
  }
}

class AppliedJob {
  int? id;
  String? status;
  String? cvUrl;
  Job? job;

  AppliedJob({this.id, this.status, this.cvUrl, this.job});

  AppliedJob.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    cvUrl = json['cv_url'];
    job = json['job'] != null ? new Job.fromJson(json['job']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['status'] = this.status;
    data['cv_url'] = this.cvUrl;
    if (this.job != null) {
      data['job'] = this.job!.toJson();
    }
    return data;
  }
}

// class Job {
//   int? id;
//   String? jobTitle;
//   String? jobType;
//   String? jobLocationType;
//   String? logo;
//   String? vendorName;
//   String? stateName;
//   String? salaryRange;
//   String? description;
//   String? location;

//   Job(
//       {this.id,
//       this.jobTitle,
//       this.jobType,
//       this.jobLocationType,
//       this.logo,
//       this.vendorName,
//       this.stateName,
//       this.salaryRange,
//       this.description,
//       this.location});

//   Job.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     jobTitle = json['job_title'];
//     jobType = json['job_type'];
//     jobLocationType = json['job_location_type'];
//     logo = json['logo'];
//     vendorName = json['vendor_name'];
//     stateName = json['state_name'];
//     salaryRange = json['salary_range'];
//     description = json['description'];
//     location = json['location'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['job_title'] = this.jobTitle;
//     data['job_type'] = this.jobType;
//     data['job_location_type'] = this.jobLocationType;
//     data['logo'] = this.logo;
//     data['vendor_name'] = this.vendorName;
//     data['state_name'] = this.stateName;
//     data['salary_range'] = this.salaryRange;
//     data['description'] = this.description;
//     data['location'] = this.location;
//     return data;
//   }
// }

class Meta {
  Pagination? pagination;
  Links? links;

  Meta({this.pagination, this.links});

  Meta.fromJson(Map<String, dynamic> json) {
    pagination =
        json['pagination'] != null
            ? new Pagination.fromJson(json['pagination'])
            : null;
    links = json['links'] != null ? new Links.fromJson(json['links']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    if (this.links != null) {
      data['links'] = this.links!.toJson();
    }
    return data;
  }
}

class Pagination {
  int? total;
  int? count;
  int? perPage;
  int? currentPage;
  int? totalPages;

  Pagination({
    this.total,
    this.count,
    this.perPage,
    this.currentPage,
    this.totalPages,
  });

  Pagination.fromJson(Map<String, dynamic> json) {
    total = json['total'];
    count = json['count'];
    perPage = json['per_page'];
    currentPage = json['current_page'];
    totalPages = json['total_pages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['total'] = this.total;
    data['count'] = this.count;
    data['per_page'] = this.perPage;
    data['current_page'] = this.currentPage;
    data['total_pages'] = this.totalPages;
    return data;
  }
}

class Links {
  String? self;
  String? first;
  String? last;
  String? next;
  String? prev;

  Links({this.self, this.first, this.last, this.next, this.prev});

  Links.fromJson(Map<String, dynamic> json) {
    self = json['self'];
    first = json['first'];
    last = json['last'];
    next = json['next'];
    prev = json['prev'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['self'] = this.self;
    data['first'] = this.first;
    data['last'] = this.last;
    data['next'] = this.next;
    data['prev'] = this.prev;
    return data;
  }
}
