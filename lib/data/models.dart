// Request Models
class SignUpRequest {
  final String fullName;
  final String email;
  final String password;

  SignUpRequest({
    required this.fullName,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'full_name': fullName,
    'email': email,
    'password': password,
  };
}

class LoginRequest {
  final String email;
  final String password;

  LoginRequest({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'password': password,
  };
}

class AddToCartRequest {
  final int productId;
  final int quantity;

  AddToCartRequest({
    required this.productId,
    required this.quantity,
  });

  Map<String, dynamic> toJson() => {
    'product_id': productId,
    'quantity': quantity,
  };
}

class CheckoutRequest {
  final int? shippingAddressId;
  final String shippingMethod;
  final String paymentMethod;
  final String? streetAddress;
  final String? city;
  final String? state;
  final String? zipCode;
  final String? country;

  CheckoutRequest({
    this.shippingAddressId,
    required this.shippingMethod,
    required this.paymentMethod,
    this.streetAddress,
    this.city,
    this.state,
    this.zipCode,
    this.country,
  });

  Map<String, dynamic> toJson() {
    final json = <String, dynamic>{
      'shipping_method': shippingMethod,
      'payment_method': paymentMethod,
    };
    if (shippingAddressId != null) json['shipping_address_id'] = shippingAddressId;
    if (streetAddress != null) json['street_address'] = streetAddress;
    if (city != null) json['city'] = city;
    if (state != null) json['state'] = state;
    if (zipCode != null) json['zip_code'] = zipCode;
    if (country != null) json['country'] = country;
    return json;
  }
}

class AddressRequest {
  final String streetAddress;
  final String city;
  final String? state;
  final String? zipCode;
  final String country;
  final bool isDefault;

  AddressRequest({
    required this.streetAddress,
    required this.city,
    this.state,
    this.zipCode,
    this.country = 'USA',
    this.isDefault = false,
  });

  Map<String, dynamic> toJson() => {
    'street_address': streetAddress,
    'city': city,
    if (state != null) 'state': state,
    if (zipCode != null) 'zip_code': zipCode,
    'country': country,
    'is_default': isDefault,
  };
}

// Response Models
class AuthResponse {
  final String message;
  final String token;
  final User user;

  AuthResponse({
    required this.message,
    required this.token,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
    message: json['message'],
    token: json['token'],
    user: User.fromJson(json['user']),
  );
}

class MessageResponse {
  final String message;

  MessageResponse({required this.message});

  factory MessageResponse.fromJson(Map<String, dynamic> json) => MessageResponse(
    message: json['message'],
  );
}

class ProfileResponse {
  final User user;
  final List<Address> addresses;

  ProfileResponse({
    required this.user,
    required this.addresses,
  });

  factory ProfileResponse.fromJson(Map<String, dynamic> json) => ProfileResponse(
    user: User.fromJson(json['user']),
    addresses: (json['addresses'] as List)
        .map((a) => Address.fromJson(a))
        .toList(),
  );
}

class ProductsResponse {
  final List<Product> products;

  ProductsResponse({required this.products});

  factory ProductsResponse.fromJson(Map<String, dynamic> json) => ProductsResponse(
    products: (json['products'] as List)
        .map((p) => Product.fromJson(p))
        .toList(),
  );
}

class ProductDetailResponse {
  final Product product;
  final List<Review> reviews;

  ProductDetailResponse({
    required this.product,
    required this.reviews,
  });

  factory ProductDetailResponse.fromJson(Map<String, dynamic> json) => ProductDetailResponse(
    product: Product.fromJson(json['product']),
    reviews: (json['reviews'] as List)
        .map((r) => Review.fromJson(r))
        .toList(),
  );
}

class CategoriesResponse {
  final List<Category> categories;

  CategoriesResponse({required this.categories});

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) => CategoriesResponse(
    categories: (json['categories'] as List)
        .map((c) => Category.fromJson(c))
        .toList(),
  );
}

class CartResponse {
  final List<CartItem> cartItems;
  final String subtotal;

  CartResponse({
    required this.cartItems,
    required this.subtotal,
  });

  factory CartResponse.fromJson(Map<String, dynamic> json) => CartResponse(
    cartItems: (json['cartItems'] as List)
        .map((c) => CartItem.fromJson(c))
        .toList(),
    subtotal: json['subtotal'],
  );
}

class OrderResponse {
  final String message;
  final Order order;

  OrderResponse({
    required this.message,
    required this.order,
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) => OrderResponse(
    message: json['message'],
    order: Order.fromJson(json['order']),
  );
}

class OrdersResponse {
  final List<Order> orders;

  OrdersResponse({required this.orders});

  factory OrdersResponse.fromJson(Map<String, dynamic> json) => OrdersResponse(
    orders: (json['orders'] as List)
        .map((o) => Order.fromJson(o))
        .toList(),
  );
}

class OrderDetailResponse {
  final Order order;

  OrderDetailResponse({required this.order});

  factory OrderDetailResponse.fromJson(Map<String, dynamic> json) => OrderDetailResponse(
    order: Order.fromJson(json['order']),
  );
}

class AddressResponse {
  final String message;
  final int addressId;

  AddressResponse({
    required this.message,
    required this.addressId,
  });

  factory AddressResponse.fromJson(Map<String, dynamic> json) => AddressResponse(
    message: json['message'],
    addressId: json['address_id'],
  );
}

// Data Models
class User {
  final int id;
  final String fullName;
  final String email;
  final String? phone;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    this.phone,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'],
    fullName: json['full_name'],
    email: json['email'],
    phone: json['phone'],
  );
}

class Address {
  final int id;
  final int userId;
  final String streetAddress;
  final String city;
  final String? state;
  final String? zipCode;
  final String country;
  final bool isDefault;

