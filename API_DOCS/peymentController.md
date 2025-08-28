# Payment Controller API

## Endpoints

### Create Payment
- **POST** `/create-payments`
- **Request Body:**
```json
{
  "orderId": "string (Order ObjectId, required)",
  "amount": 100.0,
  "paymentDate": "date (optional)",
  "paymentMethod": "CASH or EVCPLUS (required)",
  "isPaid": true
}
```
- **Response:**
```json
{
  "_id": "string",
  "orderId": "string",
  "amount": 100.0,
  "paymentDate": "date",
  "paymentMethod": "CASH",
  "transaction": "txn_ABC123",
  "isPaid": true,
  "createdAt": "date",
  "updatedAt": "date"
}
```

### Get All Payments
- **GET** `/get-all-payments`
- **Query Params:** `page`, `limit`, `sort`, `search`
- **Response:**
```json
{
  "success": true,
  "data": {
    "payments": [
      {
        "_id": "string",
        "orderId": {
          "_id": "string",
          "userId": "string",
          "products": [
            { "productId": "string", "quantity": 1, "price": 100.0 }
          ],
          "shippingAddress": "string",
          "totalPrice": 100.0,
          "paymentId": "string",
          "paymentStatus": "pending",
          "paymentMethod": "CASH",
          "createdAt": "date",
          "updatedAt": "date"
        },
        "amount": 100.0,
        "paymentDate": "date",
        "paymentMethod": "CASH",
        "transaction": "txn_ABC123",
        "isPaid": true,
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

### Get Payment by ID
- **GET** `/get-payment/:id`
- **Response:**
```json
{
  "_id": "string",
  "orderId": "string",
  "amount": 100.0,
  "paymentDate": "date",
  "paymentMethod": "CASH",
  "transaction": "txn_ABC123",
  "isPaid": true,
  "createdAt": "date",
  "updatedAt": "date"
}
```

### Update Payment
- **PUT** `/update-payment/:id`
- **Request Body:**
```json
{
  "amount": 100.0,
  "paymentDate": "date (optional)",
  "paymentMethod": "CASH or EVCPLUS (optional)",
  "isPaid": true
}
```
- **Response:**
```json
{
  "_id": "string",
  "orderId": "string",
  "amount": 100.0,
  "paymentDate": "date",
  "paymentMethod": "CASH",
  "transaction": "txn_ABC123",
  "isPaid": true,
  "createdAt": "date",
  "updatedAt": "date"
}
```

### Delete Payment
- **PUT** `/delete-payment/:id`
- **Response:**
```json
{
  "message": "Payment deleted successfully"
}
``` 