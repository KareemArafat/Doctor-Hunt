import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  final String id;
  final String name;
  final String email;
  final String? photo;
  final bool isAdmin;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.photo,
    required this.isAdmin,
  });

  factory UserModel.fromFirebase({
    required UserCredential userCredential,
    Map<String, dynamic>? firestoreData,
  }) {
    return UserModel(
      id: userCredential.user!.uid,
      name:
          userCredential.user!.displayName ??
          userCredential.user!.email?.split('@').first ??
          '',
      email: userCredential.user!.email ?? '',
      photo: firestoreData?['photo'] ?? userCredential.user!.photoURL,
      isAdmin: firestoreData?['isAdmin'] ?? false,
    );
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      photo: json['photo'],
      isAdmin: json['isAdmin'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photo': photo,
      'isAdmin': isAdmin,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? photo,
    bool? isAdmin,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      photo: photo ?? this.photo,
      isAdmin: isAdmin ?? this.isAdmin,
    );
  }
}
