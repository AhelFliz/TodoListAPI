# 📝 Todo List API

A RESTful API built with Ruby on Rails for managing personal to-do lists with user authentication.

## 🎯 Project Goals

This project demonstrates the following skills:
- **User Authentication** - Secure registration and login system
- **Database Design** - Well-structured schema for users and todos
- **RESTful API Design** - Clean and intuitive endpoints
- **CRUD Operations** - Complete Create, Read, Update, Delete functionality
- **Error Handling** - Proper HTTP status codes and error messages
- **Security** - Password hashing and token-based authentication

## 🚀 Features

- ✅ User registration and authentication
- ✅ Token-based authorization
- ✅ Personal todo management (CRUD operations)
- ✅ Pagination support
- ✅ Input validation and error handling
- ✅ User-specific todo access control

## 📋 Requirements

- Ruby 3.3+
- Rails 8.0+
- Database (SQLite for development)

## 🛠️ API Endpoints

### Authentication

#### User Registration

**Endpoint:** `POST /users`

Register a new user with the following request:

```json
{
  "user": {
    "username": "johndoe",
    "email": "john@doe.com",
    "password": "password"
  }
}
```

**Success Response (201):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9",
  "user": {
    "id": 1,
    "username": "johndoe",
    "email": "john@doe.com"
  }
}
```

**Error Response (422):**
```json
{
  "error": ["Email has already been taken"]
}
```

#### User Login

**Endpoint:** `POST /sessions`

Authenticate a user with the following request:

```json
{
  "email": "john@doe.com",
  "password": "password"
}
```

**Success Response (200):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9",
  "user": {
    "id": 1,
    "username": "johndoe",
    "email": "john@doe.com"
  }
}
```

**Error Response (401):**
```json
{
  "error": "Invalid credentials"
}
```

### Todo Management

> **Note:** All todo endpoints require authentication. Include the token in the `Authorization` header: `Bearer <token>`
#### Create a Todo

**Endpoint:** `POST /todos`

Create a new todo item:

```json
{
  "todo": {
    "title": "Buy groceries",
    "description": "Buy milk, eggs, and bread"
  }
}
```

**Success Response (201):**
```json
{
  "id": 1,
  "title": "Buy groceries",
  "description": "Buy milk, eggs, and bread",
  "completed": false,
  "user_id": 1,
  "created_at": "2025-01-19T10:00:00Z",
  "updated_at": "2025-01-19T10:00:00Z"
}
```

#### Get All Todos

**Endpoint:** `GET /todos?page=1&limit=10`

Retrieve paginated list of user's todos:

**Success Response (200):**
```json
{
  "data": [
    {
      "id": 1,
      "title": "Buy groceries",
      "description": "Buy milk, eggs, bread",
      "completed": false,
      "user_id": 1,
      "created_at": "2025-01-19T10:00:00Z",
      "updated_at": "2025-01-19T10:00:00Z"
    },
    {
      "id": 2,
      "title": "Pay bills",
      "description": "Pay electricity and water bills",
      "completed": true,
      "user_id": 1,
      "created_at": "2025-01-19T09:00:00Z",
      "updated_at": "2025-01-19T11:00:00Z"
    }
  ],
  "page": 1,
  "limit": 10,
  "total": 2
}
```

#### Update a Todo

**Endpoint:** `PUT /todos/:id`

Update an existing todo item:

```json
{
  "todo": {
    "title": "Buy groceries",
    "description": "Buy milk, eggs, bread, and cheese",
    "completed": true
  }
}
```

**Success Response (200):**
```json
{
  "id": 1,
  "title": "Buy groceries",
  "description": "Buy milk, eggs, bread, and cheese",
  "completed": true,
  "user_id": 1,
  "created_at": "2025-01-19T10:00:00Z",
  "updated_at": "2025-01-19T12:00:00Z"
}
```

#### Delete a Todo

**Endpoint:** `DELETE /todos/:id`

Delete a todo item.

**Success Response (200):**
```json
{
  "message": "Todo deleted successfully"
}
```

#### Get Single Todo

**Endpoint:** `GET /todos/:id`

Retrieve a specific todo item.

**Success Response (200):**
```json
{
  "id": 1,
  "title": "Buy groceries",
  "description": "Buy milk, eggs, and bread",
  "completed": false,
  "user_id": 1,
  "created_at": "2025-01-19T10:00:00Z",
  "updated_at": "2025-01-19T10:00:00Z"
}
```

## 🔒 Error Responses

**Unauthorized (401):**
```json
{
  "error": "Unauthorized"
}
```

**Not Found (404):**
```json
{
  "error": "Todo not found"
}
```

**Validation Error (422):**
```json
{
  "errors": ["Title can't be blank"]
}
```

## 🚦 Getting Started

1. Clone the repository
2. Install dependencies: `bundle install`
3. Setup database: `rails db:create db:migrate`
4. Seed database (optional): `rails db:seed`
5. Start server: `rails server`

The API will be available at `http://localhost:3000`

## 🧪 Testing

Run the test suite:
```bash
rails test
```

## 📚 Tech Stack

- **Ruby on Rails** - Web framework
- **SQLite** - Database (development)
- **BCrypt** - Password hashing
- **Token-based authentication** - Custom implementation

https://roadmap.sh/projects/todo-list-api