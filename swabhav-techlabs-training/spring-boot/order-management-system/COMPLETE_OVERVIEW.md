# Order Management System - Complete Implementation Overview

## Executive Summary

This is a Spring Boot REST API for managing an e-commerce order system with three main entities:
- **Customers** - Users who place orders
- **Products** - Items available for purchase
- **Orders** - Orders placed by customers containing one or more products

**Framework:** Spring Boot 4.0.4 (Java 17)
**Database:** PostgreSQL
**ORM:** Hibernate JPA
**Data Mapping:** MapStruct 1.6.3

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    REST Controllers                          │
│    (CustomerController, ProductController, OrderController) │
└───────────────────────┬─────────────────────────────────────┘
                        │
┌───────────────────────▼─────────────────────────────────────┐
│                   Service Layer                              │
│  (Interface + Implementation with Business Logic)            │
└───────────────────────┬─────────────────────────────────────┘
                        │
        ┌───────────────┼───────────────┐
        ▼               ▼               ▼
   ┌─────────┐    ┌─────────┐     ┌──────────┐
   │  Mapper │    │  Mapper │     │ Mapper   │
   │ (Entity │    │ (Entity │     │ (Entity  │
   │   ↔DTO)│    │  ↔DTO)  │     │  ↔DTO)   │
   └─────────┘    └─────────┘     └──────────┘
        │               │               │
┌───────▼───────────────▼───────────────▼────────────────────┐
│              Repository Layer (JPA)                         │
│   (CustomerRepository, ProductRepository, OrderRepository) │
└───────────────────────┬─────────────────────────────────────┘
                        │
┌───────────────────────▼─────────────────────────────────────┐
│              Database (PostgreSQL)                           │
│    (customers | products | orders | order_product)         │
└─────────────────────────────────────────────────────────────┘
```

---

## Entity Relationships Diagram

```
┌──────────────────────────────────────────────────────────────┐
│                      Customer                                │
│  ┌──────────┬────────────┬────────────┬────────────────────┐ │
│  │ id (PK)  │ name       │ email      │ orders (1:N)       │ │
│  │ 1        │ John Doe   │ john@...   │ [Order1, Order2]   │ │
│  └──────────┴────────────┴────────────┴────────────────────┘ │
└────────────────────────────────────┬──────────────────────────┘
                                     │ 1:N
                                     │
┌────────────────────────────────────▼──────────────────────────┐
│                         Order                                 │
│  ┌──────────┬────────────┬────────────┬────────────────────┐  │
│  │ id (PK)  │ orderDate  │ totalAmt   │ products (M:N)     │  │
│  │ 1        │ 2024-01-15 │ 150.00     │ [Prod1, Prod2]     │  │
│  └──────────┴────────────┴────────────┴────────────────────┘  │
└────────────────────────────────────┬──────────────────────────┘
                                     │ M:N
                     ┌───────────────┴────────────────┐
                     │                                │
┌────────────────────▼─────────────────────────────────────────┐
│                      Product                                 │
│  ┌──────────┬────────────┬────────────────────────────────┐  │
│  │ id (PK)  │ name       │ price                          │  │
│  │ 1        │ Laptop     │ 1000.00                        │  │
│  │ 2        │ Mouse      │ 50.00                          │  │
│  └──────────┴────────────┴────────────────────────────────┘  │
└───────────────────────────────────────────────────────────────┘

Join Table: order_product
┌──────────────┬────────────────┐
│ order_id(FK) │ product_id(FK) │
├──────────────┼────────────────┤
│ 1            │ 1              │
│ 1            │ 2              │
│ 2            │ 1              │
└──────────────┴────────────────┘
```

---

## Data Flow Example

### Creating an Order

```
1. CLIENT REQUEST:
   POST /api/v1/orders
   {
     "customerId": 1,
     "productIds": [1, 2]
   }

2. CONTROLLER (OrderController.createOrder)
   - Receives @Valid OrderRequestDto
   - Calls orderService.createOrder(dto)

3. SERVICE (OrderServiceImpl.createOrder)
   - Validates customer exists
   - Validates products exist
   - Calculates total: 1000 + 50 = 1050
   - Creates Order entity
   - Calls orderRepository.save()

4. REPOSITORY (OrderRepository)
   - Saves order to database
   - Returns saved Order entity

5. MAPPER (OrderMapper)
   - Converts Order entity to OrderResponseDto
   - Maps nested Customer → CustomerSummaryDto
   - Maps nested Products → List<ProductResponseDto>

6. RESPONSE:
   {
     "id": 1,
     "orderDate": "2024-01-15T10:30:00",
     "totalAmount": 1050.00,
     "customer": {
       "id": 1,
       "name": "John Doe"
     },
     "products": [
       {"id": 1, "name": "Laptop", "price": 1000.00},
       {"id": 2, "name": "Mouse", "price": 50.00}
     ]
   }
