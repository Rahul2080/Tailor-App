class DataListModel {
  final TailorNearYou tailorNearYou;
  final DesignsByArya designsByArya;
  final MostPopular mostPopular;
  final AllTimeFav allTimeFav;
  final Lehenga lehenga;
  final TopSaled topSaled;
  final BreezyCotton breezyCotton;
  final TopSaled topSaled2;
  final FriendlyFloral friendlyFloral;

  DataListModel({
    required this.tailorNearYou,
    required this.designsByArya,
    required this.mostPopular,
    required this.allTimeFav,
    required this.lehenga,
    required this.topSaled,
    required this.breezyCotton,
    required this.topSaled2,
    required this.friendlyFloral,
  });

  factory DataListModel.fromJson(Map<String, dynamic> json) {
    return DataListModel(
      tailorNearYou: TailorNearYou.fromJson(json['tailor_near_you'] ?? {}),
      designsByArya: DesignsByArya.fromJson(json['designs_by_arya'] ?? {}),
      mostPopular: MostPopular.fromJson(json['most_popular'] ?? {}),
      allTimeFav: AllTimeFav.fromJson(json['all_time_fav'] ?? {}),
      lehenga: Lehenga.fromJson(json['lehenga'] ?? {}),
      topSaled: TopSaled.fromJson(json['top_saled'] ?? {}),
      breezyCotton: BreezyCotton.fromJson(json['breezy_cotton'] ?? {}),
      topSaled2: TopSaled.fromJson(json['top_saled_2'] ?? {}),
      friendlyFloral: FriendlyFloral.fromJson(json['friendly_floral'] ?? {}),
    );
  }
}

class TailorNearYou {
  final String sectionTitle;
  final Profile profile;

  TailorNearYou({required this.sectionTitle, required this.profile});

  factory TailorNearYou.fromJson(Map<String, dynamic> json) {
    return TailorNearYou(
      sectionTitle: json['section_title'] ?? '',
      profile: Profile.fromJson(json['profile'] ?? {}),
    );
  }
}

class Profile {
  final String name;
  final String designation;
  final String image;
  final bool hasFollowButton;
  final bool hasLikeButton;
  final bool hasShareButton;
  final bool viewMore;

  Profile({
    required this.name,
    required this.designation,
    required this.image,
    required this.hasFollowButton,
    required this.hasLikeButton,
    required this.hasShareButton,
    required this.viewMore,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      name: json['name'] ?? '',
      designation: json['designation'] ?? '',
      image: json['image'] ?? '',
      hasFollowButton: json['has_follow_button'] ?? false,
      hasLikeButton: json['has_like_button'] ?? false,
      hasShareButton: json['has_share_button'] ?? false,
      viewMore: json['view_more'] ?? false,
    );
  }
}

class DesignsByArya {
  final String sectionTitle;
  final String subtitle;
  final List<Category> categories;

  DesignsByArya({required this.sectionTitle, required this.subtitle, required this.categories});

  factory DesignsByArya.fromJson(Map<String, dynamic> json) {
    return DesignsByArya(
      sectionTitle: json['section_title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      categories: (json['categories'] as List? ?? []).map((e) => Category.fromJson(e ?? {})).toList(),
    );
  }
}

class Category {
  final int id;
  final String name;
  final String image;

  Category({required this.id, required this.name, required this.image});

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      image: json['image'] ?? '',
    );
  }
}

class MostPopular {
  final String sectionTitle;
  final List<Product> products;

  MostPopular({required this.sectionTitle, required this.products});

  factory MostPopular.fromJson(Map<String, dynamic> json) {
    return MostPopular(
      sectionTitle: json['section_title'] ?? '',
      products: (json['products'] as List? ?? []).map((e) => Product.fromJson(e ?? {})).toList(),
    );
  }
}

class Product {
  final int id;
  final String name;
  final String description;
  final String image;
  final int price;
  final int originalPrice;
  final String currency;
  final double rating;
  final String reviewsCount;
  final bool hasWishlist;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.originalPrice,
    required this.currency,
    required this.rating,
    required this.reviewsCount,
    required this.hasWishlist,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      image: json['image'] ?? '',
      price: json['price'] ?? 0,
      originalPrice: json['original_price'] ?? 0,
      currency: json['currency'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      reviewsCount: json['reviews_count'] ?? '',
      hasWishlist: json['has_wishlist'] ?? false,
    );
  }
}

class AllTimeFav {
  final String sectionTitle;
  final List<Banner> banners;

  AllTimeFav({required this.sectionTitle, required this.banners});

  factory AllTimeFav.fromJson(Map<String, dynamic> json) {
    return AllTimeFav(
      sectionTitle: json['section_title'] ?? '',
      banners: (json['banners'] as List? ?? []).map((e) => Banner.fromJson(e ?? {})).toList(),
    );
  }
}

class Banner {
  final int id;
  final String title;
  final String subtitle;
  final String image;
  final String? brand;

  Banner({required this.id, required this.title, required this.subtitle, required this.image, this.brand});

  factory Banner.fromJson(Map<String, dynamic> json) {
    return Banner(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      image: json['image'] ?? '',
      brand: json['brand'],
    );
  }
}

class Lehenga {
  final String sectionTitle;
  final Banner banner;

  Lehenga({required this.sectionTitle, required this.banner});

  factory Lehenga.fromJson(Map<String, dynamic> json) {
    return Lehenga(
      sectionTitle: json['section_title'] ?? '',
      banner: Banner.fromJson(json['banner'] ?? {}),
    );
  }
}

class TopSaled {
  final String sectionTitle;
  final List<Product> products;

  TopSaled({required this.sectionTitle, required this.products});

  factory TopSaled.fromJson(Map<String, dynamic> json) {
    return TopSaled(
      sectionTitle: json['section_title'] ?? '',
      products: (json['products'] as List? ?? []).map((e) => Product.fromJson(e ?? {})).toList(),
    );
  }
}

class BreezyCotton {
  final String sectionTitle;
  final Banner banner;

  BreezyCotton({required this.sectionTitle, required this.banner});

  factory BreezyCotton.fromJson(Map<String, dynamic> json) {
    return BreezyCotton(
      sectionTitle: json['section_title'] ?? '',
      banner: Banner.fromJson(json['banner'] ?? {}),
    );
  }
}

class FriendlyFloral {
  final String sectionTitle;
  final Banner banner;

  FriendlyFloral({required this.sectionTitle, required this.banner});

  factory FriendlyFloral.fromJson(Map<String, dynamic> json) {
    return FriendlyFloral(
      sectionTitle: json['section_title'] ?? '',
      banner: Banner.fromJson(json['banner'] ?? {}),
    );
  }
}