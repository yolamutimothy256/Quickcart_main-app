<<<<<<< HEAD
# QuickCart - Your One-Stop Mobile Shopping Hub

QuickCart is a streamlined, user-friendly mobile shopping application designed for a seamless and efficient shopping experience. Built with Flutter (Dart) for the mobile app and Node.js/Express with MySQL for the backend.

## Project Structure

```
quickcart/
├── backend/              # Node.js/Express backend API
│   ├── config/           # Database configuration
│   ├── database/         # SQL schema and migrations
│   ├── middleware/       # Authentication middleware
│   ├── routes/           # API routes
│   └── server.js         # Main server file
├── lib/                  # Flutter app source (Dart)
│   ├── data/            # API client and data models
│   └── ui/              # Flutter screens and widgets
└── pubspec.yaml         # Flutter dependencies
```

## Setup Instructions

### Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Install dependencies:**
   ```bash
   npm install
   ```

3. **Configure environment:**
   - Copy `.env.example` to `.env`
   - Update database credentials and JWT secret:
     ```
     PORT=3000
     DB_HOST=localhost
     DB_USER=root
     DB_PASSWORD=your_password
     DB_NAME=quickcart
     JWT_SECRET=your_jwt_secret_key_here
     ```

4. **Setup MySQL database:**
   - Make sure MySQL is installed and running
   - Run the SQL script:
     ```bash
     mysql -u root -p < database/schema.sql
     ```

5. **Start the server:**
   ```bash
   npm start
   # or for development with auto-reload:
   npm run dev
   ```

The API will be available at `http://localhost:3000`

### Flutter App Setup

1. **Install Flutter:**
   - Make sure Flutter SDK is installed on your system
   - Verify installation: `flutter doctor`

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Update API Base URL:**
   - Open `lib/data/api_client.dart`
   - Update `baseUrl`:
     - For Android Emulator: `http://10.0.2.2:3000/api/`
     - For iOS Simulator: `http://localhost:3000/api/`
     - For Physical Device: `http://YOUR_COMPUTER_IP:3000/api/`

4. **Run the app:**
   ```bash
   flutter run
   ```

## Features

### Functionality 1: User Onboarding and Authentication
- Welcome/Onboarding screen with feature highlights
- Login screen with email and password
- Sign-up screen with validation
- Forgot password functionality

### Functionality 2: Product Catalog and Discovery
- Home screen with search bar, categories, and featured products
- Search and filter products by category, price, and rating
- Product detail screen with images, description, reviews, and ratings

### Functionality 3: Shopping Cart and Checkout
- Shopping cart with quantity management
- Multi-step checkout process:
  - Shipping address input
  - Shipping method selection
  - Payment method selection
  - Order summary
- Order confirmation screen with order details

## API Endpoints

### Authentication
- `POST /api/auth/signup` - Create new user account
- `POST /api/auth/login` - Login user
- `POST /api/auth/forgot-password` - Request password reset
- `GET /api/auth/profile` - Get user profile (requires auth)

### Products
- `GET /api/products` - Get all products (supports query params: category_id, search, sort_by, featured)
- `GET /api/products/:id` - Get product details
- `GET /api/products/categories/all` - Get all categories

### Cart
- `GET /api/cart` - Get user's cart (requires auth)
- `POST /api/cart/add` - Add item to cart (requires auth)
- `PUT /api/cart/update/:id` - Update cart item quantity (requires auth)
- `DELETE /api/cart/remove/:id` - Remove item from cart (requires auth)

### Orders
- `POST /api/orders/checkout` - Create order (requires auth)
- `GET /api/orders` - Get user's orders (requires auth)
- `GET /api/orders/:id` - Get order details (requires auth)
- `POST /api/orders/address` - Add shipping address (requires auth)

## Database Schema

The database includes the following tables:
- `users` - User accounts
- `addresses` - Shipping addresses
- `categories` - Product categories
- `products` - Product catalog
- `cart` - Shopping cart items
- `orders` - Order records
- `order_items` - Order line items
- `product_reviews` - Product reviews and ratings

## Technologies Used

### Backend
- Node.js
- Express.js
- MySQL
- JWT for authentication
- bcryptjs for password hashing

### Mobile App
- Flutter (Dart)
- Provider for state management
- Dio for HTTP requests
- GoRouter for navigation
- Cached Network Image for image loading
- SharedPreferences for local storage

## Notes

- The backend uses JWT tokens for authentication. Tokens are stored in SharedPreferences on the Flutter app.
- For Android emulator, use `10.0.2.2` instead of `localhost` to access the backend.
- For iOS simulator, use `localhost`.
- For physical devices, use your computer's local IP address.
- Sample products and categories are included in the database schema.

## License

This project is created for educational purposes.
=======
# Quickcart_main-app
>>>>>>> e1a3c0ee140e9b0c20559a6d22b7bff8cf2ba40f
