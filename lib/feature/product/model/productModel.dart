// // The data model class

import 'package:cloud_firestore/cloud_firestore.dart';

class DescriptionItem {
  final String image;
  final String title;
  final String text;

  DescriptionItem({
    required this.image,
    required this.title,
    required this.text,
  });
}

class SoundType {
  final String title;
  final String image;
  final String text;

  SoundType({
    required this.image,
    required this.title,
    required this.text,
  });
}

class productModel {
  final bool status;
  final String name;
  final String? bardname;
  final int basePrice;

  final List<DescriptionItem>? description;

  final List<SoundType>? soundType;

  final List<String>? image;
  final List<String>? spec;
  final String? specImg;

  final List<String>? likePart;
  final List<String>? whatNotLike;

  final int? discountPercent;
  final Map<String, List<dynamic>>? types;

  late final List<MapEntry<String, List<dynamic>>> typesList;
  final DateTime? createdAt;
  final String? tagline;

  productModel({
    required this.basePrice,
    this.tagline,
    this.createdAt,
    required this.status,
    this.types,
    required this.name,
    this.description,
    this.bardname,
    this.image,
    this.spec,
    this.discountPercent,
    this.specImg,
    this.soundType,
    this.likePart,
    this.whatNotLike,
  }) {
    typesList = types!.entries.toList().reversed.toList();
  }

  // Connecting data model to Firestore data
  factory productModel.fromMap(Map<String, dynamic> data) {
    final typesMap = (data['types'] as Map<String, dynamic>?)?.map(
          (key, value) => MapEntry(key, List<dynamic>.from(value)),
        ) ??
        {};

    return productModel(
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
      status: data['status'],
      name: data['name'] ?? '',
      bardname: data['bardname'] ?? '',
      tagline: data['tagline'] ?? '',
      basePrice: data['basePrice'] ?? 0,

      /// 🔹 Convert description into grouped items (3 at a time)
      description: (data['discrip'] as List<dynamic>?)
              ?.let((list) => _parseDescription(list)) ??
          [],

      soundType: (data['soundType'] as List<dynamic>?)
              ?.let((list) => _parseSoundType(list)) ??
          [],

      image: (data['image'] as List<dynamic>?)
              ?.map((item) => _convertToDirectLink(item.toString()))
              .toList() ??
          [],

      spec: (data['spec'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],

      discountPercent: data['discountPercent'],
      types: typesMap,

      specImg: _convertToDirectLink(data['specImg'].toString()),

      likePart: (data['likePart'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],

      whatNotLike: (data['whatNotLike'] as List<dynamic>?)
              ?.map((item) => item.toString())
              .toList() ??
          [],
    );
  }

  /// 🔹 Parse description [image, title, text, image, title, text...]
  static List<DescriptionItem> _parseDescription(List<dynamic> rawList) {
    List<DescriptionItem> description = [];

    for (int i = 0; i < rawList.length; i += 3) {
      if (i + 2 < rawList.length) {
        description.add(
          DescriptionItem(
            image: _convertToDirectLink(rawList[i].toString()),
            title: rawList[i + 1].toString(),
            text: rawList[i + 2].toString(),
          ),
        );
      }
    }

    return description;
  }

  /// 🔹 Parse SoundType [image,  text, image, text...]
  static List<SoundType> _parseSoundType(List<dynamic> rawList) {
    List<SoundType>? soundType = [];

    for (int i = 0; i < rawList.length; i += 3) {
      if (i + 2 < rawList.length) {
        soundType.add(
          SoundType(
            title: rawList[i].toString(),
            image: _convertToDirectLink(rawList[i + 1].toString()),
            text: rawList[i + 2].toString(),
          ),
        );
      }
    }

    return soundType;
  }

  // 🔹 Convert Google Drive link into direct link
  static String _convertToDirectLink(String link) {
    final regex = RegExp(r'd/([^/]+)/'); // Matches "d/<fileId>/"
    final altRegex = RegExp(r'id=([^&]+)'); // Matches "id=<fileId>"

    if (regex.hasMatch(link)) {
      final match = regex.firstMatch(link);
      final fileId = match?.group(1);
      return 'https://drive.google.com/uc?export=view&id=$fileId';
    } else if (altRegex.hasMatch(link)) {
      final match = altRegex.firstMatch(link);
      final fileId = match?.group(1);
      return 'https://drive.google.com/uc?export=view&id=$fileId';
    } else {
      return link;
    }
  }
}

// 🔹 Extension to make null-safe list mapping easier
extension _ListExt<T> on List<T> {
  R let<R>(R Function(List<T>) op) => op(this);
}

// class productModel {
//   final bool status;
//   final String name;
//   final String? bardname;
//   final String? discp;
//   final List<String>? discrip;
//   final List<String>? image;
//   final List<String>? spec;
//   final int? discountPercent;
//   final Map<String, List<dynamic>>? types;

//   late final List<MapEntry<String, List<dynamic>>> typesList;

//   productModel(
//       {required this.status,
//       this.types,
//       required this.name,
//       this.discrip,
//       this.bardname,
//       this.discp,
//       this.image,
//       this.spec,
//       this.discountPercent}) {
//     typesList = types!.entries.toList().reversed.toList();
//   }

// // Conecnting data model to fireBase data model
//   factory productModel.fromMap(Map<String, dynamic> data) {
//     final typesMap = (data['types'] as Map<String, dynamic>?)?.map(
//           (key, value) => MapEntry(key, List<dynamic>.from(value)),
//         ) ??
//         {};

//     return productModel(
//         status: data['status'],
//         name: data['name'] ?? '',
//         bardname: data['bardname'] ?? '',
//         discp: data['discp'] ?? '',
//         image: (data['image'] as List<dynamic>?)
//                 ?.map((item) => _convertToDirectLink(item.toString()))
//                 .toList() ??
//             [],

//         spec: (data['spec'] as List<dynamic>?)
//                 ?.map((item) => item.toString())
//                 .toList() ??
//             [],
//         discountPercent: data['discountPercent'],
//         types: typesMap);
//   }

//   // convert google image to link
//   static String _convertToDirectLink(String link) {
//     final regex = RegExp(r'd/([^/]+)/'); // Matches the file ID in "d/<fileId>/"
//     final altRegex =
//         RegExp(r'id=([^&]+)'); // Matches the file ID in "id=<fileId>"

//     if (regex.hasMatch(link)) {
//       final match = regex.firstMatch(link);
//       final fileId = match?.group(1);
//       return 'https://drive.google.com/uc?export=view&id=$fileId';
//     } else if (altRegex.hasMatch(link)) {
//       final match = altRegex.firstMatch(link);
//       final fileId = match?.group(1);
//       return 'https://drive.google.com/uc?export=view&id=$fileId';
//     } else {
//       // If no match, return the original link
//       return link;
//     }
//   }
// }
