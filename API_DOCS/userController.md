# User Controller API

## Endpoints

### Create User
- **POST** `/users`
- **Request Body:**
```json
{
  "fullname": "string (required)",
  "email": "string (required)",
  "password": "string (required)",
  "phone": "string (required)",
  "role": "customer or admin (optional)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "User created successfully!",
  "data": {
    "id": "string",
    "fullname": "string",
    "email": "string",
    "role": "customer",
    "phone": "string"
  }
}
```

### Get All Users
- **GET** `/users`
- **Query Params:** `page`, `limit`, `search`, `searchFields`, `sort`
- **Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "string",
      "fullname": "string",
      "email": "string",
      "role": "customer",
      "phone": "string",
      "createdAt": "date",
      "updatedAt": "date"
    }
  ],
  "total": 100,
  "pages": 10
}
```

### Get User by ID
- **GET** `/users/:id`
- **Response:**
```json
{
  "success": true,
  "data": {
    "_id": "string",
    "fullname": "string",
    "email": "string",
    "role": "customer",
    "phone": "string",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Update User
- **PATCH** `/users/:id`
- **Request Body:**
```json
{
  "fullname": "string (optional)",
  "email": "string (optional)",
  "password": "string (optional)",
  "role": "customer or admin (optional)",
  "phone": "string (optional)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "User updated successfully!",
  "data": {
    "id": "string",
    "fullname": "string",
    "email": "string",
    "role": "customer",
    "phone": "string"
  }
}
```

### Delete User
- **DELETE** `/users/:id`
- **Response:**
```json
{
  "success": true,
  "message": "User deleted successfully"
}
``` 