// data/models/jobs/job_applicants_model.dart
class JobApplicantsModel {
  final String? message;
  final List<ApplicantItem>? items;
  final ApplicantsMeta? meta;

  JobApplicantsModel({this.message, this.items, this.meta});

  factory JobApplicantsModel.fromJson(Map<String, dynamic> json) {
    return JobApplicantsModel(
      message: json['message'] as String?,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((item) => ApplicantItem.fromJson(item))
              .toList(),
      meta: json['meta'] != null ? ApplicantsMeta.fromJson(json['meta']) : null,
    );
  }
}

class ApplicantItem {
  final int? id;
  final String? status;
  final String? cvUrl;
  final ApplicantUser? applicant;

  ApplicantItem({this.id, this.status, this.cvUrl, this.applicant});

  factory ApplicantItem.fromJson(Map<String, dynamic> json) {
    return ApplicantItem(
      id: json['id'] as int?,
      status: json['status'] as String?,
      cvUrl: json['cv_url'] as String?,
      applicant:
          json['applicant'] != null
              ? ApplicantUser.fromJson(json['applicant'])
              : null,
    );
  }
}

class ApplicantUser {
  final int? userId;
  final String? name;
  final String? email;
  final String? avatar;

  ApplicantUser({this.userId, this.name, this.email, this.avatar});

  factory ApplicantUser.fromJson(Map<String, dynamic> json) {
    return ApplicantUser(
      userId: json['user_id'] as int?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      avatar: json['avatar'] as String?,
    );
  }
}

class ApplicantsMeta {
  final ApplicantsPagination? pagination;
  final ApplicantsLinks? links;

  ApplicantsMeta({this.pagination, this.links});

  factory ApplicantsMeta.fromJson(Map<String, dynamic> json) {
    return ApplicantsMeta(
      pagination:
          json['pagination'] != null
              ? ApplicantsPagination.fromJson(json['pagination'])
              : null,
      links:
          json['links'] != null
              ? ApplicantsLinks.fromJson(json['links'])
              : null,
    );
  }
}

class ApplicantsPagination {
  final int? total;
  final int? count;
  final int? perPage;
  final int? currentPage;
  final int? totalPages;

  ApplicantsPagination({
    this.total,
    this.count,
    this.perPage,
    this.currentPage,
    this.totalPages,
  });

  factory ApplicantsPagination.fromJson(Map<String, dynamic> json) {
    return ApplicantsPagination(
      total: json['total'] as int?,
      count: json['count'] as int?,
      perPage: json['per_page'] as int?,
      currentPage: json['current_page'] as int?,
      totalPages: json['total_pages'] as int?,
    );
  }
}

class ApplicantsLinks {
  final String? self;
  final String? first;
  final String? last;
  final String? next;
  final String? prev;

  ApplicantsLinks({this.self, this.first, this.last, this.next, this.prev});

  factory ApplicantsLinks.fromJson(Map<String, dynamic> json) {
    return ApplicantsLinks(
      self: json['self'] as String?,
      first: json['first'] as String?,
      last: json['last'] as String?,
      next: json['next'] as String?,
      prev: json['prev'] as String?,
    );
  }
}
