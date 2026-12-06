
# Buyora — Full-Stack E-Commerce Platform

A full-stack e-commerce web application built using React, Java, 
Spring Boot, Spring Security, and H2 Database.

Designed and developed by **[Siva](https://github.com/imsiva03)**.

![React](https://img.shields.io/badge/React-18-61DAFB?style=for-the-badge&logo=react&logoColor=white)
![Java](https://img.shields.io/badge/Java-25-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![Spring Boot](https://img.shields.io/badge/Spring_Boot-3.5-6DB33F?style=for-the-badge&logo=springboot&logoColor=white)
![Hibernate](https://img.shields.io/badge/Hibernate-ORM-59666C?style=for-the-badge&logo=hibernate&logoColor=white)
![H2](https://img.shields.io/badge/Database-H2-004088?style=for-the-badge)
![JWT](https://img.shields.io/badge/JWT-Authentication-000000?style=for-the-badge&logo=jsonwebtokens)
![Vite](https://img.shields.io/badge/Vite-5-646CFF?style=for-the-badge&logo=vite&logoColor=white)

---

## Table of Contents

- [Project Overview](#project-overview)
- [Project Objectives](#project-objectives)
- [Key Features](#key-features)
- [Technology Stack](#technology-stack)
- [System Architecture](#system-architecture)
- [Database Architecture](#database-architecture)
- [Project Structure](#project-structure)
- [Application Workflow](#application-workflow)
- [Installation and Setup](#installation-and-setup)
- [Demo Credentials](#demo-credentials)
- [Security](#security)
- [Limitations](#limitations)
- [Future Enhancements](#future-enhancements)
- [Contributing](#contributing)
- [Author](#author)

---

## Project Overview

Buyora is a full-stack e-commerce application that simulates 
the functionality of a modern online shopping platform.

Customers can explore products, filter categories, manage their 
shopping carts, place orders, and track order statuses.

Administrators can manage product inventory, monitor customer 
orders, and update order fulfillment statuses.

The application follows a decoupled, three-tier architecture, 
separating the presentation layer, business logic, and database 
operations to improve maintainability and scalability.

## Project Objectives

- Develop a complete full-stack e-commerce application.
- Implement RESTful communication between frontend and backend.
- Implement authentication and role-based authorization.
- Manage relational data using Hibernate and Spring Data JPA.
- Implement transactional checkout and inventory management.
- Maintain a modular and maintainable codebase.
- Demonstrate practical software engineering concepts.

---

## Key Features

### Customer Module

- User registration and login
- Product browsing
- Category-based filtering
- Product search
- Individual product details
- Shopping cart management
- Product quantity adjustment
- Checkout and shipping information
- Order placement
- Order history
- Order status tracking

### Administrator Module

- Role-based administrator access
- Product creation, updating, and deletion through APIs
- Inventory management
- Customer order management
- Order fulfillment status updates
- Category management through backend APIs

### Backend Module

- RESTful API architecture
- JWT-based authentication
- BCrypt password hashing
- Role-based access control
- Request validation
- Global exception handling
- Transactional order processing
- Automatic stock deduction
- Database-backed shopping cart
- Preconfigured demonstration data

---

## Technology Stack

| Layer | Technology | Purpose |
| --- | --- | --- |
| Frontend | React 18 | User interface |
| Backend | Java 25 | Server-side programming |
| Framework | Spring Boot 3.5.16 | REST API development |
| Security | Spring Security | Authentication and authorization |
| Authentication | JWT | Token-based authentication |
| ORM | Hibernate | Object-relational mapping |
| Data Access | Spring Data JPA | Database operations |
| Database | H2 | In-memory relational database |
| State Management | React Context API | Authentication and cart state |
| Routing | React Router 6 | Client-side navigation |
| HTTP Client | Axios | API communication |
| Frontend Build Tool | Vite 5 | Development and production builds |
| Backend Build Tool | Maven | Dependency and build management |
| Icons | Lucide React | Interface icons |

---

## System Architecture

Buyora follows a three-tier architecture consisting of:

1. Presentation Layer
2. Business Logic Layer
3. Data Access Layer

```mermaid
flowchart TD
    A[Customer / Administrator] --> B[React Frontend]
    B -->|HTTP Requests| C[REST API]
    C --> D[Spring Security and JWT]
    D --> E[Controller Layer]
    E --> F[Service Layer]
    F --> G[Repository Layer]
    G --> H[Hibernate / JPA]
    H --> I[(H2 Database)]
```

### Presentation Layer

The React frontend manages the user interface, navigation, 
authentication state, shopping cart state, and communication 
with backend REST APIs.

### Business Logic Layer

Spring Boot handles authentication, authorization, product 
management, stock validation, order processing, and application 
business rules.

### Data Access Layer

Spring Data JPA and Hibernate manage database interactions, 
entity relationships, and data persistence within the running 
application.

---

## Database Architecture

The application uses a relational database structure consisting 
of the following primary entities:

| Entity | Description |
| --- | --- |
| User | Customer and administrator information |
| Product | Product details, pricing, and stock |
| Category | Product classification |
| Cart | Customer shopping cart |
| CartItem | Products and quantities within a cart |
| Order | Customer order information |
| OrderItem | Products purchased within an order |

### Entity Relationship Overview

```mermaid
erDiagram
    USER ||--o{ ORDER : places
    USER ||--o| CART : owns
    CATEGORY ||--o{ PRODUCT : contains
    CART ||--o{ CART_ITEM : contains
    PRODUCT ||--o{ CART_ITEM : references
    ORDER ||--o{ ORDER_ITEM : contains
    PRODUCT ||--o{ ORDER_ITEM : references
```

---

## Project Structure

```text
Buyora/
│
├── backend/
│   ├── pom.xml
│   └── src/main/
│       ├── java/com/buyora/
│       │   ├── config/
│       │   ├── controller/
│       │   ├── dto/
│       │   ├── exception/
│       │   ├── model/
│       │   ├── repository/
│       │   ├── service/
│       │   └── BuyoraApplication.java
│       │
│       └── resources/
│           └── application.yml
│
├── frontend/
│   ├── src/
│   │   ├── api/
│   │   ├── components/
│   │   ├── context/
│   │   ├── pages/
│   │   ├── App.jsx
│   │   ├── main.jsx
│   │   └── index.css
│   │
│   ├── package.json
│   ├── package-lock.json
│   ├── index.html
│   └── vite.config.js
│
├── start-backend.bat
├── start-frontend.bat
├── .gitignore
└── README.md
```

### Backend Directory Responsibilities

| Directory | Responsibility |
| --- | --- |
| config | Security, JWT, and application configuration |
| controller | REST API endpoints |
| dto | Data transfer between application layers |
| exception | Centralized exception handling |
| model | Database entities |
| repository | Database access operations |
| service | Business logic and transaction management |

### Frontend Directory Responsibilities

| Directory | Responsibility |
| --- | --- |
| api | Axios configuration and API communication |
| components | Reusable UI components |
| context | Global authentication and cart state |
| pages | Application pages and views |

---

## Application Workflow

### Customer Shopping Workflow

```mermaid
flowchart TD
    A[Browse Products] --> B[Select Product]
    B --> C[Add to Cart]
    C --> D[Login or Register if required]
    D --> E[Checkout]
    E --> F{Stock Available?}
    F -->|No| G[Display Error]
    F -->|Yes| H[Process Order]
    H --> I[Update Inventory]
    I --> J[Clear Shopping Cart]
    J --> K[View Order History]
```

### Order Processing

When a customer places an order, the backend:

1. Identifies the authenticated customer.
2. Retrieves the customer's shopping cart.
3. Validates product stock availability.
4. Calculates the total order amount.
5. Creates the order and associated order items.
6. Deducts purchased quantities from inventory.
7. Clears the shopping cart.
8. Returns the order details.

Order processing is managed within a database transaction.

---

## Installation and Setup

Follow the instructions below to run Buyora on your local machine.

### Prerequisites

Ensure the following software is installed:

- [Java JDK 25](https://www.oracle.com/java/technologies/downloads/)
- [Apache Maven](https://maven.apache.org/download.cgi)
- [Node.js](https://nodejs.org/) (18 or higher; a supported LTS version recommended)
- npm
- [Git](https://git-scm.com/downloads)

Verify the installations:

```bash
java -version
mvn -version
node -v
npm -v
git --version
```

### Step 1 — Clone the Repository

```bash
git clone https://github.com/imsiva03/Buyora.git
cd Buyora
```

### Step 2 — Start the Backend

Open a terminal in the project root:

```bash
cd backend
mvn spring-boot:run
```

The backend will run at:

http://localhost:8080

### Step 3 — Start the Frontend

Open a separate terminal in the project root:

```bash
cd frontend
npm install
npm run dev
```

The frontend will run at:

http://localhost:3000

The Vite development server forwards `/api` requests to the 
Spring Boot backend running on port 8080.

### Step 4 — Access the Application

Open the following URL in your browser:

http://localhost:3000

Both the frontend and backend must be running.

### Windows Users

The repository includes startup scripts for Windows:

```bat
start-backend.bat
start-frontend.bat
```

Review these scripts before running them to ensure their 
configuration matches your local environment.

---

## Database Configuration

Buyora uses an embedded H2 in-memory database.

No separate MySQL or PostgreSQL installation is required 
for local development.

Access the H2 database console at:

http://localhost:8080/h2-console

| Configuration | Value |
| --- | --- |
| JDBC URL | jdbc:h2:mem:buyoradb |
| Username | sa |
| Password | Leave blank |

Database settings are available in:

```text
backend/src/main/resources/application.yml
```

**Note:** Since H2 is configured as an in-memory database, 
application data is lost when the backend process stops.

---

## Demo Credentials

The following demonstration accounts are documented for 
testing the application locally.

| Role | Email | Password |
| --- | --- | --- |
| Administrator | admin@buyora.com | admin123 |
| Customer | john@example.com | password123 |

These credentials are intended exclusively for local 
development and demonstration purposes.

---

## Security

The application implements the following security mechanisms:

- Spring Security authentication and authorization
- JWT-based authentication
- BCrypt password hashing
- Role-based access control
- Protected frontend routes
- Protected backend API endpoints
- Request validation
- Order ownership verification

### User Roles

| Role | Permissions |
| --- | --- |
| CUSTOMER | Browse products, manage cart, place orders, and view personal orders |
| ADMIN | Manage products, categories, inventory, and customer orders |

Before production deployment, JWT secrets must be moved to 
environment variables, default credentials must be changed 
or removed, and the H2 console should be disabled.

---

## Production Build

### Frontend

```bash
cd frontend
npm run build
```

The production frontend build will be generated in:

```text
frontend/dist/
```

### Backend

```bash
cd backend
mvn clean package
```

The packaged backend application will be generated in:

```text
backend/target/
```

Production deployment requires additional API routing, 
database, and security configuration.

---

## Limitations

Buyora is currently designed as a development and 
demonstration project.

- The H2 database does not retain data after application shutdown.
- A real payment gateway integration is not verified.
- Default security settings are intended for local development.
- Concurrent inventory updates require further protection.
- Production deployment and comprehensive testing are required 
  before commercial use.

---

## Future Enhancements

- [ ] MySQL or PostgreSQL database integration
- [ ] Online payment gateway integration
- [ ] Product wishlist functionality
- [ ] Product recommendation system
- [ ] Email and order notifications
- [ ] Advanced product filtering
- [ ] Sales and inventory analytics
- [ ] Improved concurrent inventory management
- [ ] Automated unit and integration testing
- [ ] Swagger / OpenAPI documentation
- [ ] Docker containerization
- [ ] CI/CD integration
- [ ] Cloud deployment

---

## Contributing

Feedback, suggestions, and bug reports are welcome.

Issues can be reported through the 
[GitHub Issues](https://github.com/imsiva03/Buyora/issues) page.

---

## License

No explicit software license is currently specified.
Please contact the author regarding reuse or redistribution.

---

## Author

### Sivasankaran

**Software Developer | Full-Stack Development**

Designed and developed Buyora to demonstrate practical 
knowledge of full-stack application development, REST API 
architecture, authentication, database management, and 
software engineering principles.

[![GitHub](https://img.shields.io/badge/GitHub-imsiva03-181717?style=for-the-badge&logo=github)](https://github.com/imsiva03)

---

If you find this project useful, consider giving the 
repository a star.

**Designed and Developed by Sivasankaran **
