// data/models/business/business_account_model.dart
class BusinessAccountModel {
  final String? message;
  final VendorsData? vendors;

  BusinessAccountModel({this.message, this.vendors});

  factory BusinessAccountModel.fromJson(Map<String, dynamic> json) {
    return BusinessAccountModel(
      message: json['message'] as String?,
      vendors:
          json['vendors'] != null
              ? VendorsData.fromJson(json['vendors'])
              : null,
    );
  }
}

class VendorsData {
  final List<BusinessItem>? items;
  final PaginationMeta? meta;

  VendorsData({this.items, this.meta});

  factory VendorsData.fromJson(Map<String, dynamic> json) {
    return VendorsData(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => BusinessItem.fromJson(e))
              .toList(),
      meta: json['meta'] != null ? PaginationMeta.fromJson(json['meta']) : null,
    );
  }
}

class BusinessItem {
  final int? id;
  final String? businessName;
  final String? logoUrl;

  BusinessItem({this.id, this.businessName, this.logoUrl});

  factory BusinessItem.fromJson(Map<String, dynamic> json) {
    return BusinessItem(
      id: json['id'] as int?,
      businessName: json['business_name'] as String?,
      logoUrl: json['logo'] as String?,
    );
  }
}

class PaginationMeta {
  final PaginationInfo? pagination;
  final PaginationLinks? links;

  PaginationMeta({this.pagination, this.links});

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      pagination:
          json['pagination'] != null
              ? PaginationInfo.fromJson(json['pagination'])
              : null,
      links:
          json['links'] != null
              ? PaginationLinks.fromJson(json['links'])
              : null,
    );
  }
}

class PaginationInfo {
  final int? total;
  final int? count;
  final int? perPage;
  final int? currentPage;
  final int? totalPages;

  PaginationInfo({
    this.total,
    this.count,
    this.perPage,
    this.currentPage,
    this.totalPages,
  });

  factory PaginationInfo.fromJson(Map<String, dynamic> json) {
    return PaginationInfo(
      total: json['total'],
      count: json['count'],
      perPage: json['per_page'],
      currentPage: json['current_page'],
      totalPages: json['total_pages'],
    );
  }
}

class PaginationLinks {
  final String? self;
  final String? first;
  final String? last;
  final String? next;
  final String? prev;

  PaginationLinks({this.self, this.first, this.last, this.next, this.prev});

  factory PaginationLinks.fromJson(Map<String, dynamic> json) {
    return PaginationLinks(
      self: json['self'],
      first: json['first'],
      last: json['last'],
      next: json['next'],
      prev: json['prev'],
    );
  }
}
