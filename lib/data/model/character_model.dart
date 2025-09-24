class Result {
  final Info? info;
  final List<Character>? characters;

  Result({this.info, this.characters});

  factory Result.fromJson(Map<String, dynamic> json) {
    return Result(
      info: json['info'] != null ? Info.fromJson(json['info']) : null,
      characters: json['results'] != null 
          ? List<Character>.from(json['results'].map((x) => Character.fromJson(x)))
          : null,
    );
  }
}

class Info {
  final int? count;
  final int? pages;
  final String? next;
  final dynamic prev;

  Info({this.count, this.pages, this.next, this.prev});

  factory Info.fromJson(Map<String, dynamic> json) {
    return Info(
      count: json['count'],
      pages: json['pages'],
      next: json['next'],
      prev: json['prev'],
    );
  }
}

class Character {
  final int? id;
  final String? name;
  final String? status;
  final String? species;
  final String? type;
  final String? gender;
  final Origin? origin;
  final Origin? location;
  final String? image;
  final List<String>? episode;
  final String? url;
  final String? created;

  Character({
    this.id,
    this.name,
    this.status,
    this.species,
    this.type,
    this.gender,
    this.origin,
    this.location,
    this.image,
    this.episode,
    this.url,
    this.created,
  });

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      type: json['type'],
      gender: json['gender'],
      origin: json['origin'] != null ? Origin.fromJson(json['origin']) : null,
      location: json['location'] != null ? Origin.fromJson(json['location']) : null,
      image: json['image'],
      episode: json['episode'] != null ? List<String>.from(json['episode']) : null,
      url: json['url'],
      created: json['created'],
    );
  }
}

class Origin {
  final String? name;
  final String? url;

  Origin({this.name, this.url});

  factory Origin.fromJson(Map<String, dynamic> json) {
    return Origin(
      name: json['name'],
      url: json['url'],
    );
  }
}