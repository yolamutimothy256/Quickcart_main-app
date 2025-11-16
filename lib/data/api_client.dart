import 'package:dio/dio.dart';
import 'package:quickcart/data/token_manager.dart';
import 'package:quickcart/data/models.dart';

class ApiClient {
  static const String baseUrl = 'https://quickcart-production-93f5.up.railway.app/api/';
  
  late Dio _dio;
  
  ApiClient() {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ));
    
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        final token = TokenManager.getToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
    
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
    ));
  }
  
  // Auth
  Future<AuthResponse> signUp(SignUpRequest request) async {
    final response = await _dio.post('auth/signup', data: request.toJson());
    return AuthResponse.fromJson(response.data);
  }
  
  Future<AuthResponse> login(LoginRequest request) async {
    final response = await _dio.post('auth/login', data: request.toJson());
    return AuthResponse.fromJson(response.data);
  }
  
  Future<MessageResponse> forgotPassword(String email) async {
    final response = await _dio.post('auth/forgot-password', data: {'email': email});
    return MessageResponse.fromJson(response.data);
  }
  
  Future<ProfileResponse> getProfile() async {
    final response = await _dio.get('auth/profile');
    return ProfileResponse.fromJson(response.data);
  }
  
  // Products
  Future<ProductsResponse> getProducts({
    int? categoryId,
    String? search,
    String? sortBy,
    bool? featured,
  }) async {
    final queryParams = <String, dynamic>{};
    if (categoryId != null) queryParams['category_id'] = categoryId;
    if (search != null && search.isNotEmpty) queryParams['search'] = search;
    if (sortBy != null) queryParams['sort_by'] = sortBy;
    if (featured != null) queryParams['featured'] = featured ? 'true' : 'false';
    
    final response = await _dio.get('products', queryParameters: queryParams);
    return ProductsResponse.fromJson(response.data);
  }
  
  Future<ProductDetailResponse> getProduct(int id) async {
    final response = await _dio.get('products/$id');
    return ProductDetailResponse.fromJson(response.data);
  }
  
  Future<CategoriesResponse> getCategories() async {
    final response = await _dio.get('products/categories/all');
    return CategoriesResponse.fromJson(response.data);
  }
  
  // Cart
  Future<CartResponse> getCart() async {
    final response = await _dio.get('cart');
    return CartResponse.fromJson(response.data);
  }
  
  Future<MessageResponse> addToCart(AddToCartRequest request) async {
    final response = await _dio.post('cart/add', data: request.toJson());
    return MessageResponse.fromJson(response.data);
  }
  
  Future<MessageResponse> updateCartItem(int id, int quantity) async {
    final response = await _dio.put('cart/update/$id', data: {'quantity': quantity});
    return MessageResponse.fromJson(response.data);
  }
  
  Future<MessageResponse> removeFromCart(int id) async {
    final response = await _dio.delete('cart/remove/$id');
    return MessageResponse.fromJson(response.data);
  }
  
  // Orders
  Future<OrderResponse> checkout(CheckoutRequest request) async {
    final response = await _dio.post('orders/checkout', data: request.toJson());
    return OrderResponse.fromJson(response.data);
  }
  
  Future<OrdersResponse> getOrders() async {
    final response = await _dio.get('orders');
    return OrdersResponse.fromJson(response.data);
  }
  
  Future<OrderDetailResponse> getOrder(int id) async {
    final response = await _dio.get('orders/$id');
    return OrderDetailResponse.fromJson(response.data);
  }
  
  Future<AddressResponse> addAddress(AddressRequest request) async {
    final response = await _dio.post('orders/address', data: request.toJson());
    return AddressResponse.fromJson(response.data);
  }
}

