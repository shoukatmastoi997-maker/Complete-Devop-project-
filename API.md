# Employee Management Portal - API Documentation

## Base URL
```
Development:  http://localhost:3000
Production:   https://employee-portal.example.com
```

## Authentication
All protected endpoints require JWT token in Authorization header:
```
Authorization: Bearer <token>
```

---

## 🔐 Authentication Endpoints

### Login / Register
- **Method:** POST
- **Endpoint:** `/api/login`
- **Description:** Login user or create account on first login
- **Request Body:**
  ```json
  {
    "email": "user@example.com",
    "password": "password123"
  }
  ```
- **Response Success (201):**
  ```json
  {
    "message": "Login successful",
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "id": "507f1f77bcf86cd799439011",
      "email": "user@example.com"
    }
  }
  ```
- **Response Error (401):**
  ```json
  {
    "message": "Invalid credentials"
  }
  ```
- **CURL Example:**
  ```bash
  curl -X POST http://localhost:3000/api/login \
    -H "Content-Type: application/json" \
    -d '{"email":"user@example.com","password":"pass"}'
  ```

---

## 👥 Employee Endpoints

### Get All Employees
- **Method:** GET
- **Endpoint:** `/api/employees`
- **Auth:** Required ✅
- **Description:** Retrieve all employees
- **Query Parameters:** None
- **Response Success (200):**
  ```json
  [
    {
      "_id": "507f1f77bcf86cd799439011",
      "name": "Ali Khan",
      "email": "ali@gmail.com",
      "department": "IT",
      "designation": "DevOps Engineer",
      "active": true,
      "createdAt": "2024-01-15T10:30:00Z",
      "updatedAt": "2024-01-15T10:30:00Z"
    }
  ]
  ```
- **CURL Example:**
  ```bash
  curl -X GET http://localhost:3000/api/employees \
    -H "Authorization: Bearer <token>"
  ```

---

### Get Single Employee
- **Method:** GET
- **Endpoint:** `/api/employees/:id`
- **Auth:** Required ✅
- **Description:** Retrieve a specific employee by ID
- **URL Parameters:**
  - `id` (string, required): Employee MongoDB ID
- **Response Success (200):**
  ```json
  {
    "_id": "507f1f77bcf86cd799439011",
    "name": "Ali Khan",
    "email": "ali@gmail.com",
    "department": "IT",
    "designation": "DevOps Engineer",
    "active": true,
    "createdAt": "2024-01-15T10:30:00Z",
    "updatedAt": "2024-01-15T10:30:00Z"
  }
  ```
- **Response Error (404):**
  ```json
  {
    "message": "Employee not found"
  }
  ```
- **CURL Example:**
  ```bash
  curl -X GET http://localhost:3000/api/employees/507f1f77bcf86cd799439011 \
    -H "Authorization: Bearer <token>"
  ```

---

### Create Employee
- **Method:** POST
- **Endpoint:** `/api/employees`
- **Auth:** Required ✅
- **Description:** Create a new employee
- **Request Body:**
  ```json
  {
    "name": "Ali Khan",
    "email": "ali@gmail.com",
    "department": "IT",
    "designation": "DevOps Engineer"
  }
  ```
- **Response Success (201):**
  ```json
  {
    "message": "Employee created",
    "employee": {
      "_id": "507f1f77bcf86cd799439012",
      "name": "Ali Khan",
      "email": "ali@gmail.com",
      "department": "IT",
      "designation": "DevOps Engineer",
      "active": true,
      "createdAt": "2024-01-15T11:00:00Z",
      "updatedAt": "2024-01-15T11:00:00Z"
    }
  }
  ```
- **Response Error (400):**
  ```json
  {
    "message": "All fields required"
  }
  ```
- **Validation Rules:**
  - `name`: Required, string
  - `email`: Required, unique, valid email
  - `department`: Required, string
  - `designation`: Required, string
- **CURL Example:**
  ```bash
  curl -X POST http://localhost:3000/api/employees \
    -H "Authorization: Bearer <token>" \
    -H "Content-Type: application/json" \
    -d '{
      "name": "Ali Khan",
      "email": "ali@gmail.com",
      "department": "IT",
      "designation": "DevOps Engineer"
    }'
  ```

---

### Update Employee
- **Method:** PUT
- **Endpoint:** `/api/employees/:id`
- **Auth:** Required ✅
- **Description:** Update employee details
- **URL Parameters:**
  - `id` (string, required): Employee MongoDB ID
- **Request Body:**
  ```json
  {
    "name": "Ali Khan Updated",
    "email": "ali.updated@gmail.com",
    "department": "IT",
    "designation": "Senior DevOps Engineer",
    "active": true
  }
  ```
- **Response Success (200):**
  ```json
  {
    "message": "Employee updated",
    "employee": {
      "_id": "507f1f77bcf86cd799439011",
      "name": "Ali Khan Updated",
      "email": "ali.updated@gmail.com",
      "department": "IT",
      "designation": "Senior DevOps Engineer",
      "active": true,
      "createdAt": "2024-01-15T10:30:00Z",
      "updatedAt": "2024-01-15T11:30:00Z"
    }
  }
  ```
- **Response Error (404):**
  ```json
  {
    "message": "Employee not found"
  }
  ```
