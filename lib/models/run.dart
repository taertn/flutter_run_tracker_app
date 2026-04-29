class Run {
  String? id;
  String runWhere;
  String runPerson;
  int runDistance;

  Run({
    this.id,
    required this.runWhere,
    required this.runPerson,
    required this.runDistance,
  });

  Map<String, dynamic> tojson() => {
        'runWhere': runWhere,
        'runPerson': runPerson,
        'runDistance': runDistance,
      };

  factory Run.fromJson(Map<String, dynamic> json) => Run(
        id: json['id'],
        runWhere: json['runWhere'],
        runPerson: json['runPerson'],
        runDistance: json['runDistance'],
      );
}