```

---

## Complete File Structure

```
order-management-system/
├── pom.xml                          [Dependencies & Build Config]
├── mvnw / mvnw.cmd                  [Maven Wrapper]
│
├── src/main/java/com/tss/ordermanagementsystem/
│   │
│   ├── OrderManagementApplication.java      [Main Spring Boot Application]
│   │
│   ├── controller/                          [REST Endpoints]
│   │   ├── CustomerController.java          [Create, Read, Update, Delete Customers]
│   │   ├── ProductController.java           [Create, Read, Update, Delete Products]
│   │   └── OrderController.java             [Create, Read, Delete Orders & Products]
│   │
│   ├── service/                             [Business Logic Interface & Impl]
│   │   ├── CustomerService.java             [Interface]
│   │   ├── ProductService.java              [Interface]
│   │   ├── OrderService.java                [Interface]
│   │   └── impl/
│   │       ├── CustomerServiceImpl.java      [Implementation]
│   │       ├── ProductServiceImpl.java       [Implementation]
│   │       └── OrderServiceImpl.java         [Implementation]
│   │
│   ├── mapper/                              [DTO ↔ Entity Conversion (MapStruct)]
│   │   ├── CustomerMapper.java              [Customer mappings]
│   │   ├── ProductMapper.java               [Product mappings]
│   │   └── OrderMapper.java                 [Order mappings]
│   │
│   ├── repository/                          [Data Access (JPA)]
│   │   ├── CustomerRepository.java          [JpaRepository for Customer]
│   │   ├── ProductRepository.java           [JpaRepository for Product]
│   │   └── OrderRepository.java             [JpaRepository for Order]
│   │
│   ├── entity/                              [Database Models]
│   │   ├── Customer.java                    [Customer Entity]
│   │   ├── Product.java                     [Product Entity]
│   │   └── Order.java                       [Order Entity]
│   │
│   ├── dto/                                 [Data Transfer Objects]
│   │   ├── CustomerSummaryDto.java          [Lightweight customer DTO]
│   │   ├── request/
│   │   │   ├── CustomerRequestDto.java      [Input for create/update]
│   │   │   ├── ProductRequestDto.java       [Input for create/update]
│   │   │   └── OrderRequestDto.java         [Input for create]
│   │   └── response/
│   │       ├── CustomerResponseDto.java     [Output with order summary]
│   │       ├── ProductResponseDto.java      [Output]
│   │       └── OrderResponseDto.java        [Output with nested objects]
│   │
│   └── exception/                           [Exception Handling]
│       ├── ApplicationException.java        [Base Exception]
│       ├── BadRequestException.java         [400 - Bad Request]
│       ├── BusinessException.java           [Business Logic Errors]
│       ├── DuplicateResourceException.java  [409 - Conflict/Duplicate]
│       ├── ResourceNotFoundException.java   [404 - Not Found]
│       ├── ErrorResponse.java               [Standard Error Format]
│       └── GlobalExceptionHandler.java      [Centralized Exception Handling]
│
├── src/main/resources/
│   ├── application.properties       [Database & App Configuration]
│   ├── static/                      [Static Assets (CSS, JS, Images)]
│   └── templates/                   [HTML Templates (if using Thymeleaf)]
│
└── src/test/java/                   [Test Classes]
    └── OrderManagementSystemApplicationTests.java
```

---

## API Endpoints Reference

### Customer API
```
POST   /api/v1/customers
GET    /api/v1/customers
GET    /api/v1/customers/{id}
PUT    /api/v1/customers/{id}
DELETE /api/v1/customers/{id}
GET    /api/v1/customers/{id}/orders
```

### Product API
```
POST   /api/v1/products
GET    /api/v1/products
GET    /api/v1/products/{id}
PUT    /api/v1/products/{id}
DELETE /api/v1/products/{id}
```

### Order API
```
POST   /api/v1/orders
GET    /api/v1/orders
GET    /api/v1/orders/{id}
DELETE /api/v1/orders/{id}
GET    /api/v1/orders/customer/{customerId}
POST   /api/v1/orders/{orderId}/products      [Add products]
DELETE /api/v1/orders/{orderId}/products     [Remove products]
```

---

## Key Technologies & Dependencies

### Core Framework
- **Spring Boot 4.0.4** - Application Framework
- **Spring Data JPA** - Database abstraction
- **Hibernate** - ORM
- **Jakarta Persistence** - Entity mapping annotations

### Database
- **PostgreSQL** - Relational Database
- **PostgreSQL JDBC Driver** - Database connectivity

### Data Mapping
- **MapStruct 1.6.3** - DTO ↔ Entity conversion
- **Lombok** - Code generation (getters, setters, constructors)

### Validation
- **Jakarta Validation** - Bean validation (@NotNull, @Email, etc.)

### Development
- **Spring DevTools** - Hot reload during development

---

## Database Schema

```sql
-- Customers Table
CREATE TABLE customers (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NOT NULL
);

