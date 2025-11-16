# Quick Start Guide - QuickCart

## Step 1: Set Up Backend

1. **Open a terminal and navigate to the backend folder:**
   ```bash
   cd backend
   ```

2. **Install Node.js dependencies:**
   ```bash
   npm install
   ```

3. **Create `.env` file in the backend folder:**
   - Copy `.env.example` to `.env` (if it exists)
   - Or create a new `.env` file with:
     ```
     PORT=3000
     DB_HOST=localhost
     DB_USER=root
     DB_PASSWORD=your_mysql_password
     DB_NAME=quickcart
     JWT_SECRET=your_secret_key_here_make_it_long_and_random
     ```

4. **Set up MySQL database:**
   - Make sure MySQL is running
   - Run this command (replace `root` and password as needed):
     ```bash
     mysql -u root -p < database/schema.sql
     ```
   - Or manually create the database and run the SQL file

5. **Start the backend server:**
   ```bash
   npm start
   ```
   - You should see: "QuickCart API server is running on port 3000"
   - Keep this terminal window open!

## Step 2: Set Up Flutter App

1. **Open a NEW terminal window** (keep the backend running)

2. **Navigate to the project root:**
   ```bash
   cd C:\Users\admin\Desktop\Katana\projects\quickcart
   ```

3. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```

4. **Check your API URL:**
   - Open `lib/data/api_client.dart`
   - The default is set to `http://10.0.2.2:3000/api/` (for Android emulator)
   - If using iOS Simulator, change to: `http://localhost:3000/api/`
   - If using a physical device, change to: `http://YOUR_COMPUTER_IP:3000/api/`
     - To find your IP: Run `ipconfig` (Windows) and look for IPv4 Address

5. **Run the Flutter app:**
   ```bash
   flutter run
   ```
   - This will open the app on your connected device/emulator
   - Make sure you have an emulator running or a device connected

## Troubleshooting

### Backend Issues:
- **Port 3000 already in use:** Change PORT in `.env` file
- **MySQL connection error:** Check your MySQL credentials in `.env`
- **Database not found:** Run the schema.sql file to create the database

### Flutter Issues:
- **No devices found:** 
  - For Android: Open Android Studio → AVD Manager → Start an emulator
  - For iOS: Open Xcode → Start a simulator
- **Connection refused:** 
  - Make sure backend is running
  - Check the API URL in `api_client.dart`
  - For physical devices, ensure your phone and computer are on the same network

### Testing the Connection:
- Open browser and go to: `http://localhost:3000/api/health`
- Should see: `{"status":"OK","message":"QuickCart API is running"}`

## What to Expect:

1. **Welcome Screen** - Swipe through feature slides
2. **Login/Sign Up** - Create an account or login
3. **Home Screen** - Browse categories and featured products
4. **Search** - Search for products
5. **Product Details** - View product info and add to cart
6. **Cart** - Manage your shopping cart
7. **Checkout** - Complete your purchase
8. **Order Confirmation** - See your order details

Enjoy shopping! 🛒

