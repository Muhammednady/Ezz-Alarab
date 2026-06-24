class StatesModel {
  List<States> states = [];

  StatesModel({required this.states});

  StatesModel.fromJson(List<Map<String, dynamic>> json) {
    if (json.isNotEmpty) {
      json.forEach((state) {
        states.add(States.fromJson(state));
      });
    }
  }

  List<Map<String, dynamic>> toJson() {
    final List<Map<String, dynamic>> data = [];
    if (this.states.isNotEmpty) {
      states.forEach((state){
        data.add(state.toJson());

      });
    }
    return data;
  }
}

class States {
  int? id;
  String? name;
  String? abbreviation;

  States({this.id, this.name, this.abbreviation});

  States.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    abbreviation = json['abbreviation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['abbreviation'] = this.abbreviation;
    return data;
  }
}