- **CURL Example:**
  ```bash
  curl -X PUT http://localhost:3000/api/employees/507f1f77bcf86cd799439011 \
    -H "Authorization: Bearer <token>" \
    -H "Content-Type: application/json" \
    -d '{
      "name": "Ali Khan",
      "email": "ali@gmail.com",
      "department": "IT",
      "designation": "Senior DevOps Engineer",
      "active": true
    }'
  ```

---

### Delete Employee
- **Method:** DELETE
- **Endpoint:** `/api/employees/:id`
- **Auth:** Required ✅
- **Description:** Delete an employee
- **URL Parameters:**
  - `id` (string, required): Employee MongoDB ID
- **Response Success (200):**
  ```json
  {
    "message": "Employee deleted"
  }
  ```
- **Response Error (404):**
  ```json
  {
    "message": "Employee not found"
  }
  ```
- **CURL Example:**
  ```bash
  curl -X DELETE http://localhost:3000/api/employees/507f1f77bcf86cd799439011 \
    -H "Authorization: Bearer <token>"
  ```

---

## 📊 Dashboard Endpoints

### Get Dashboard Statistics
- **Method:** GET
- **Endpoint:** `/api/dashboard`
- **Auth:** Required ✅
- **Description:** Get dashboard statistics
- **Response Success (200):**
  ```json
  {
    "totalEmployees": 25,
    "activeEmployees": 22,
    "departmentCount": 5,
    "departments": ["IT", "HR", "Finance", "Operations", "Sales"]
  }
  ```
- **CURL Example:**
  ```bash
  curl -X GET http://localhost:3000/api/dashboard \
    -H "Authorization: Bearer <token>"
  ```

---

## 🏥 Health & Status

### Health Check
- **Method:** GET
- **Endpoint:** `/health`
- **Auth:** Not required ❌
- **Description:** Check service health
- **Response Success (200):**
  ```json
  {
    "status": "OK"
  }
  ```
- **CURL Example:**
  ```bash
  curl -X GET http://localhost:3000/health
  ```

---

## 🔄 Response Codes

| Code | Meaning | Scenario |
|------|---------|----------|
| 200  | OK | Successful GET, PUT request |
| 201  | Created | Successful POST request |
| 400  | Bad Request | Validation error, missing fields |
| 401  | Unauthorized | Invalid/missing token |
| 404  | Not Found | Resource not found |
| 500  | Server Error | Internal server error |

---

## 📌 Common Error Messages

| Message | Cause | Solution |
|---------|-------|----------|
| No token provided | Missing Authorization header | Add `Authorization: Bearer <token>` header |
| Invalid token | Token expired or malformed | Perform login again to get new token |
| Employee not found | ID doesn't exist | Verify the employee ID |
| All fields required | Missing required fields | Check request body has all required fields |
| Invalid credentials | Wrong password | Verify email and password |

---

## 🔐 Token Management

### Token Format
JWT tokens follow this format:
```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VySWQiOiI1MDdmMWY3N2JjZjg2Y2Q3OTk0MzkwMTEiLCJlbWFpbCI6InVzZXJAZXhhbXBsZS5jb20iLCJpYXQiOjE3MDUzMTIyMDAsImV4cCI6MTcwNTM5ODYwMH0.xyz...
```

### Token Expiration
- Tokens expire after 24 hours
- Expired tokens return 401 Unauthorized
- Re-login to get a new token

### Token Storage (Frontend)
```javascript
// Store token in localStorage
localStorage.setItem('token', token);

// Retrieve token
const token = localStorage.getItem('token');

// Send in header
headers: { Authorization: `Bearer ${token}` }
```

---

## 📱 Frontend Integration Example

```javascript
// Login
const response = await axios.post('/api/login', {
  email: 'user@example.com',
  password: 'password'
});
const token = response.data.token;
localStorage.setItem('token', token);

// Get all employees
const employees = await axios.get('/api/employees', {
  headers: { Authorization: `Bearer ${token}` }
});

// Create employee
const newEmployee = await axios.post('/api/employees', {
  name: 'John Doe',
  email: 'john@example.com',
  department: 'IT',
  designation: 'Developer'
}, {
  headers: { Authorization: `Bearer ${token}` }
});

// Update employee
const updated = await axios.put(`/api/employees/${id}`, {
  name: 'Jane Doe',
  active: true
}, {
  headers: { Authorization: `Bearer ${token}` }
});

// Delete employee
await axios.delete(`/api/employees/${id}`, {
  headers: { Authorization: `Bearer ${token}` }
});
```

---

## 🧪 Postman Collection

Import this into Postman for easy testing:

```json
{
  "info": {
    "name": "Employee Portal API",
    "version": "1.0"
  },
  "item": [
    {
      "name": "Login",
      "request": {
        "method": "POST",
        "header": [
          {
            "key": "Content-Type",
            "value": "application/json"
          }
        ],
        "url": {
          "raw": "{{base_url}}/api/login",
          "host": ["{{base_url}}"],
          "path": ["api", "login"]
        },
        "body": {
          "mode": "raw",
          "raw": "{\"email\":\"user@example.com\",\"password\":\"password\"}"
        }
      }
    }
  ]
}
```

---

## 📞 Support

For API issues or questions:
1. Check error message and response code
2. Verify required fields in request body
3. Ensure token is valid and not expired
4. Check server logs: `docker-compose logs backend`
5. Verify MongoDB connection: `docker-compose logs mongodb`
