// import 'dart:convert';

// class HomescreenModel {
//   final String? id;
//   final List<Promotion>? promotions;
//   final List<MembershipOffer>? membershipOffers;
//   final List<String>? vlogLinks;
//   final List<SkinCareBundle>? skinCareBundles;
//   final List<ProviderSpotlight>? providerSpotLight;

//   HomescreenModel({
//     this.id,
//     this.promotions,
//     this.membershipOffers,
//     this.vlogLinks,
//     this.skinCareBundles,
//     this.providerSpotLight,
//   });

//   factory HomescreenModel.fromJson(Map<String, dynamic> json) {
//     return HomescreenModel(
//       id: json['id'] as String?,
//       promotions: (json['promotions'] != null)
//           ? (jsonDecode(json['promotions']) as List)
//               .map((e) => Promotion.fromJson(e))
//               .toList()
//           : null,
//       membershipOffers: (json['membershipOffers'] != null)
//           ? (jsonDecode(json['membershipOffers']) as List)
//               .map((e) => MembershipOffer.fromJson(e))
//               .toList()
//           : null,
//       vlogLinks: (json['vlogLinks'] as List<dynamic>?)
//           ?.map((e) => e.toString())
//           .toList(),
//       skinCareBundles: (json['skinCareBundles'] != null)
//           ? (jsonDecode(json['skinCareBundles']) as List)
//               .map((e) => SkinCareBundle.fromJson(e))
//               .toList()
//           : null,
//       providerSpotLight: (json['providerSpotLight'] != null)
//           ? (jsonDecode(json['providerSpotLight']) as List)
//               .map((e) => ProviderSpotlight.fromJson(e))
//               .toList()
//           : null,
//     );
//   }
// }

// // -------------------- Sub Models --------------------

// class Promotion {
//   final String? image;
//   final String? title;
//   final String? text;
//   final String? category;
//   final String? service;

//   Promotion({this.image, this.title, this.text, this.category, this.service});

//   factory Promotion.fromJson(Map<String, dynamic> json) {
//     return Promotion(
//       image: json['image'],
//       title: json['title'],
//       text: json['text'],
//       category: json['category'],
//       service: json['service'],
//     );
//   }
// }

// class MembershipOffer {
//   final String? displayImage;
//   final String? offerImage1;
//   final String? offerImage2;

//   MembershipOffer({this.displayImage, this.offerImage1, this.offerImage2});

//   factory MembershipOffer.fromJson(Map<String, dynamic> json) {
//     return MembershipOffer(
//       displayImage: json['displayImage'],
//       offerImage1: json['offerImage1'],
//       offerImage2: json['offerImage2'],
//     );
//   }
// }

// class SkinCareBundle {
//   final String? title;
//   final String? text;
//   final String? image;

//   SkinCareBundle({this.title, this.text, this.image});

//   factory SkinCareBundle.fromJson(Map<String, dynamic> json) {
//     return SkinCareBundle(
//       title: json['title'],
//       text: json['text'],
//       image: json['image'],
//     );
//   }
// }

// class ProviderSpotlight {
//   final String? nameWithQualification;
//   final String? role;
//   final String? decription;
//   final String? image;

//   ProviderSpotlight({this.nameWithQualification, this.role, this.decription, this.image});

//   factory ProviderSpotlight.fromJson(Map<String, dynamic> json) {
//     return ProviderSpotlight(
//       nameWithQualification: json['nameWithQualification'],
//       role: json['role'],
//       decription: json['decription'],
//       image: json['image'],
//     );
//   }
// }

class HomescreenModel {
  String? id;
  List<Promotions>? promotions;
  List<MembershipOffers>? membershipOffers;
  List<String>? vlogLinks;
  List<SkinCareBundles>? skinCareBundles;
  List<ProviderSpotLight>? providerSpotLight;

  HomescreenModel(
      {this.id,
      this.promotions,
      this.membershipOffers,
      this.vlogLinks,
      this.skinCareBundles,
      this.providerSpotLight});

  HomescreenModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    if (json['promotions'] != null) {
      promotions = <Promotions>[];
      json['promotions'].forEach((v) {
        promotions!.add(new Promotions.fromJson(v));
      });
    }
    if (json['membershipOffers'] != null) {
      membershipOffers = <MembershipOffers>[];
      json['membershipOffers'].forEach((v) {
        membershipOffers!.add(new MembershipOffers.fromJson(v));
      });
    }
    vlogLinks = json['vlogLinks'].cast<String>();
    if (json['skinCareBundles'] != null) {
      skinCareBundles = <SkinCareBundles>[];
      json['skinCareBundles'].forEach((v) {
        skinCareBundles!.add(new SkinCareBundles.fromJson(v));
      });
    }
    if (json['providerSpotLight'] != null) {
      providerSpotLight = <ProviderSpotLight>[];
      json['providerSpotLight'].forEach((v) {
        providerSpotLight!.add(new ProviderSpotLight.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    if (this.promotions != null) {
      data['promotions'] = this.promotions!.map((v) => v.toJson()).toList();
    }
    if (this.membershipOffers != null) {
      data['membershipOffers'] =
          this.membershipOffers!.map((v) => v.toJson()).toList();
    }
    data['vlogLinks'] = this.vlogLinks;
    if (this.skinCareBundles != null) {
      data['skinCareBundles'] =
          this.skinCareBundles!.map((v) => v.toJson()).toList();
    }
    if (this.providerSpotLight != null) {
      data['providerSpotLight'] =
          this.providerSpotLight!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Promotions {
  String? BannerImage;
  String? title;
  String? text;
  String? URL;
  String? category;
  String? service;
  int? ID;
  String? ImageURL;
  int? TotalDuration;
  int? Price;

  Promotions(
      {this.BannerImage,
      this.title,
      this.text,
      this.URL,
      this.category,
      this.service,
      this.ID,
      this.Price,
      this.ImageURL,
      this.TotalDuration});

  Promotions.fromJson(Map<String, dynamic> json) {
    BannerImage = json['BannerImage'];
    title = json['title'];
    text = json['text'];
    URL = json['URL'];
    category = json['category'];
    service = json['service'];
    ID = json['ID'] ?? 0;
    Price = json['Price'] ?? 0;
    ImageURL = json['ImageURL'] ?? '';
    TotalDuration = json['TotalDuration'] ?? 0;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['BannerImage'] = this.BannerImage;
    data['title'] = this.title;
    data['text'] = this.text;
    data['URL'] = this.URL;
    data['category'] = this.category;
    data['service'] = this.service;
    data['ID'] = this.ID;
    data['ImageURL'] = this.ImageURL;
    data['TotalDuration'] = this.TotalDuration;
    return data;
  }
}

class MembershipOffers {
  String? displayImage;
  String? offerImage1;
  String? offerImage2;

  MembershipOffers({this.displayImage, this.offerImage1, this.offerImage2});

  MembershipOffers.fromJson(Map<String, dynamic> json) {
    displayImage = json['displayImage'];
    offerImage1 = json['offerImage1'];
    offerImage2 = json['offerImage2'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayImage'] = this.displayImage;
    data['offerImage1'] = this.offerImage1;
    data['offerImage2'] = this.offerImage2;
    return data;
  }
}

class SkinCareBundles {
  String? title;
  String? text;
  String? image;
  String? url;

  SkinCareBundles({this.title, this.text, this.image, this.url});

  SkinCareBundles.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    text = json['text'];
    image = json['image'];
    url = json["url"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['text'] = this.text;
    data['image'] = this.image;
    data['url'] = this.url;
    return data;
  }
}

class ProviderSpotLight {
  String? nameWithQualification;
  String? role;
  String? description;
  String? image;

  ProviderSpotLight(
      {this.nameWithQualification, this.role, this.description, this.image});

  ProviderSpotLight.fromJson(Map<String, dynamic> json) {
    nameWithQualification = json['nameWithQualification'];
    role = json['role'];
    description = json['description'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['nameWithQualification'] = this.nameWithQualification;
    data['role'] = this.role;
    data['description'] = this.description;
    data['image'] = this.image;
    return data;
  }
}
