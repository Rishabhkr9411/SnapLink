# SnapLink API Design

## Overview

This document defines the REST APIs exposed by SnapLink.

The APIs are designed following RESTful principles and are versioned under `/api/v1`.

The APIs are categorized into:

- Public APIs
- Authentication APIs
- Protected APIs
- Admin APIs (Future)

---

# API Design Principles

- RESTful API Design
- Stateless Communication
- JSON Request & Response
- Proper HTTP Status Codes
- Versioned APIs (`/api/v1`)
- JWT Authentication for Protected APIs
- Standard Error Responses

---

# Base URL

```
http://localhost:8080/api/v1
```

---

# Public APIs

These APIs are accessible without authentication.

---

## 1. Create Short URL

### Endpoint

```
POST /api/v1/urls
```

### Description

Creates a shortened URL from a valid long URL.

### Authentication

No

### Request Body

```json
{
    "originalUrl": "https://www.google.com",
    "customAlias": "google",
    "expiresAt": "2026-12-31T23:59:59Z"
}
```

### Success Response

**201 Created**

```json
{
    "id": "uuid",
    "shortCode": "AbC123",
    "shortUrl": "http://localhost:8080/AbC123",
    "originalUrl": "https://www.google.com",
    "expiresAt": "2026-12-31T23:59:59Z"
}
```

### Possible Status Codes

| Code | Meaning |
|------|---------|
|201|Created|
|400|Invalid URL|
|409|Custom alias already exists|
|500|Internal Server Error|

---

## 2. Redirect URL

### Endpoint

```
GET /{shortCode}
```

### Description

Redirects the client to the original URL.

### Authentication

No

### Path Variable

```
shortCode
```

Example

```
GET /AbC123
```

### Success Response

```
HTTP 302 Redirect
```

Redirects browser to

```
https://www.google.com
```

### Possible Status Codes

| Code | Meaning |
|------|---------|
|302|Redirect|
|404|Short URL Not Found|
|410|Link Expired|

---

# Authentication APIs

---

## 3. Register User

### Endpoint

```
POST /api/v1/auth/register
```

### Description

Registers a new user account.

### Authentication

No

### Request

```json
{
    "name":"Rishabh Kumar",
    "email":"rishabh@gmail.com",
    "password":"password123"
}
```

### Success Response

```json
{
    "id":"uuid",
    "name":"Rishabh Kumar",
    "email":"rishabh@gmail.com"
}
```

### Status Codes

|Code|Meaning|
|----|-------|
|201|User Created|
|400|Validation Failed|
|409|Email Already Exists|

---

## 4. Login

### Endpoint

```
POST /api/v1/auth/login
```

### Description

Authenticates the user and returns a JWT access token.

### Authentication

No

### Request

```json
{
    "email":"rishabh@gmail.com",
    "password":"password123"
}
```

### Success Response

```json
{
    "accessToken":"jwt-token",
    "expiresIn":3600
}
```

### Status Codes

|Code|Meaning|
|----|-------|
|200|Success|
|401|Invalid Credentials|

---

## 5. Refresh Token

```
POST /api/v1/auth/refresh
```

---

## 6. Logout

```
POST /api/v1/auth/logout
```

---

# Protected APIs

These APIs require a valid JWT Access Token.

---

## 7. Get My URLs

### Endpoint

```
GET /api/v1/urls
```

Returns all URLs owned by the authenticated user.

---

## 8. Get URL Details

### Endpoint

```
GET /api/v1/urls/{id}
```

Returns details of a specific URL.

---

## 9. Update URL

### Endpoint

```
PUT /api/v1/urls/{id}
```

Updates URL metadata.

Supported updates

- Custom Alias
- Expiration Time

---

## 10. Delete URL

### Endpoint

```
DELETE /api/v1/urls/{id}
```

Deletes a shortened URL.

---

## 11. Get Analytics

### Endpoint

```
GET /api/v1/urls/{id}/analytics
```

Returns analytics information.

Example Response

```json
{
    "totalClicks":120,
    "topCountries":[
        "India",
        "USA"
    ],
    "topBrowsers":[
        "Chrome",
        "Safari"
    ]
}
```

---

## 12. Generate QR Code

### Endpoint

```
GET /api/v1/urls/{id}/qrcode
```

Returns a QR Code for the shortened URL.

---

# Future APIs

These APIs are planned for future releases.

## Team Workspaces

```
POST /api/v1/workspaces
```

```
GET /api/v1/workspaces
```

---

## Role Based Access Control

```
POST /api/v1/roles
```

```
PUT /api/v1/users/{id}/roles
```

---

## Custom Domains

```
POST /api/v1/domains
```

---

# Standard HTTP Status Codes

| Code | Meaning |
|------|---------|
|200|Success|
|201|Created|
|204|No Content|
|302|Redirect|
|400|Bad Request|
|401|Unauthorized|
|403|Forbidden|
|404|Not Found|
|409|Conflict|
|410|Gone|
|429|Too Many Requests|
|500|Internal Server Error|

---

# API Versioning

Current Version

```
/api/v1
```

Future versions

```
/api/v2
```

---

# Future Improvements

- Rate Limiting
- API Key Support
- Bulk URL Shortening
- Webhooks
- GraphQL API
- OpenAPI / Swagger Documentation
- API Monitoring
- Request Logging
- Distributed Rate Limiting