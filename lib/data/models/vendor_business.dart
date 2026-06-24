class VendorBusinessesModel {
  String? message;
  Vendors? vendors;

  VendorBusinessesModel({this.message, this.vendors});

  VendorBusinessesModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    vendors =
        json['vendors'] != null ? new Vendors.fromJson(json['vendors']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.vendors != null) {
      data['vendors'] = this.vendors!.toJson();
    }
    return data;
  }
}

class Vendors {
  int? currentPage;
  List<VendorBusiness>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  Vendors({
    this.currentPage,
    this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  Vendors.fromJson(Map<String, dynamic> json) {
    // ✅ جرب items الأول، لو مش موجودة جرب data
    final itemsKey = json.containsKey('items') ? 'items' : 'data';

    if (json[itemsKey] != null) {
      data = <VendorBusiness>[];
      json[itemsKey].forEach((v) {
        data!.add(VendorBusiness.fromJson(v));
      });
    }

    // ✅ اقرأ الـ pagination من meta لو موجودة
    if (json['meta'] != null && json['meta']['pagination'] != null) {
      final pagination = json['meta']['pagination'];
      currentPage = pagination['current_page'];
      perPage = pagination['per_page'];
      total = pagination['total'];
      lastPage = pagination['total_pages'];
    } else {
      // لو مش موجودة meta، استخدم الطريقة القديمة
      currentPage = json['current_page'];
      perPage = json['per_page'];
      total = json['total'];
      lastPage = json['last_page'];
    }

    // ✅ اقرأ الـ links من meta لو موجودة
    if (json['meta'] != null && json['meta']['links'] != null) {
      final metaLinks = json['meta']['links'];
      firstPageUrl = metaLinks['first'];
      lastPageUrl = metaLinks['last'];
      nextPageUrl = metaLinks['next'];
      prevPageUrl = metaLinks['prev'];
      path = metaLinks['self'];
    } else {
      firstPageUrl = json['first_page_url'];
      lastPageUrl = json['last_page_url'];
      nextPageUrl = json['next_page_url'];
      prevPageUrl = json['prev_page_url'];
      path = json['path'];
    }

    from = json['from'];
    to = json['to'];

    if (json['links'] != null && json['links'] is List) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(Links.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['current_page'] = currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['first_page_url'] = firstPageUrl;
    data['from'] = from;
    data['last_page'] = lastPage;
    data['last_page_url'] = lastPageUrl;
    if (links != null) {
      data['links'] = links!.map((v) => v.toJson()).toList();
    }
    data['next_page_url'] = nextPageUrl;
    data['path'] = path;
    data['per_page'] = perPage;
    data['prev_page_url'] = prevPageUrl;
    data['to'] = to;
    data['total'] = total;
    return data;
  }
}

class VendorBusiness {
  int? id;
  String? businessName;

  VendorBusiness({this.id, this.businessName});

  VendorBusiness.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    businessName = json['business_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['business_name'] = this.businessName;
    return data;
  }
}

class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['url'] = this.url;
    data['label'] = this.label;
    data['active'] = this.active;
    return data;
  }
}
