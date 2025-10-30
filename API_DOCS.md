# API Documentation

API documentation for the C2S (Commuter to School) Cab Service Management System.

## Table of Contents

1. [Overview](#overview)
2. [Authentication](#authentication)
3. [Base URL](#base-url)
4. [Response Format](#response-format)
5. [Error Handling](#error-handling)
6. [Rate Limiting](#rate-limiting)
7. [API Endpoints](#api-endpoints)
   - [User Services](#user-services)
   - [Cab Services](#cab-services)
   - [D2D Logging](#d2d-logging)
8. [WebSocket API](#websocket-api)
9. [Code Examples](#code-examples)

## Overview

The C2S API is a RESTful API built with Django REST Framework. It provides endpoints for managing users, cabs, routes, batches, and journey tracking.

### API Version

- **Current Version**: 1.0
- **Protocol**: HTTP/HTTPS
- **Format**: JSON
- **Authentication**: Mobile-based authentication

## Authentication

### Authentication Method

The API uses mobile number-based authentication with Django's session authentication.

### Login

**Endpoint**: `POST /user/login/`

**Request**:
```json
{
  "mobileNumber": "9876543210",
  "password": "your_password"
}
```

**Response**:
```json
{
  "status": "success",
  "message": "Login successful",
  "user": {
    "id": 1,
    "mobileNumber": "9876543210",
    "userType": "commuter",
    "username": "John Doe"
  },
  "sessionId": "abc123..."
}
```

### Logout

**Endpoint**: `POST /user/logout/`

**Response**:
```json
{
  "status": "success",
  "message": "Logged out successfully"
}
```

### Authentication Headers

For authenticated requests, include the session cookie or token:

```
Cookie: sessionid=abc123...
```

## Base URL

**Development**: `http://localhost`
**Production**: `https://yourdomain.com`

All endpoints are relative to the base URL.

## Response Format

### Success Response

```json
{
  "status": "success",
  "data": {
    // Response data
  },
  "message": "Operation completed successfully"
}
```

### Error Response

```json
{
  "status": "error",
  "error": {
    "code": "ERROR_CODE",
    "message": "Human-readable error message",
    "details": {
      // Additional error details
    }
  }
}
```

## Error Handling

### HTTP Status Codes

| Code | Description |
|------|-------------|
| 200 | Success |
| 201 | Created |
| 204 | No Content |
| 400 | Bad Request |
| 401 | Unauthorized |
| 403 | Forbidden |
| 404 | Not Found |
| 409 | Conflict |
| 422 | Unprocessable Entity |
| 500 | Internal Server Error |

### Common Error Codes

| Error Code | Description |
|------------|-------------|
| `INVALID_CREDENTIALS` | Invalid login credentials |
| `USER_NOT_FOUND` | User does not exist |
| `VALIDATION_ERROR` | Input validation failed |
| `PERMISSION_DENIED` | Insufficient permissions |
| `RESOURCE_NOT_FOUND` | Requested resource not found |
| `DUPLICATE_ENTRY` | Resource already exists |

## Rate Limiting

- **Anonymous Users**: 100 requests/hour
- **Authenticated Users**: 1000 requests/hour

Rate limit headers:
```
X-RateLimit-Limit: 1000
X-RateLimit-Remaining: 999
X-RateLimit-Reset: 1635724800
```

## API Endpoints

### User Services

Base path: `/user/`

#### Register User

**POST** `/user/register/`

Create a new user account.

**Request Body**:
```json
{
  "mobileNumber": "9876543210",
  "password": "SecurePassword123!",
  "username": "John Doe",
  "userType": "commuter",
  "address": "123 Main St, City"
}
```

**Response** (201 Created):
```json
{
  "status": "success",
  "data": {
    "id": 1,
    "mobileNumber": "9876543210",
    "username": "John Doe",
    "userType": "commuter",
    "address": "123 Main St, City"
  },
  "message": "User registered successfully"
}
```

#### Get User Profile

**GET** `/user/profile/`

Retrieve authenticated user's profile.

**Response** (200 OK):
```json
{
  "status": "success",
  "data": {
    "id": 1,
    "mobileNumber": "9876543210",
    "username": "John Doe",
    "userType": "commuter",
    "address": "123 Main St, City",
    "hasPaid": true,
    "deviceId": "device123"
  }
}
```

#### Update User Profile

**PUT** `/user/profile/`

Update user profile information.

**Request Body**:
```json
{
  "username": "John Updated",
  "address": "456 New St, City"
}
```

**Response** (200 OK):
```json
{
  "status": "success",
  "data": {
    "id": 1,
    "username": "John Updated",
    "address": "456 New St, City"
  },
  "message": "Profile updated successfully"
}
```

#### Change Password

**POST** `/user/change-password/`

Change user password.

**Request Body**:
```json
{
  "oldPassword": "OldPassword123!",
  "newPassword": "NewPassword123!"
}
```

**Response** (200 OK):
```json
{
  "status": "success",
  "message": "Password changed successfully"
}
```

### Cab Services

Base path: `/cab/`

#### List Routes

**GET** `/cab/routes/`

Get all routes.

**Query Parameters**:
- `adminCode` (optional): Filter by admin code

**Response** (200 OK):
```json
{
  "status": "success",
  "data": [
    {
      "id": 1,
      "routeName": "Route A",
      "adminCode": "admin-uuid-123",
      "pickupPoints": [
        {
          "id": 1,
          "pickUpPointName": "Station Road",
          "lat": 28.7041,
          "longitude": 77.1025,
          "inLine": 1
        }
      ]
    }
  ]
}
```

#### Create Route

**POST** `/cab/routes/`

Create a new route.

**Request Body**:
```json
{
  "routeName": "Route B",
  "adminCode": "admin-uuid-123"
}
```

**Response** (201 Created):
```json
{
  "status": "success",
  "data": {
    "id": 2,
    "routeName": "Route B",
    "adminCode": "admin-uuid-123"
  },
  "message": "Route created successfully"
}
```

#### List Pickup Points

**GET** `/cab/pickup-points/`

Get all pickup points.

**Query Parameters**:
- `routeId` (optional): Filter by route
- `adminCode` (optional): Filter by admin

**Response** (200 OK):
```json
{
  "status": "success",
  "data": [
    {
      "id": 1,
      "pickUpPointName": "Station Road",
      "lat": 28.7041,
      "longitude": 77.1025,
      "routeId": 1,
      "adminCode": "admin-uuid-123",
      "inLine": 1
    }
  ]
}
```

#### Create Pickup Point

**POST** `/cab/pickup-points/`

Add a new pickup point.

**Request Body**:
```json
{
  "pickUpPointName": "Market Square",
  "lat": 28.7050,
  "longitude": 77.1030,
  "routeId": 1,
  "adminCode": "admin-uuid-123",
  "inLine": 2
}
```

**Response** (201 Created):
```json
{
  "status": "success",
  "data": {
    "id": 2,
    "pickUpPointName": "Market Square",
    "lat": 28.7050,
    "longitude": 77.1030,
    "routeId": 1,
    "inLine": 2
  },
  "message": "Pickup point created successfully"
}
```

#### List Batches

**GET** `/cab/batches/`

Get all batches.

**Query Parameters**:
- `adminCode` (optional): Filter by admin
- `date` (optional): Filter by date

**Response** (200 OK):
```json
{
  "status": "success",
  "data": [
    {
      "id": 1,
      "batchName": "Morning Batch",
      "batchTime": "08:00:00",
      "end_time": "09:00:00",
      "startDate": "2024-02-01",
      "endDate": "2024-06-30",
      "adminCode": "admin-uuid-123"
    }
  ]
}
```

#### Create Batch

**POST** `/cab/batches/`

Create a new batch.

**Request Body**:
```json
{
  "batchName": "Evening Batch",
  "batchTime": "17:00:00",
  "end_time": "18:00:00",
  "startDate": "2024-02-01",
  "endDate": "2024-06-30",
  "adminCode": "admin-uuid-123"
}
```

**Response** (201 Created):
```json
{
  "status": "success",
  "data": {
    "id": 2,
    "batchName": "Evening Batch",
    "batchTime": "17:00:00",
    "end_time": "18:00:00"
  },
  "message": "Batch created successfully"
}
```

#### List Cabs

**GET** `/cab/cabs/`

Get all registered cabs.

**Query Parameters**:
- `adminCode` (optional): Filter by admin
- `routeId` (optional): Filter by route

**Response** (200 OK):
```json
{
  "status": "success",
  "data": [
    {
      "id": 1,
      "regNumber": "DL01AB1234",
      "capacity": 15,
      "km": 50000,
      "routeId": 1,
      "adminCode": "admin-uuid-123",
      "regDate": "2024-02-01T10:00:00Z"
    }
  ]
}
```

#### Register Cab

**POST** `/cab/cabs/`

Register a new cab.

**Request Body**:
```json
{
  "regNumber": "DL02CD5678",
  "capacity": 20,
  "km": 30000,
  "routeId": 1,
  "adminCode": "admin-uuid-123"
}
```

**Response** (201 Created):
```json
{
  "status": "success",
  "data": {
    "id": 2,
    "regNumber": "DL02CD5678",
    "capacity": 20,
    "km": 30000,
    "routeId": 1
  },
  "message": "Cab registered successfully"
}
```

### D2D Logging

Base path: `/d2d/`

#### List Trip Logs

**GET** `/d2d/logs/`

Get all trip logs.

**Query Parameters**:
- `batchId` (optional): Filter by batch
- `tripDate` (optional): Filter by date (YYYY-MM-DD)
- `isActive` (optional): Filter active trips (true/false)

**Response** (200 OK):
```json
{
  "status": "success",
  "data": [
    {
      "id": 1,
      "batchId": 1,
      "CList": [1, 2, 3, 4, 5],
      "startTime": "2024-02-06T08:00:00Z",
      "endTime": "2024-02-06T09:00:00Z",
      "return_start_time": "17:00:00",
      "return_end_time": "18:00:00",
      "tripDate": "2024-02-06",
      "isActive": false
    }
  ]
}
```

#### Create Trip Log

**POST** `/d2d/logs/`

Create a new trip log.

**Request Body**:
```json
{
  "batchId": 1,
  "CList": [1, 2, 3, 4],
  "tripDate": "2024-02-06",
  "isActive": true
}
```

**Response** (201 Created):
```json
{
  "status": "success",
  "data": {
    "id": 2,
    "batchId": 1,
    "CList": [1, 2, 3, 4],
    "startTime": "2024-02-06T08:00:00Z",
    "isActive": true
  },
  "message": "Trip log created successfully"
}
```

#### Update Trip Status

**PATCH** `/d2d/logs/{id}/`

Update trip log status.

**Request Body**:
```json
{
  "isActive": false,
  "endTime": "2024-02-06T09:00:00Z"
}
```

**Response** (200 OK):
```json
{
  "status": "success",
  "data": {
    "id": 1,
    "isActive": false,
    "endTime": "2024-02-06T09:00:00Z"
  },
  "message": "Trip status updated successfully"
}
```

#### Mark Commuter Attendance

**POST** `/d2d/attendance/`

Mark commuter attendance for a trip.

**Request Body**:
```json
{
  "logId": 1,
  "commuterId": 5,
  "isPresent": true
}
```

**Response** (200 OK):
```json
{
  "status": "success",
  "message": "Attendance marked successfully"
}
```

## WebSocket API

### Connect to WebSocket

**Endpoint**: `ws://localhost/ws/d2d/`

### Subscribe to Trip Updates

**Send**:
```json
{
  "action": "subscribe",
  "tripId": 1
}
```

**Receive**:
```json
{
  "type": "trip_update",
  "data": {
    "tripId": 1,
    "status": "in_progress",
    "currentLocation": {
      "lat": 28.7041,
      "lon": 77.1025
    },
    "timestamp": "2024-02-06T08:30:00Z"
  }
}
```

### Send Location Update (Driver)

**Send**:
```json
{
  "action": "location_update",
  "tripId": 1,
  "location": {
    "lat": 28.7041,
    "lon": 77.1025
  }
}
```

### Unsubscribe from Trip

**Send**:
```json
{
  "action": "unsubscribe",
  "tripId": 1
}
```

## Code Examples

### Python (requests)

```python
import requests

# Base URL
BASE_URL = "http://localhost"

# Login
def login(mobile, password):
    response = requests.post(
        f"{BASE_URL}/user/login/",
        json={
            "mobileNumber": mobile,
            "password": password
        }
    )
    return response.json()

# Get routes
def get_routes(session):
    response = requests.get(
        f"{BASE_URL}/cab/routes/",
        cookies=session.cookies
    )
    return response.json()

# Create batch
def create_batch(session, data):
    response = requests.post(
        f"{BASE_URL}/cab/batches/",
        json=data,
        cookies=session.cookies
    )
    return response.json()

# Example usage
session = requests.Session()
login_response = login("9876543210", "password123")
routes = get_routes(session)
print(routes)
```

### JavaScript (fetch)

```javascript
// Base URL
const BASE_URL = 'http://localhost';

// Login
async function login(mobile, password) {
  const response = await fetch(`${BASE_URL}/user/login/`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      mobileNumber: mobile,
      password: password
    }),
    credentials: 'include' // Include cookies
  });
  return await response.json();
}

// Get batches
async function getBatches() {
  const response = await fetch(`${BASE_URL}/cab/batches/`, {
    credentials: 'include'
  });
  return await response.json();
}

// Create trip log
async function createTripLog(data) {
  const response = await fetch(`${BASE_URL}/d2d/logs/`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(data),
    credentials: 'include'
  });
  return await response.json();
}

// Example usage
(async () => {
  await login('9876543210', 'password123');
  const batches = await getBatches();
  console.log(batches);
})();
```

### WebSocket (JavaScript)

```javascript
// Connect to WebSocket
const ws = new WebSocket('ws://localhost/ws/d2d/');

// Connection opened
ws.onopen = () => {
  console.log('Connected to WebSocket');
  
  // Subscribe to trip updates
  ws.send(JSON.stringify({
    action: 'subscribe',
    tripId: 1
  }));
};

// Receive messages
ws.onmessage = (event) => {
  const data = JSON.parse(event.data);
  console.log('Received:', data);
  
  if (data.type === 'trip_update') {
    updateTripUI(data.data);
  }
};

// Connection closed
ws.onclose = () => {
  console.log('Disconnected from WebSocket');
};

// Error handling
ws.onerror = (error) => {
  console.error('WebSocket error:', error);
};
```

### cURL

```bash
# Login
curl -X POST http://localhost/user/login/ \
  -H "Content-Type: application/json" \
  -d '{"mobileNumber":"9876543210","password":"password123"}' \
  -c cookies.txt

# Get routes (using saved cookies)
curl -X GET http://localhost/cab/routes/ \
  -b cookies.txt

# Create batch
curl -X POST http://localhost/cab/batches/ \
  -H "Content-Type: application/json" \
  -d '{"batchName":"Morning","batchTime":"08:00:00","adminCode":"admin-123"}' \
  -b cookies.txt
```

## API Versioning

Currently, the API is at version 1.0. Future versions will be accessible via:

```
/api/v2/user/
/api/v2/cab/
/api/v2/d2d/
```

## Support

For API support:
- GitHub Issues: https://github.com/WYV-2022/C2S_docker/issues
- Email: api-support@c2s-project.com

---

**Last Updated**: February 2024
**API Version**: 1.0