-- Products Table
CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    price DOUBLE PRECISION NOT NULL
);

-- Orders Table
CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    order_date TIMESTAMP NOT NULL,
    total_amount DOUBLE PRECISION NOT NULL,
    customer_id BIGINT NOT NULL,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Order-Product Join Table (Many-to-Many)
CREATE TABLE order_product (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
```

---

## Development Workflow

### 1. Create a Resource (Customer)
```
1. User sends: POST /api/v1/customers
2. CustomerController.createCustomer() receives request
3. CustomerServiceImpl.create() validates & saves to DB
4. CustomerMapper converts Entity to ResponseDto
5. JSON response sent back with HTTP 201
```

### 2. Retrieve Resources
```
1. User sends: GET /api/v1/customers
2. CustomerController.getAllCustomers()
3. CustomerServiceImpl.getAll() fetches from DB
4. CustomerMapper converts List<Entity> to List<ResponseDto>
5. JSON array sent back with HTTP 200
```

### 3. Update a Resource
```
1. User sends: PUT /api/v1/customers/{id}
2. CustomerController.updateCustomer()
3. CustomerServiceImpl.update() validates & updates
4. CustomerMapper.updateEntityFromRequestDto() merges changes
5. Updated entity saved & returned with HTTP 200
```

### 4. Delete a Resource
```
1. User sends: DELETE /api/v1/customers/{id}
2. CustomerController.deleteCustomer()
3. CustomerServiceImpl.delete() removes from DB
4. HTTP 204 No Content returned
```

---

## Exception Handling

### Global Exception Handler
The `GlobalExceptionHandler` automatically catches and formats exceptions:

```
ResourceNotFoundException (404)  → Customer not found with ID: 1
DuplicateResourceException (409) → Email already exists
BadRequestException (400)        → At least one product is required
BusinessException (400)          → Business logic violations
```

Each exception returns:
```json
{
  "timestamp": "2024-01-15T10:30:00",
  "status": 404,
  "message": "Customer not found with ID: 1",
  "path": "/api/v1/customers/1"
}
```

---

## Implementation Checklist

- [ ] **Mappers** - Create MapStruct mapper interfaces
  - [ ] CustomerMapper
  - [ ] ProductMapper
  - [ ] OrderMapper

- [ ] **Services** - Implement business logic in service classes
  - [ ] CustomerServiceImpl
  - [ ] ProductServiceImpl
  - [ ] OrderServiceImpl

- [ ] **Controllers** - Create REST endpoints
  - [ ] CustomerController
  - [ ] ProductController
  - [ ] OrderController

- [ ] **Repositories** - Add custom query methods
  - [ ] CustomerRepository.findByEmail()
  - [ ] ProductRepository.findByName()
  - [ ] OrderRepository.findByCustomerId()

- [ ] **Testing**
  - [ ] Unit tests for services
  - [ ] Integration tests for controllers
  - [ ] Test database connectivity

- [ ] **Documentation**
  - [ ] API documentation
  - [ ] Postman collection

---

## Testing the API with Postman

### 1. Create a Customer
```
POST /api/v1/customers
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com"
}
```

### 2. Create a Product
```
POST /api/v1/products
Content-Type: application/json

{
  "name": "Laptop",
  "price": 1000.00
}
```

### 3. Create an Order
```
POST /api/v1/orders
Content-Type: application/json

{
  "customerId": 1,
  "productIds": [1, 2]
}
```

### 4. Get All Orders
```
GET /api/v1/orders
```

### 5. Get Customer's Orders
```
GET /api/v1/orders/customer/1
```

---

## Additional Resources

- **MAPPER_IMPLEMENTATION_GUIDE.md** - Detailed MapStruct setup
- **SERVICE_CONTROLLER_GUIDE.md** - Complete service & controller code
- **PROJECT_ANALYSIS.md** - Detailed project structure analysis

---

## Configuration Files

### application.properties
```properties
spring.application.name=order-management-system
spring.datasource.url=jdbc:postgresql://localhost:5432/order_management_db
spring.datasource.username=postgres
spring.datasource.password=Temp@123456
spring.jpa.database-platform=org.hibernate.dialect.PostgreSQLDialect
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.devtools.restart.enabled=true
```

### pom.xml (Key Dependencies)
- Spring Boot Starter Web MVC
- Spring Boot Starter Data JPA
- Spring Boot Starter Validation
- PostgreSQL Driver
- MapStruct 1.6.3
- Lombok

---

## Next Steps

1. Create the three mapper interfaces in the `mapper/` folder
2. Implement all service methods with business logic
3. Create REST controllers with all endpoints
4. Add custom query methods to repositories (findByEmail, findByName, findByCustomerId)
5. Test all endpoints using Postman
6. Write unit and integration tests

For detailed implementation code, refer to **SERVICE_CONTROLLER_GUIDE.md** and **MAPPER_IMPLEMENTATION_GUIDE.md**.

