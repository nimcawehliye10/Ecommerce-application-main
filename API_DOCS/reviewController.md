# Review Controller API

## Endpoints

### Create Review
- **POST** `/reviews`
- **Request Body:**
```json
{
  "productId": "string (Product ObjectId, required)",
  "rating": 5,
  "comment": "string (required)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Review created successfully",
  "data": {
    "_id": "string",
    "productId": "string",
    "userId": {
      "_id": "string",
      "fullname": "string",
      "avatar": "string (optional)"
    },
    "rating": 5,
    "comment": "string",
    "createdAt": "date"
  }
}
```

### Get All Reviews
- **GET** `/reviews`
- **Query Params:** `page`, `limit`, `sort`
- **Response:**
```json
{
  "success": true,
  "data": {
    "reviews": [
      {
        "_id": "string",
        "productId": {
          "_id": "string",
          "title": "string",
          "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ]
        },
        "userId": {
          "_id": "string",
          "fullname": "string",
          "avatar": "string (optional)"
        },
        "rating": 5,
        "comment": "string",
        "createdAt": "date"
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

### Get Reviews for a Product
- **GET** `/reviews/product/:productId`
- **Query Params:** `page`, `limit`, `sort`, `rating`
- **Response:**
```json
{
  "success": true,
  "data": {
    "reviews": [
      {
        "_id": "string",
        "productId": "string",
        "userId": {
          "_id": "string",
          "fullname": "string",
          "avatar": "string (optional)"
        },
        "rating": 5,
        "comment": "string",
        "createdAt": "date"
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

### Get Reviews by User
- **GET** `/reviews/user`
- **Query Params:** `page`, `limit`, `sort`
- **Response:**
```json
{
  "success": true,
  "data": {
    "reviews": [
      {
        "_id": "string",
        "productId": {
          "_id": "string",
          "title": "string",
          "images": [ { "url": "/uploads/filename.jpg", "labels": ["front"] } ],
          "price": 100.0
        },
        "rating": 5,
        "comment": "string",
        "createdAt": "date"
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

### Update Review
- **PATCH** `/reviews/:id`
- **Request Body:**
```json
{
  "rating": 5,
  "comment": "string (optional)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Review updated successfully!",
  "data": {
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
}
```

### Delete Review
- **DELETE** `/reviews/:id`
- **Response:**
```json
{
  "success": true,
  "message": "Review deleted successfully"
}
``` 