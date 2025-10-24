// class ServiceDescriptionModel {
//   String? id;
//   String? serviceName;
//   String? primaryImage;
//   String? description;
//   List<String>? beforeAfterImage;
//   List<String>? benefits;
//   List<String>? pretreatmentRecommendation;
//   List<String>? afterCare;
//   List<String>? relatedVideos;
//   List<FaqAnswer>? faqAnswer;

//   ServiceDescriptionModel(
//       {this.id,
//       this.serviceName,
//       this.primaryImage,
//       this.description,
//       this.beforeAfterImage,
//       this.benefits,
//       this.pretreatmentRecommendation,
//       this.afterCare,
//       this.relatedVideos,
//       this.faqAnswer});

//   ServiceDescriptionModel.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     serviceName = json['serviceName'];
//     primaryImage = json['primaryImage'];
//     description = json['description'];
//     beforeAfterImage = json['beforeAfterImage'].cast<String>();
//     benefits = json['benefits'].cast<String>();
//     pretreatmentRecommendation =
//         json['pretreatmentRecommendation'].cast<String>();
//     afterCare = json['afterCare'].cast<String>();
//     relatedVideos = json['relatedVideos'].cast<String>();
//     if (json['faqAnswer'] != null) {
//       faqAnswer = <FaqAnswer>[];
//       json['faqAnswer'].forEach((v) {
//         faqAnswer!.add(new FaqAnswer.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['serviceName'] = this.serviceName;
//     data['primaryImage'] = this.primaryImage;
//     data['description'] = this.description;
//     data['beforeAfterImage'] = this.beforeAfterImage;
//     data['benefits'] = this.benefits;
//     data['pretreatmentRecommendation'] = this.pretreatmentRecommendation;
//     data['afterCare'] = this.afterCare;
//     data['relatedVideos'] = this.relatedVideos;
//     if (this.faqAnswer != null) {
//       data['faqAnswer'] = this.faqAnswer!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

// class FaqAnswer {
//   String? question;
//   String? answer;

//   FaqAnswer({this.question, this.answer});

//   FaqAnswer.fromJson(Map<String, dynamic> json) {
//     question = json['question'];
//     answer = json['answer'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['question'] = this.question;
//     data['answer'] = this.answer;
//     return data;
//   }
// }

import 'dart:convert';
class ServiceDescriptionModel {
  final String id;
  final String serviceName;
  final String primaryImage;
  final String description;
  final List<String> beforeAfterImage;
  final List<String> benefits;
  final List<String> pretreatmentRecommendation;
  final List<String> afterCare;
  final List<String> relatedVideos;
  final List<FAQItem> faqAnswer;
  final String imageUrl;
  final String duration;
  final List<AddOnService> addOnService;

  ServiceDescriptionModel({
    required this.id,
    required this.serviceName,
    required this.primaryImage,
    required this.description,
    required this.beforeAfterImage,
    required this.benefits,
    required this.pretreatmentRecommendation,
    required this.afterCare,
    required this.relatedVideos,
    required this.faqAnswer,
    required this.imageUrl,
    required this.duration,
    required this.addOnService,
  });

  factory ServiceDescriptionModel.fromJson(Map<String, dynamic> json) {
    return ServiceDescriptionModel(
      id: json['id'] ?? '',
      serviceName: json['serviceName'] ?? '',
      primaryImage: json['primaryImage'] ?? '',
      description: json['description'] ?? '',
      beforeAfterImage: json['beforeAfterImage'] != null
          ? List<String>.from(json['beforeAfterImage'])
          : [],
      benefits: json['benefits'] != null
          ? List<String>.from(json['benefits'])
          : [],
      pretreatmentRecommendation: json['pretreatmentRecommendation'] != null
          ? List<String>.from(json['pretreatmentRecommendation'])
          : [],
      afterCare: json['afterCare'] != null
          ? List<String>.from(json['afterCare'])
          : [],
      relatedVideos: json['relatedVideos'] != null
          ? List<String>.from(json['relatedVideos'])
          : [],
      faqAnswer: json['faqAnswer'] != null
          ? (json['faqAnswer'] is String
          ? List<FAQItem>.from(
          jsonDecode(json['faqAnswer']).map((x) => FAQItem.fromJson(x)))
          : List<FAQItem>.from(
          (json['faqAnswer'] as List).map((x) => FAQItem.fromJson(x)))
      )
          : [],
      imageUrl: json['imageUrl'] ?? '',
      duration: json['duration'] ?? '',
      addOnService: json['addOnService'] != null
          ? List<AddOnService>.from(
          (json['addOnService'] as List).map((x) => AddOnService.fromJson(x)))
          : [],
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});

