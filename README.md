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
│   └── main/
│       ├── java/
│       └── resources/
│           ├── application.properties
│           └── db/
│               └── migration/
├── docs/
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