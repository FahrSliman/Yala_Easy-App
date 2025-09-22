class Device {
  int id;
  String name;
  String description;
  String details;
  String price;
  int categoryId;
  String createdAt;
  String updatedAt;
  String imagePath;
  List<Image> images;

  Device({
    required this.id,
    required this.name,
    required this.description,
    required this.details,
    required this.price,
    required this.categoryId,
    required this.createdAt,
    required this.updatedAt,
    required this.imagePath,
    required this.images,
  });

  factory Device.fromJson(Map<String, dynamic> json) {
    var imagesList = json['images'] as List;
    List<Image> deviceImages = imagesList.map((imageJson) => Image.fromJson(imageJson)).toList();

    return Device(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      details: json['details'],
      price: json['price'],
      categoryId: json['category_id'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      imagePath: json['image_path'],
      images: deviceImages,
    );
  }
}

class Image {
  int id;
  String filename;
  int imageableId;
  String imageableType;
  String createdAt;
  String updatedAt;

  Image({
    required this.id,
    required this.filename,
    required this.imageableId,
    required this.imageableType,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Image.fromJson(Map<String, dynamic> json) {
    return Image(
      id: json['id'],
      filename: json['filename'],
      imageableId: json['imageable_id'],
      imageableType: json['imageable_type'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}