  factory FAQItem.fromJson(Map<String, dynamic> json) {
    return FAQItem(
      question: json['question'] ?? '',
      answer: json['answer'] ?? '',
    );
  }
}

class AddOnService {
  final String id;
  final String name;
  final String imageUrl;
  final String totalDuration;

  AddOnService({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.totalDuration,
  });

  factory AddOnService.fromJson(Map<String, dynamic> json) {
    return AddOnService(
      id: json['ID'] ?? '',
      name: json['Name'] ?? '',
      imageUrl: json['ImageURL'] ?? '',
      totalDuration: json['TotalDuration'] ?? '',
    );
  }
}


/*class ServiceDescriptionModel {
  final String id;
  final String serviceName;
  final String primaryImage;
  final String description;
  final List<String> beforeAfterImage;
  final List<String> benefits;
  final List<String> pretreatmentRecommendation;
  final List<String> afterCare;
  final List<String> relatedVideos;
  final List<FAQItem> faqAnswer;
  final String imageUrl;
  final String duration;
  final List<AddOnService>? addOnService;

  ServiceDescriptionModel({
    required this.id,
    required this.serviceName,
    required this.primaryImage,
    required this.description,
    required this.beforeAfterImage,
    required this.benefits,
    required this.pretreatmentRecommendation,
    required this.afterCare,
    required this.relatedVideos,
    required this.faqAnswer,
    required this.imageUrl,
    required this.duration,
    this.addOnService,
  });

  factory ServiceDescriptionModel.fromJson(Map<String, dynamic> json) {
    return ServiceDescriptionModel(
      id: json['id'],
      serviceName: json['serviceName'],
      primaryImage: json['primaryImage'],
      description: json['description'],
      beforeAfterImage: List<String>.from(json['beforeAfterImage']),
      benefits: List<String>.from(json['benefits']),
      pretreatmentRecommendation:
          List<String>.from(json['pretreatmentRecommendation']),
      afterCare: List<String>.from(json['afterCare']),
      relatedVideos: List<String>.from(json['relatedVideos']),
      faqAnswer: (json['faqAnswer'] is String)
          ? List<FAQItem>.from(
              jsonDecode(json['faqAnswer']).map((x) => FAQItem.fromJson(x)))
          : List<FAQItem>.from(
              (json['faqAnswer'] as List).map((x) => FAQItem.fromJson(x))),
      imageUrl: json['imageUrl'] ?? '',
      duration: json['duration'] ?? '',
      addOnService: json['addOnService'] != null
          ? List<AddOnService>.from((json['addOnService'] as List)
              .map((x) => AddOnService.fromJson(x)))
          : null,
    );
  }
}

class FAQItem {
  final String question;
  final String answer;

  FAQItem({required this.question, required this.answer});

  factory FAQItem.fromJson(Map<String, dynamic> json) {
    return FAQItem(
      question: json['question'],
      answer: json['answer'],
    );
  }
}

class AddOnService {
  final String id;
  final String name;
  final String imageUrl;
  final String totalDuration;

  AddOnService({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.totalDuration,
  });

  factory AddOnService.fromJson(Map<String, dynamic> json) {
    return AddOnService(
      id: json['ID'],
      name: json['Name'],
      imageUrl: json['ImageURL'],
      totalDuration: json['TotalDuration'],
    );
  }
}*/
