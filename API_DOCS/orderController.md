# Order Controller API

## Endpoints

### Create Order
- **POST** `/orders`
- **Request Body:**
```json
{
  "userId": "string (User ObjectId, required)",
  "shippingAddress": "string (Address ObjectId, required)",
  "products": [
    { "productId": "string (Product ObjectId, required)", "quantity": 1 }
  ],
  "paymentMethod": "CASH or EVCPLUS (required)",
  "phone": "string (required for EVCPLUS)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Order created",
  "data": {
    "_id": "string",
    "userId": "string",
    "shippingAddress": "string",
    "products": [
      { "productId": "string", "quantity": 1, "price": 100.0 }
    ],
    "totalPrice": 100.0,
    "paymentId": "string",
    "paymentStatus": "pending",
    "paymentMethod": "CASH",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Get All Orders
- **GET** `/orders`
- **Query Params:** `page`, `limit`, `sort`, `userId`, `status`, `startDate`, `endDate`
- **Response:**
```json
{
  "success": true,
  "data": [
    {
      "_id": "string",
      "userId": "string",
      "shippingAddress": "string",
      "products": [
        { "productId": "string", "quantity": 1, "price": 100.0 }
      ],
      "totalPrice": 100.0,
      "paymentId": "string",
      "paymentStatus": "pending",
      "paymentMethod": "CASH",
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
```

### Get Order by ID
- **GET** `/orders/:id`
- **Response:**
```json
{
  "success": true,
  "data": {
    "_id": "string",
    "userId": "string",
    "shippingAddress": "string",
    "products": [
      { "productId": "string", "quantity": 1, "price": 100.0 }
    ],
    "totalPrice": 100.0,
    "paymentId": "string",
    "paymentStatus": "pending",
    "paymentMethod": "CASH",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Update Order
- **PATCH** `/orders/:id`
- **Request Body:**
```json
{
  "products": [
    { "productId": "string", "quantity": 1 }
  ],
  "shippingAddress": "string (Address ObjectId)",
  "paymentMethod": "CASH or EVCPLUS (optional)"
}
```
- **Response:**
```json
{
  "success": true,
  "message": "Order updated successfully!",
  "data": {
    "_id": "string",
    "userId": "string",
    "shippingAddress": "string",
    "products": [
      { "productId": "string", "quantity": 1, "price": 100.0 }
    ],
    "totalPrice": 100.0,
    "paymentId": "string",
    "paymentStatus": "pending",
    "paymentMethod": "CASH",
    "createdAt": "date",
    "updatedAt": "date"
  }
}
```

### Delete Order
- **DELETE** `/orders/:id`
- **Response:**
```json
{
  "success": true,
  "message": "Order deleted successfully"
}
``` 