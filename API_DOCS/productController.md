# Product Controller API

## Endpoints

### Create Product
- **POST** `/products`
- **Request Body:**
```json
{
  "title": "string (required)",
  "description": "string (optional)",
  "price": 100.0,
  "categoryId": "string (Category ObjectId, required)",
  "stock": 10,
  "labels": ["front", "back"],
  "images": [ /* image files, sent as multipart/form-data */ ]
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Product created successfully!",
  "data": {
    "_id": "string",
    "title": "string",
    "slug": "string",
    "description": "string",
    "price": 100.0,
    "categoryId": "string",
    "stock": 10,
    "images": [
      { "url": "/uploads/filename.jpg", "labels": ["front"] }
    ],
    "averageRating": 0,
    "numReviews": 0,
    "active": true,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Get All Products
- **GET** `/products`
- **Query Params:** `page`, `limit`, `sort`, `category`, `minPrice`, `maxPrice`, `search`
- **Response:**
```json
{
  "success": true,
  "data": {
    "products": [
      {
        "_id": "string",
        "title": "string",
        "slug": "string",
        "description": "string",
        "price": 100.0,
        "categoryId": {
          "_id": "string",
          "name": "string",
          "slug": "string",
          "description": "string",
          "createdAt": "date",
          "updatedAt": "date"
        },
        "stock": 10,
        "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
        "averageRating": 0,
        "numReviews": 0,
        "active": true,
        "createdAt": "date",
        "updatedAt": "date"
      }
    ],
    "pagination": {
      "total": 100,
      "page": 1,
      "pages": 10
    }
  }
}
```

### Get Product by Slug
- **GET** `/products/:slug`
- **Response:**
```json
{
  "success": true,
  "data": {
    "product": {
      "_id": "string",
      "title": "string",
      "slug": "string",
      "description": "string",
      "price": 100.0,
      "categoryId": {
        "_id": "string",
        "name": "string",
        "slug": "string",
        "description": "string",
        "createdAt": "date",
        "updatedAt": "date"
      },
      "stock": 10,
      "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
      "averageRating": 0,
      "numReviews": 0,
      "active": true,
      "createdAt": "date",
      "updatedAt": "date"
    },
    "relatedProducts": [
      {
        "_id": "string",
        "title": "string",
        "price": 100.0,
        "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
        "slug": "string"
      }
    ],
    "reviews": [
      {
        "_id": "string",
        "productId": "string",
        "userId": {
          "_id": "string",
          "fullname": "string"
        },
        "rating": 5,
        "comment": "string",
        "createdAt": "date"
      }
    ],
    "statistics": {
      "averageRating": 0,
      "totalReviews": 0,
      "ratingDistribution": [5, 4, 3, 2, 1]
    }
  }
}
```

### Update Product
- **PATCH** `/products/:slug`
- **Request Body:**
```json
{
  "title": "string (optional)",
  "description": "string (optional)",
  "price": 100.0,
  "categoryId": "string (Category ObjectId)",
  "stock": 10,
  "labels": ["front", "back"]
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Product updated successfully!",
  "data": {
    "_id": "string",
    "title": "string",
    "slug": "string",
    "description": "string",
    "price": 100.0,
    "categoryId": "string",
    "stock": 10,
    "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
    "averageRating": 0,
    "numReviews": 0,
    "active": true,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Delete Product
- **DELETE** `/products/:slug`
- **Response:**
```json
{
  "success": true,
  "message": "Product deleted successfully!"
}
``` 