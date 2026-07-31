# SnapLink

> A URL shortening platform built with Java and Spring Boot, designed using modern backend engineering principles with a focus on scalability, maintainability, and performance.

## Why SnapLink?

Long URLs are difficult to share, remember, and manage.

SnapLink solves this problem by allowing users to:

- Generate short URLs
- Create custom aliases
- Set URL expiration
- Track click analytics
- Manage URLs from a single dashboard

The long-term goal is to build a scalable URL management platform capable of handling millions of redirects efficiently.

---

# Current Development Status

Current Phase: **Foundation**

Completed:

- ✅ Spring Boot project initialization
- ✅ PostgreSQL setup
- ✅ Database connectivity
- ✅ Health Check API (`/health`)
- ✅ Initial database design completed
- ✅ Product architecture planned
- ✅ Flyway integrated
- ✅ Database migration structure created

In Progress:

- User database schema design
- Flyway migration implementation

Upcoming:

- User Authentication
- URL Shortening API
- Redirect Service
- Analytics Engine
- Redis Cache
- Kafka Event Processing

---

# Technology Stack

| Technology | Purpose | Why it was chosen |
|------------|----------|-------------------|
| Java 21 | Programming Language | Modern LTS version with strong performance and enterprise support |
| Spring Boot | Backend Framework | Rapid development, dependency injection, production-ready ecosystem |
| PostgreSQL | Relational Database | ACID compliance, strong indexing, enterprise-grade SQL support |
| Maven | Dependency Management | Standard Java build and dependency management tool |
| DBeaver | Database Client | Database inspection, SQL execution, schema visualization |
| Git | Version Control | Source code management and collaboration |
| Flyway | Database Versioning | Version-controlled database migrations and schema evolution |

---

# Planned Technologies

The following technologies will be introduced as the product evolves.

- Spring Security
- JWT Authentication
- Redis
- Apache Kafka
- Docker
- Swagger / OpenAPI
- JUnit & Mockito
- GitHub Actions

---
# Repository Structure

```text

snaplink/
│
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/
│   │   │       └── snaplink/
│   │   │           ├── config/
│   │   │           ├── controller/
│   │   │           ├── dto/
│   │   │           ├── entity/
│   │   │           ├── exception/
│   │   │           ├── repository/
│   │   │           ├── service/
│   │   │           ├── util/
│   │   │           └── SnaplinkApplication.java
│   │   │
│   │   └── resources/
│   │       ├── application.properties
│   │       └── db/
│   │           └── migration/
│   │
│   └── test/
│
├── Docs/
│   └── API.md
│
├── README.md
├── pom.xml
└── .gitignore
```
---


# Documentation

Detailed documentation will be maintained separately.

- High-Level Design
- Low-Level Design
- Database Design
- API Documentation
- Engineering Decisions
- Setup Guide

---

# Development Philosophy

SnapLink is being built incrementally using a product engineering approach.

Every feature follows the same lifecycle:

1. Design
2. Database
3. Implementation
4. Testing
5. Documentation
6. Version Control

This ensures the product remains maintainable, scalable, and easy to extend.

---

# Roadmap

- [x] Project Setup
- [x] Database Planning
- [x] Flyway Configuration
- [ ] User Management
- [ ] URL Shortening
- [ ] Redirect Service
- [ ] Analytics
- [ ] Authentication
- [ ] Redis Integration
- [ ] Kafka Integration
- [ ] Docker Deployment
- [ ] CI/CD Pipeline

---

> This repository is actively developed and updated as new features are implemented.
 
---

# API Design

SnapLink follows RESTful API design principles. The APIs are designed around the core business operations of the product and are implemented incrementally.

## Public APIs (MVP)

| Method | Endpoint | Description | Authentication |
|--------|----------|-------------|----------------|
| POST | `/api/v1/urls` | Create a new shortened URL | ❌ No |
| GET | `/{shortCode}` | Redirect to the original URL | ❌ No |

## Protected APIs

| Method | Endpoint | Description | Authentication |
|--------|----------|-------------|----------------|
| GET | `/api/v1/urls` | Get all URLs created by the logged-in user | ✅ Yes |
| GET | `/api/v1/urls/{id}` | Get details of a specific URL | ✅ Yes |
| PUT | `/api/v1/urls/{id}` | Update URL information | ✅ Yes |
| DELETE | `/api/v1/urls/{id}` | Delete a shortened URL | ✅ Yes |
| PUT | `/api/v1/urls/{id}/alias` | Update custom alias | ✅ Yes |
| PUT | `/api/v1/urls/{id}/expiration` | Update expiration date | ✅ Yes |
| GET | `/api/v1/urls/{id}/analytics` | View analytics for a URL | ✅ Yes |
| GET | `/api/v1/urls/{id}/qrcode` | Generate QR code for a URL | ✅ Yes |

## Authentication APIs

| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/v1/auth/register` | Register a new user |
| POST | `/api/v1/auth/login` | Authenticate user and issue JWT |
| POST | `/api/v1/auth/refresh` | Refresh access token |
| POST | `/api/v1/auth/logout` | Logout current user |

> Authentication and protected APIs will be implemented after the core URL shortening functionality is completed.