  Address({
    required this.id,
    required this.userId,
    required this.streetAddress,
    required this.city,
    this.state,
    this.zipCode,
    this.country = 'USA',
    this.isDefault = false,
  });

  factory Address.fromJson(Map<String, dynamic> json) => Address(
    id: json['id'],
    userId: json['user_id'],
    streetAddress: json['street_address'],
    city: json['city'],
    state: json['state'],
    zipCode: json['zip_code'],
    country: json['country'] ?? 'USA',
    isDefault: json['is_default'] ?? false,
  );
}

class Category {
  final int id;
  final String name;
  final String? description;
  final String? imageUrl;

  Category({
    required this.id,
    required this.name,
    this.description,
    this.imageUrl,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
    name: json['name']?.toString() ?? '',
    description: json['description']?.toString(),
    imageUrl: json['image_url']?.toString(),
  );
}

class Product {
  final int id;
  final String name;
  final String? description;
  final String price;
  final int? categoryId;
  final String? categoryName;
  final String? imageUrl;
  final int stockQuantity;
  final String rating;
  final int reviewCount;
  final bool isFeatured;

  Product({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.categoryId,
    this.categoryName,
    this.imageUrl,
    required this.stockQuantity,
    required this.rating,
    required this.reviewCount,
    required this.isFeatured,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] is int ? json['id'] : int.parse(json['id'].toString()),
    name: json['name']?.toString() ?? '',
    description: json['description']?.toString(),
    price: json['price']?.toString() ?? '0.00',
    categoryId: json['category_id'] is int ? json['category_id'] : (json['category_id'] != null ? int.tryParse(json['category_id'].toString()) : null),
    categoryName: json['category_name']?.toString(),
    imageUrl: json['image_url']?.toString(),
    stockQuantity: json['stock_quantity'] is int ? json['stock_quantity'] : int.tryParse(json['stock_quantity']?.toString() ?? '0') ?? 0,
    rating: json['rating']?.toString() ?? '0.00',
    reviewCount: json['review_count'] is int ? json['review_count'] : int.tryParse(json['review_count']?.toString() ?? '0') ?? 0,
    isFeatured: json['is_featured'] == true || json['is_featured'] == 1,
  );
}

class Review {
  final int id;
  final int productId;
  final int userId;
  final String fullName;
  final int rating;
  final String? reviewText;
  final String createdAt;

  Review({
    required this.id,
    required this.productId,
    required this.userId,
    required this.fullName,
    required this.rating,
    this.reviewText,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    id: json['id'],
    productId: json['product_id'],
    userId: json['user_id'],
    fullName: json['full_name'],
    rating: json['rating'],
    reviewText: json['review_text'],
    createdAt: json['created_at'],
  );
}

class CartItem {
  final int id;
  final int userId;
  final int productId;
  final int quantity;
  final String name;
  final String price;
  final String? imageUrl;
  final int stockQuantity;

  CartItem({
    required this.id,
    required this.userId,
    required this.productId,
    required this.quantity,
    required this.name,
    required this.price,
    this.imageUrl,
    required this.stockQuantity,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) => CartItem(
    id: json['id'],
    userId: json['user_id'],
    productId: json['product_id'],
    quantity: json['quantity'],
    name: json['name'],
    price: json['price'].toString(),
    imageUrl: json['image_url'],
    stockQuantity: json['stock_quantity'],
  );
}

class Order {
  final int id;
  final int userId;
  final String orderNumber;
  final int shippingAddressId;
  final String shippingMethod;
  final String paymentMethod;
  final String subtotal;
  final String shippingCost;
  final String total;
  final String status;
  final String? estimatedDeliveryDate;
  final String createdAt;
  final String? streetAddress;
  final String? city;
  final String? state;
  final String? zipCode;
  final String? country;
  final List<OrderItem>? items;

  Order({
    required this.id,
    required this.userId,
    required this.orderNumber,
    required this.shippingAddressId,
    required this.shippingMethod,
    required this.paymentMethod,
    required this.subtotal,
    required this.shippingCost,
    required this.total,
    required this.status,
    this.estimatedDeliveryDate,
    required this.createdAt,
    this.streetAddress,
    this.city,
    this.state,
    this.zipCode,
    this.country,
    this.items,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'],
    userId: json['user_id'],
    orderNumber: json['order_number'],
    shippingAddressId: json['shipping_address_id'],
    shippingMethod: json['shipping_method'],
    paymentMethod: json['payment_method'],
    subtotal: json['subtotal'].toString(),
    shippingCost: json['shipping_cost'].toString(),
    total: json['total'].toString(),
    status: json['status'],
    estimatedDeliveryDate: json['estimated_delivery_date'],
    createdAt: json['created_at'],
    streetAddress: json['street_address'],
    city: json['city'],
    state: json['state'],
    zipCode: json['zip_code'],
    country: json['country'],
    items: json['items'] != null
        ? (json['items'] as List).map((i) => OrderItem.fromJson(i)).toList()
        : null,
  );
}

class OrderItem {
  final int id;
  final int orderId;
  final int productId;
  final int quantity;
  final String price;
  final String? name;
  final String? imageUrl;

  OrderItem({
    required this.id,
    required this.orderId,
    required this.productId,
    required this.quantity,
    required this.price,
    this.name,
    this.imageUrl,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
    id: json['id'],
    orderId: json['order_id'],
    productId: json['product_id'],
    quantity: json['quantity'],
    price: json['price'].toString(),
    name: json['name'],
    imageUrl: json['image_url'],
  );
}

