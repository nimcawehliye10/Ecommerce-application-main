# Cart Item Controller API

## Endpoints

### Create or Update Cart Item
- **POST** `/cart`
- **Request Body:**
```json
{
  "userId": "string (User ObjectId, required)",
  "productId": "string (Product ObjectId, required)",
  "quantity": 1
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Cart updated",
  "data": {
    "_id": "string",
    "userId": "string",
    "productId": {
      "_id": "string",
      "title": "string",
      "price": 100.0,
      "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
      "stock": 10,
      "slug": "string"
    },
    "quantity": 1,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Get All Cart Items for User
- **GET** `/cart/:userId`
- **Query Params:** `page`, `limit`
- **Response:**
```json
{
  "success": true,
  "data": {
    "items": [
      {
        "_id": "string",
        "userId": "string",
        "productId": {
          "_id": "string",
          "title": "string",
          "price": 100.0,
          "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
          "stock": 10,
          "slug": "string"
        },
        "quantity": 1,
        "createdAt": "date",
        "updatedAt": "date"
      }
    ],
    "pagination": {
      "total": 10,
      "page": 1,
      "pages": 1
    },
    "cartSummary": {
      "totalItems": 2,
      "totalValue": 200.0
    }
  }
}
```

### Update Cart Item
- **PATCH** `/cart/:id`
- **Request Body:**
```json
{
  "quantity": 2
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Cart item updated",
  "data": {
    "_id": "string",
    "userId": "string",
    "productId": {
      "_id": "string",
      "title": "string",
      "price": 100.0,
      "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
      "stock": 10,
      "slug": "string"
    },
    "quantity": 2,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Delete Cart Item
- **DELETE** `/cart/:id`
- **Response:**
```json
{
  "success": true,
  "message": "Item deleted"
}
```

### Clear User Cart
- **DELETE** `/cart/clear/:userId`
- **Response:**
```json
{
  "success": true,
  "message": "Cart cleared",
  "data": {
    "deletedCount": 3
  }
}
``` 