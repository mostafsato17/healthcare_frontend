class ProductModel {
  int? id;
  String? productName;
  String? productPhoto;
  String? productDesc;
  int? productQuantity;
  String? productPrice;
  String? productNewPrice;
  String? productRating;
  int? productMlOrPcs;
  String? createdAt;
  String? updatedAt;

  ProductModel({
    this.id,
    this.productName,
    this.productPhoto,
    this.productDesc,
    this.productQuantity,
    this.productPrice,
    this.productNewPrice,
    this.productRating,
    this.productMlOrPcs,
    this.createdAt,
    this.updatedAt,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productName = json['product_name'];
    productPhoto = json['product_photo'];
    productDesc = json['product_desc'];
    productQuantity = json['product_quantity'];
    productPrice = json['product_price'];
    productNewPrice = json['product_newprice'];
    productRating = json['product_rating'];
    productMlOrPcs = json['product_ml_or_pcs'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_name'] = this.productName;
    data['product_photo'] = this.productPhoto;
    data['product_desc'] = this.productDesc;
    data['product_quantity'] = this.productQuantity;
    data['product_price'] = this.productPrice;
    data['product_newprice'] = this.productNewPrice;
    data['product_rating'] = this.productRating;
    data['product_ml_or_pcs'] = this.productMlOrPcs;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
