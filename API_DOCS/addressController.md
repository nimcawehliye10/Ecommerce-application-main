# Address Controller API

## Endpoints

### Create Address
- **POST** `/addresses`
- **Request Body:**
```json
{
  "userId": "string (User ObjectId, required)",
  "street": "string (required)",
  "zipCode": "string (required)",
  "city": "string (optional, default: Mogadishu)",
  "state": "string (optional, default: Banaadir)",
  "country": "string (optional, default: Somalia)",
  "isDefault": true
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Address created successfully",
  "data": {
    "_id": "string",
    "userId": "string",
    "street": "string",
    "zipCode": "string",
    "city": "string",
    "state": "string",
    "country": "string",
    "isDefault": true,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Get All Addresses for User
- **GET** `/addresses/user/:userId`
- **Query Params:** `page`, `limit`
- **Response:**
```json
{
  "success": true,
  "data": {
    "addresses": [
      {
        "_id": "string",
        "userId": "string",
        "street": "string",
        "zipCode": "string",
        "city": "string",
        "state": "string",
        "country": "string",
        "isDefault": true,
        "createdAt": "date",
        "updatedAt": "date"
      }
    ],
    "pagination": {
      "total": 2,
      "page": 1,
      "pages": 1
    }
  }
}
```

### Get Address by ID
- **GET** `/addresses/:id`
- **Response:**
```json
{
  "success": true,
  "data": {
    "_id": "string",
    "userId": "string",
    "street": "string",
    "zipCode": "string",
    "city": "string",
    "state": "string",
    "country": "string",
    "isDefault": true,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Update Address
- **PATCH** `/addresses/:id`
- **Request Body:**
```json
{
  "street": "string (optional)",
  "zipCode": "string (optional)",
  "city": "string (optional)",
  "state": "string (optional)",
  "country": "string (optional)",
  "isDefault": true
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Address updated successfully",
  "data": {
    "_id": "string",
    "userId": "string",
    "street": "string",
    "zipCode": "string",
    "city": "string",
    "state": "string",
    "country": "string",
    "isDefault": true,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Delete Address
- **DELETE** `/addresses/:id`
- **Response:**
```json
{
  "success": true,
  "message": "Address deleted successfully"
}
```

### Set Default Address
- **PATCH** `/addresses/:id/set-default`
- **Response:**
```json
{
  "success": true,
  "message": "Default address updated successfully",
  "data": {
    "_id": "string",
    "userId": "string",
    "street": "string",
    "zipCode": "string",
    "city": "string",
    "state": "string",
    "country": "string",
    "isDefault": true,
    "createdAt": "date",
    "updatedAt": "date"
  }
}
``` 