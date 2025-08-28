# Category Controller API

## Endpoints

### Create Category
- **POST** `/categories`
- **Request Body:**
```json
{
  "name": "string (required)",
  "description": "string (optional)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Category created successfully!",
  "data": {
    "_id": "string",
    "name": "string",
    "slug": "string",
    "description": "string",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Get All Categories
- **GET** `/categories`
- **Query Params:** `page`, `limit`, `sort`, `search`
- **Response:**
```json
{
  "success": true,
  "data": {
    "categories": [
      {
        "_id": "string",
        "name": "string",
        "slug": "string",
        "description": "string",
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

### Get Category by Slug
- **GET** `/categories/:slug`
- **Response:**
```json
{
  "success": true,
  "data": {
    "_id": "string",
    "name": "string",
    "slug": "string",
    "description": "string",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Update Category
- **PUT** `/categories/:slug`
- **Request Body:**
```json
{
  "name": "string (optional)",
  "description": "string (optional)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Category updated successfully!",
  "data": {
    "_id": "string",
    "name": "string",
    "slug": "string",
    "description": "string",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Delete Category
- **DELETE** `/categories/:slug`
- **Response:**
```json
{
  "success": true,
  "message": "Category deleted successfully!",
  "data": {
    "_id": "string",
    "name": "string",
    "slug": "string",
    "description": "string",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
``` 