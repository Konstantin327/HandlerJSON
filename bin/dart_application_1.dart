import 'dart:io';
import 'dart:convert';


class Model{
  final List<Person> ctRoot;
  Model({
    required this.ctRoot
  });
  factory Model.fromJson(Map<String, dynamic> json){
    return Model(ctRoot: (json['ctRoot'] as List<dynamic>).map((e) => Person.fromJson(e)).toList()
    );
  }
}
class Person {
  final String id;
  final String name;
  final String dob;
  final Address address;
  final String telephone;
  final List<String> pets;
  final double score;
  final String email;
  final String url;
  final String description;
  final bool verified;
  final int salary;

  Person({
    required this.id,
    required this.name,
    required this.dob,
    required this.address,
    required this.telephone,
    required this.pets,
    required this.score,
    required this.email,
    required this.url,
    required this.description,
    required this.verified,
    required this.salary,
  });
  
  factory Person.fromJson(Map<String, dynamic> json){
    return Person(
      id: json['_id'],
      name: json['name'],
      dob: json['dob'],
      address: Address.fromJson(json['address']),
      telephone: json['telephone'],
      pets: List<String>.from(json['pets']),
      score: json['score'],
      email: json['email'],
      url: json['url'],
      description: json['description'],
      verified: json['verified'],
      salary: json['salary'],
    );
  }
}

class Address{
  final String street;
  final String town;
  final String postode;

  Address({
    required this.street,
    required this.town,
    required this.postode,
  });

  factory Address.fromJson(Map<String, dynamic> json){
    return Address(
      street: json['street'].toString(),
      town: json['town'].toString(),
      postode: json['postode'].toString(),
    );
  }
}

void main(List<String> arguments) async {
  final data = await File('source/file.json').readAsString();
  final decode = json.decode(data);
  print(decode);
  final finalData = Model.fromJson(decode);
  for ( final pers in finalData.ctRoot){
      print(pers.id);
  }
  
}   
