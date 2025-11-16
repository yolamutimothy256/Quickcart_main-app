# Image Storage - Base64 Blobs

QuickCart now supports storing images as base64-encoded blobs in the database instead of URLs.

## Database Setup

1. **Run the migration script** to add `image_data` columns:
   ```bash
   mysql -u root -p < backend/database/update_schema_for_blobs.sql
   ```

   Or manually run:
   ```sql
   ALTER TABLE products ADD COLUMN image_data LONGTEXT AFTER image_url;
   ALTER TABLE categories ADD COLUMN image_data LONGTEXT AFTER image_url;
   ```

## How It Works

- **Backend**: The API automatically converts `image_data` (base64) to `data:image/jpeg;base64,{base64string}` format in the `image_url` field
- **Frontend**: The Flutter app uses `ImageHelper.buildImage()` which automatically detects and displays:
  - Base64 data URLs (starts with `data:image`)
  - Regular HTTP/HTTPS URLs
  - Shows placeholder/error widgets when images are missing

## Adding Images to Products/Categories

### Option 1: Using the Admin API (Recommended)

```bash
POST /api/admin/products/:id/image
Authorization: Bearer <token>
Content-Type: application/json

{
  "image_data": "data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQ..."
}
```

### Option 2: Direct SQL Insert

Convert your image to base64 first, then:

```sql
UPDATE products 
SET image_data = 'base64_encoded_string_here' 
WHERE id = 1;
```

### Converting Images to Base64

**Using Node.js:**
```javascript
const fs = require('fs');
const imageBuffer = fs.readFileSync('path/to/image.jpg');
const base64String = imageBuffer.toString('base64');
console.log(base64String);
```

**Using Online Tools:**
- https://www.base64-image.de/
- https://base64.guru/converter/encode/image

## Backward Compatibility

- The system still supports `image_url` for regular URLs
- If `image_data` exists, it takes priority and is converted to a data URL
- If only `image_url` exists, it's used as-is
- This allows gradual migration from URLs to blobs

