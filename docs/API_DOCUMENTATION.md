# API Documentation

This document provides detailed information about the RESTful APIs used in the SMO (Sewing Machine Operations) System.

## Base URL
```
http://localhost:8080
```

## Authentication

### Login
```
POST /api/auth/login
```

**Request Body:**
```json
{
  "loginid": "string",
  "password": "string"
}
```

**Response:**
```json
{
  "role": "string",
  "employeeName": "string"
}
```

**Response Codes:**
- `200 OK` - Successful authentication
- `401 Unauthorized` - Invalid credentials
- `500 Internal Server Error` - Server error

### Logout
```
POST /api/auth/logout
```

**Response Codes:**
- `200 OK` - Successful logout
- `500 Internal Server Error` - Server error

## Order Management

### Get All Orders
```
GET /getorders
```

**Response:**
```json
[
  {
    "orderid": 0,
    "customername": "string",
    "quantity": 0,
    "style": "string",
    "progress": 0,
    "deadline": "string",
    "status": "string"
  }
]
```

**Response Codes:**
- `200 OK` - Successfully retrieved orders
- `500 Internal Server Error` - Server error

### Create New Order
```
POST /setorders
```

**Request Body:**
```json
{
  "style": "string",
  "quantity": 0,
  "customername": "string"
}
```

**Response Codes:**
- `200 OK` - Order created successfully
- `400 Bad Request` - Invalid request data
- `500 Internal Server Error` - Server error

### Get Order by ID
```
GET /getorder/{id}
```

**Response:**
```json
{
  "orderid": 0,
  "customername": "string",
  "quantity": 0,
  "style": "string",
  "progress": 0,
  "deadline": "string",
  "status": "string"
}
```

**Response Codes:**
- `200 OK` - Successfully retrieved order
- `404 Not Found` - Order not found
- `500 Internal Server Error` - Server error

### Update Order Status
```
PUT /updateorder/{id}
```

**Request Body:**
```json
{
  "status": "string"
}
```

**Response Codes:**
- `200 OK` - Order updated successfully
- `400 Bad Request` - Invalid request data
- `404 Not Found` - Order not found
- `500 Internal Server Error` - Server error

## Worker Operations

### Perform Bundle Processing
```
POST /performbundle
```

**Request Body:**
```json
{
  "employeename": "string",
  "machineqr": "string",
  "jobqr": "string"
}
```

**Response Codes:**
- `200 OK` - Bundle processed successfully
- `400 Bad Request` - Invalid request data
- `500 Internal Server Error` - Server error

### Get Worker Performance
```
GET /getworkerperformance
```

**Response:**
```json
{
  "totalTasks": 0,
  "completedTasks": 0,
  "productivityRate": 0.0
}
```

**Response Codes:**
- `200 OK` - Successfully retrieved performance data
- `500 Internal Server Error` - Server error

## Cutting Operations

### Set Bundle Details
```
POST /setbundle
```

**Request Body:**
```json
{
  "qrid": "string",
  "type": "string",
  "size": "string",
  "quantity": 0
}
```

**Response Codes:**
- `200 OK` - Bundle details set successfully
- `400 Bad Request` - Invalid request data
- `500 Internal Server Error` - Server error

### Get Cutting Performance
```
GET /getcuttingperformance
```

**Response:**
```json
{
  "totalCuttings": 0,
  "completedCuttings": 0,
  "efficiencyRate": 0.0
}
```

**Response Codes:**
- `200 OK` - Successfully retrieved performance data
- `500 Internal Server Error` - Server error

## Error Responses

All error responses follow this format:
```json
{
  "timestamp": "string",
  "status": 0,
  "error": "string",
  "message": "string",
  "path": "string"
}
```

## Rate Limiting

The API implements rate limiting to prevent abuse:
- 100 requests per minute per IP address
- Exceeding the limit returns `429 Too Many Requests`

## CORS Policy

The API allows requests from all origins:
```
Access-Control-Allow-Origin: *
Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS
Access-Control-Allow-Headers: Content-Type, Authorization
```

## Authentication Headers

Some endpoints may require authentication headers:
```
Authorization: Bearer <token>
Content-Type: application/json
```

## Example Usage

### cURL Examples

**Login:**
```bash
curl -X POST "http://localhost:8080/api/auth/login" \
  -H "Content-Type: application/json" \
  -d '{"loginid":"floormanager","password":"password"}'
```

**Get Orders:**
```bash
curl -X GET "http://localhost:8080/getorders" \
  -H "Content-Type: application/json"
```

**Create Order:**
```bash
curl -X POST "http://localhost:8080/setorders" \
  -H "Content-Type: application/json" \
  -d '{"style":"ST-001","quantity":100,"customername":"ABC Corp"}'
```

### JavaScript/Fetch Examples

**Login:**
```javascript
fetch('http://localhost:8080/api/auth/login', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify({
    loginid: 'floormanager',
    password: 'password'
  })
})
.then(response => response.json())
.then(data => console.log(data));
```

**Get Orders:**
```javascript
fetch('http://localhost:8080/getorders', {
  method: 'GET',
  headers: {
    'Content-Type': 'application/json',
  }
})
.then(response => response.json())
.then(data => console.log(data));
```