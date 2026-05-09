# Visual Architecture & Flow Diagrams

## 1. High-Level System Architecture

```
┌──────────────────────────────────────────────────────────────────────┐
│                         CLIENT LAYER                                 │
│                   (Browser/Postman/Mobile App)                       │
└────────────────────────────┬─────────────────────────────────────────┘
                             │ HTTP/REST
┌────────────────────────────▼─────────────────────────────────────────┐
│                      PRESENTATION LAYER                              │
│                                                                      │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐  │
│  │  CustomerController  │  │  ProductController  │  │  OrderController │  │
│  │                  │  │                  │  │                  │  │
│  │ POST   /api/v1/  │  │ POST   /api/v1/  │  │ POST   /api/v1/  │  │
│  │ GET    customers │  │ GET    products  │  │ GET    orders    │  │
│  │ PUT    {id}      │  │ PUT    {id}      │  │ PUT    {id}      │  │
│  │ DELETE           │  │ DELETE           │  │ DELETE           │  │
│  └────────┬─────────┘  └────────┬─────────┘  └────────┬─────────┘  │
└───────────┼──────────────────────┼──────────────────────┼────────────┘
            │                      │                      │
            └──────────┬───────────┴──────────┬───────────┘
                       │                      │
┌──────────────────────▼──────────────────────▼────────────────────────┐
│                      BUSINESS LOGIC LAYER                            │
│                                                                      │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐  │
│  │   CustomerService    │  │   ProductService    │  │   OrderService   │  │
│  │     (Interface)      │  │     (Interface)     │  │    (Interface)   │  │
│  └────────┬─────────┘  └────────┬─────────┘  └────────┬─────────┘  │
│           │                      │                      │            │
│  ┌────────▼─────────┐  ┌────────▼─────────┐  ┌────────▼─────────┐  │
│  │ CustomerServiceImpl│  │ ProductServiceImpl│  │ OrderServiceImpl  │  │
│  │                  │  │                  │  │                  │  │
│  │ + Validation     │  │ + Validation     │  │ + Validation     │  │
│  │ + Business Logic │  │ + Business Logic │  │ + Business Logic │  │
│  │ + Transactions   │  │ + Transactions   │  │ + Transactions   │  │
│  └────────┬─────────┘  └────────┬─────────┘  └────────┬─────────┘  │
└───────────┼──────────────────────┼──────────────────────┼────────────┘
            │                      │                      │
┌───────────┼──────────────────────┼──────────────────────┼────────────┐
│           │                      │                      │            │
│  ┌────────▼──────────────────────▼──────────────────────▼─────────┐ │
│  │                   MAPPING LAYER (MapStruct)                     │ │
│  │                                                                 │ │
│  │  CustomerMapper  │  ProductMapper  │  OrderMapper             │ │
│  │                                                                 │ │
│  │  Entity ↔ DTO    │  Entity ↔ DTO    │  Entity ↔ DTO          │ │
│  └────────┬──────────────────────┬──────────────────────┬─────────┘ │
└───────────┼──────────────────────┼──────────────────────┼────────────┘
            │                      │                      │
┌───────────┼──────────────────────┼──────────────────────┼────────────┐
│           │                      │                      │            │
│  ┌────────▼──────────────────────▼──────────────────────▼─────────┐ │
│  │                    DATA ACCESS LAYER (JPA)                      │ │
│  │                                                                 │ │
│  │  CustomerRepository  │  ProductRepository  │  OrderRepository  │ │
│  │                                                                 │ │
│  │  extends JpaRepository<T, Long>                               │ │
│  └────────┬──────────────────────┬──────────────────────┬─────────┘ │
└───────────┼──────────────────────┼──────────────────────┼────────────┘
            │                      │                      │
┌───────────┼──────────────────────┼──────────────────────┼────────────┐
│           │                      │                      │            │
│           ▼                      ▼                      ▼            │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐             │
│  │ customers    │  │ products     │  │ orders       │             │
│  │ Table        │  │ Table        │  │ Table        │             │
│  └──────────────┘  └──────────────┘  └──────────────┘             │
│                                                                    │
│  ┌────────────────────────────────────────────────────────────┐  │
│  │          order_product (Join Table for M:N)                │  │
│  └────────────────────────────────────────────────────────────┘  │
│                                                                    │
│                         PostgreSQL Database                       │
└────────────────────────────────────────────────────────────────────┘
```

---

## 2. Request-Response Flow (Example: Create Customer)

```
┌─────────────────────────────────────────────────────────────────────┐
│                        CLIENT REQUEST                               │
│                                                                     │
│  POST /api/v1/customers                                             │
│  Content-Type: application/json                                     │
│                                                                     │
│  {                                                                  │
│    "name": "John Doe",                                              │
│    "email": "john@example.com"                                      │
│  }                                                                  │
└────────────────────────┬────────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────────┐
│               1. CONTROLLER (CustomerController)                    │
│                                                                     │
│  @PostMapping                                                       │
│  public ResponseEntity<CustomerResponseDto> createCustomer(        │
│      @Valid @RequestBody CustomerRequestDto dto) {                │
│      // Validation applied automatically via @Valid               │
│      CustomerResponseDto response = service.create(dto);           │
│      return ResponseEntity.status(201).body(response);            │
│  }                                                                  │
│                                                                     │
│  ✓ Validation passed                                               │
│  ✓ Calls service.create(dto)                                       │
└────────────────────────┬────────────────────────────────────────────┘
                         │
┌────────────────────────▼────────────────────────────────────────────┐
│            2. SERVICE (CustomerServiceImpl)                          │
│                                                                     │
│  public CustomerResponseDto create(CustomerRequestDto dto) {       │
│      // Business logic validation                                  │
│      if (emailExists(dto.getEmail())) {                             │
│          throw new DuplicateResourceException(...);                │
│      }                                                              │
│                                                                     │
│      // Map DTO to Entity                                          │
│      Customer customer = mapper.requestDtoToEntity(dto);           │
│                                                                     │
│      // Save to database                                           │
│      Customer saved = repository.save(customer);                   │
│                                                                     │
│      // Map Entity to Response DTO                                 │
│      return mapper.entityToResponseDto(saved);                     │
│  }                                                                  │
│                                                                     │
│  ✓ Validation passed                                               │
│  ✓ Mapping done                                                    │
│  ✓ Saved to database                                               │
└────────┬─────────────┬─────────────────────────────────────────────┘
         │             │
         │             └──────────┐
         │                        │
    ┌────▼────────────────────────▼────────┐
    │  3. MAPPER (CustomerMapper)           │
    │                                       │
    │  requestDtoToEntity()                 │
    │  Returns: Customer entity             │
    │                                       │
    │  entityToResponseDto()                │
    │  Returns: CustomerResponseDto         │
    └────┬────────────────────────┬─────────┘
         │                        │
    ┌────▼────────────────────────▼────────┐
    │  4. REPOSITORY (Save to DB)           │
    │                                       │
    │  repository.save(customer)            │
    │  → INSERT INTO customers ...          │
    │                                       │
    │  Returns: Saved Customer entity       │
    └────┬────────────────────────────────┘
         │
    ┌────▼──────────────────────────────┐
    │  5. DATABASE (PostgreSQL)          │
    │                                    │
    │  INSERT INTO customers (          │
    │    name, email, created_at, ...   │
    │  ) VALUES (                       │
    │    'John Doe', 'john@...', ...    │
    │  )                                │
    │                                    │
    │  ✓ Record inserted                 │
    │  ✓ Returns with ID = 1             │
    └────┬──────────────────────────────┘
         │
┌────────▼────────────────────────────────────────────────────────────┐
│              RESPONSE CHAIN (Back to Client)                        │
│                                                                     │
│  Response Data:                                                     │
│  {                                                                  │
│    "id": 1,                                                         │
│    "name": "John Doe",                                              │
│    "email": "john@example.com",                                     │
│    "totalOrders": 0                                                 │
│  }                                                                  │
│                                                                     │
│  HTTP Status: 201 Created                                           │
│  Location: /api/v1/customers/1                                      │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 3. Entity Relationship Diagram

```
┌────────────────────────────────────────────────────────────┐
│                        CUSTOMER                            │
├────────────────────────────────────────────────────────────┤
│ PRIMARY KEY                                                │
│  • id (BIGINT, AUTO_INCREMENT)                             │
├────────────────────────────────────────────────────────────┤
│ ATTRIBUTES                                                 │
│  • name (VARCHAR, NOT NULL)                                │
│  • email (VARCHAR, UNIQUE, NOT NULL)                       │
│  • createdAt (TIMESTAMP)                                   │
│  • updatedAt (TIMESTAMP)                                   │
├────────────────────────────────────────────────────────────┤
│ RELATIONSHIPS                                              │
│  • orders (OneToMany)                                      │
│    └─ CascadeType.ALL, OrphanRemoval = true                │
└────────────────────────┬─────────────────────────────────┘
                         │
                    1 (Customer)
                         │
                      Has Many
                         │
                    N (Order)
                         │
┌────────────────────────▼─────────────────────────────────┐
│                        ORDER                             │
├───────────────────────────────────────────────────────────┤
│ PRIMARY KEY                                               │
│  • id (BIGINT, AUTO_INCREMENT)                            │
├───────────────────────────────────────────────────────────┤
│ FOREIGN KEY                                               │
│  • customer_id → CUSTOMER.id                              │
├───────────────────────────────────────────────────────────┤
│ ATTRIBUTES                                                │
│  • orderDate (TIMESTAMP, NOT NULL)                        │
│  • totalAmount (DOUBLE, NOT NULL)                         │
│  • createdAt (TIMESTAMP)                                  │
│  • updatedAt (TIMESTAMP)                                  │
├───────────────────────────────────────────────────────────┤
│ RELATIONSHIPS                                             │
│  • customer (ManyToOne)                                   │
│  • products (ManyToMany via order_product)                │
└────────────────────────┬────────────────────────────────┘
                         │
                    M (Order)
                         │
                    Has Multiple
                         │
                    N (Product)
                         │
┌────────────────────────▼────────────────────────────────┐
│                      PRODUCT                            │
├──────────────────────────────────────────────────────────┤
│ PRIMARY KEY                                              │
│  • id (BIGINT, AUTO_INCREMENT)                           │
├──────────────────────────────────────────────────────────┤
│ ATTRIBUTES                                               │
│  • name (VARCHAR, UNIQUE, NOT NULL)                      │
│  • price (DOUBLE, NOT NULL)                              │
├──────────────────────────────────────────────────────────┤
│ RELATIONSHIPS                                            │
│  • orders (ManyToMany via order_product)                 │
└──────────────────────────────────────────────────────────┘


┌────────────────────────────────────────────┐
│      order_product (Join Table)            │
├────────────────────────────────────────────┤
│ COMPOSITE PRIMARY KEY                      │
│  • order_id (BIGINT, FK → ORDER)           │
│  • product_id (BIGINT, FK → PRODUCT)       │
└────────────────────────────────────────────┘
```

---

## 4. Service Layer Architecture

```
┌─────────────────────────────────────────────────────────────┐
│         CUSTOMERSERVICE (Interface)                         │
├─────────────────────────────────────────────────────────────┤
│ + create(CustomerRequestDto): CustomerResponseDto          │
│ + getAll(): List<CustomerResponseDto>                       │
│ + getById(Long): CustomerResponseDto                        │
│ + update(Long, CustomerRequestDto): CustomerResponseDto    │
│ + delete(Long): void                                        │
│ + getOrdersByCustomerId(Long): List<OrderResponseDto>      │
└────────────────┬────────────────────────────────────────────┘
                 │
                 │ implements
                 │
┌────────────────▼────────────────────────────────────────────┐
│       CUSTOMERSERVICEIMPL (Implementation)                  │
├─────────────────────────────────────────────────────────────┤
│ Autowired Dependencies:                                     │
│  - CustomerRepository                                       │
│  - CustomerMapper                                           │
│  - OrderMapper                                              │
├─────────────────────────────────────────────────────────────┤
│ Methods:                                                    │
│ 1. create()                                                 │
│    ├─ Check if email exists → throw DuplicateException    │
│    ├─ Map DTO to Entity                                   │
│    ├─ Save to database                                    │
│    └─ Map Entity to Response DTO                          │
│                                                             │
│ 2. getAll()                                                 │
│    ├─ Fetch all from database                             │
│    └─ Map entities to response DTOs                       │
│                                                             │
│ 3. getById()                                                │
│    ├─ Fetch by ID → throw if not found                    │
│    └─ Map to response DTO                                 │
│                                                             │
│ 4. update()                                                 │
│    ├─ Fetch existing                                       │
│    ├─ Validate new email                                  │
│    ├─ Update fields                                       │
│    ├─ Save                                                │
│    └─ Return mapped response                              │
│                                                             │
│ 5. delete()                                                 │
│    ├─ Fetch by ID → throw if not found                    │
│    └─ Delete from database                                │
│                                                             │
│ 6. getOrdersByCustomerId()                                 │
│    ├─ Verify customer exists                              │
│    ├─ Fetch orders                                        │
│    └─ Map to response DTOs                                │
│                                                             │
│ Annotations:                                               │
│  @Service                                                  │
│  @Transactional                                            │
│  @Transactional(readOnly = true) for read operations      │
└─────────────────────────────────────────────────────────────┘
```

---

## 5. DTO Mapping Strategy

```
REQUEST FLOW: RequestDTO → Entity → ResponseDTO

Input (JSON)
    ↓
    │ ┌──────────────────────────────────┐
    │ │ CustomerRequestDto               │
    │ │ ┌────────────────────────────┐  │
    │ │ │ - name: String             │  │
    │ │ │ - email: String            │  │
    │ │ └────────────────────────────┘  │
    │ └──────────────────────────────────┘
    │         ↓ (mapper)
    ├──────────────────────────────────────────────────────┐
    │       CustomerMapper.requestDtoToEntity()            │
    │   Converts RequestDTO fields to Entity fields        │
    └──────────────────────────────────────────────────────┘
    │         ↓
    │ ┌──────────────────────────────────┐
    │ │ Customer (Entity)                 │
    │ │ ┌────────────────────────────┐  │
    │ │ │ - id: Long                 │  │
    │ │ │ - name: String             │  │
    │ │ │ - email: String            │  │
    │ │ │ - createdAt: Instant       │  │
    │ │ │ - updatedAt: Instant       │  │
    │ │ │ - orders: List<Order>      │  │
    │ │ └────────────────────────────┘  │
    │ └──────────────────────────────────┘
    │         ↓ (repository.save)
    │      Database
    │         ↓
    │ ┌──────────────────────────────────┐
    │ │ Customer (Saved Entity)          │
    │ │ ┌────────────────────────────┐  │
    │ │ │ - id: 1                    │  │
    │ │ │ - name: "John Doe"         │  │
    │ │ │ - email: "john@example"    │  │
    │ │ │ - createdAt: 2024-01-15... │  │
    │ │ │ - updatedAt: 2024-01-15... │  │
    │ │ │ - orders: [1, 2, 3]        │  │
    │ │ └────────────────────────────┘  │
    │ └──────────────────────────────────┘
    │         ↓ (mapper)
    ├──────────────────────────────────────────────────────┐
    │      CustomerMapper.entityToResponseDto()            │
    │   Converts Entity fields to ResponseDTO fields       │
    │   - Calculates totalOrders = orders.size()           │
    └──────────────────────────────────────────────────────┘
    │         ↓
    │ ┌──────────────────────────────────┐
    │ │ CustomerResponseDto              │
    │ │ ┌────────────────────────────┐  │
    │ │ │ - id: 1                    │  │
    │ │ │ - name: "John Doe"         │  │
    │ │ │ - email: "john@example"    │  │
    │ │ │ - totalOrders: 3           │  │
    │ │ └────────────────────────────┘  │
    │ └──────────────────────────────────┘
    │         ↓
Output (JSON)


RELATIONSHIP MAPPING: Nested Entities → Nested DTOs

Order Entity
├─ customer: Customer entity
│   └─ mapper: CustomerMapper.entityToSummaryDto()
│      └─ CustomerSummaryDto (lightweight)
│
└─ products: List<Product> entities
   └─ mapper: ProductMapper.entityToResponseDto()
      └─ List<ProductResponseDto>

OrderResponseDto
├─ customer: CustomerSummaryDto
│   ├─ id
│   └─ name
│
└─ products: List<ProductResponseDto>
    ├─ id
    ├─ name
    └─ price
```

---

## 6. Exception Handling Flow

```
HTTP Request
    ↓
Controller / Service Method
    ↓
    ├─ Validation Error?
    │  └─ throw BadRequestException
    │
    ├─ Resource Not Found?
    │  └─ throw ResourceNotFoundException
    │
    ├─ Duplicate Resource?
    │  └─ throw DuplicateResourceException
    │
    ├─ Business Logic Error?
    │  └─ throw BusinessException
    │
    └─ Any Other Exception?
       └─ Propagate up
           ↓
        GlobalExceptionHandler
        (@ControllerAdvice)
        ├─ Catches Exception
        ├─ Formats Error Response
        ├─ Sets HTTP Status Code
        └─ Returns JSON Error


ErrorResponse Format:
{
  "timestamp": "2024-01-15T10:30:00",
  "status": 404,
  "message": "Customer not found with ID: 1",
  "path": "/api/v1/customers/1"
}
```

---

## 7. Complete Order Creation Flow

```
POST /api/v1/orders
{
  "customerId": 1,
  "productIds": [10, 20]
}
        ↓
    Controller
        ├─ Validates @Valid OrderRequestDto
        ├─ Calls orderService.createOrder(dto)
        ↓
    Service
        ├─ Validates customer exists
        │  └─ If not: throw ResourceNotFoundException
        ├─ Validates products exist (both 10 and 20)
        │  └─ If not: throw ResourceNotFoundException
        ├─ Validates productIds not empty
        │  └─ If empty: throw BadRequestException
        ├─ Calculates total:
        │  ├─ Product 10 price: 1000
        │  ├─ Product 20 price: 50
        │  └─ Total: 1050
        ├─ Creates Order entity:
        │  ├─ orderDate = LocalDateTime.now()
        │  ├─ totalAmount = 1050
        │  ├─ customer = Customer(id=1)
        │  └─ products = [Product(10), Product(20)]
        ├─ Calls repository.save(order)
        ↓
    Repository (JPA)
        ├─ Inserts into orders table
        ├─ Inserts into order_product join table (twice)
        └─ Returns saved Order with ID=100
        ↓
    Mapper
        ├─ Converts Order entity to OrderResponseDto
        ├─ Maps customer to CustomerSummaryDto
        └─ Maps products to ProductResponseDto list
        ↓
    Service returns OrderResponseDto
        ↓
    Controller
        ├─ Sets HTTP 201 Created
        └─ Returns JSON response
        ↓
{
  "id": 100,
  "orderDate": "2024-01-15T10:35:22",
  "totalAmount": 1050.00,
  "customer": {
    "id": 1,
    "name": "John Doe"
  },
  "products": [
    {"id": 10, "name": "Laptop", "price": 1000.00},
    {"id": 20, "name": "Mouse", "price": 50.00}
  ]
}
```

---

## 8. Validation Flow

```
Request DTO Validation:

CustomerRequestDto
├─ name
│  └─ @NotBlank → "Name is mandatory"
│
└─ email
   ├─ @NotBlank → "Email is mandatory"
   └─ @Email → "Invalid email format"

OrderRequestDto
├─ customerId
│  └─ @NotNull → "Customer ID is required"
│
└─ productIds
   └─ @NotNull → "Product IDs are required"


Service Layer Validation:

1. Email Uniqueness
   ├─ Check if email already exists in DB
   └─ If yes: throw DuplicateResourceException

2. Resource Existence
   ├─ Check if customer exists
   ├─ Check if products exist
   └─ If not: throw ResourceNotFoundException

3. Business Rules
   ├─ Orders must have products
   ├─ Orders cannot have 0 or negative amount
   └─ If violated: throw BadRequestException


Result:
✓ All validations passed → Process request
✗ Validation failed → Return error response (400/409/404)
```

---

## 9. Transaction Management

```
Service Method with @Transactional
        ↓
    Spring TransactionManager
        ├─ BEGIN TRANSACTION
        ├─ Execute method code
        │  ├─ Query database
        │  ├─ Insert/Update records
        │  └─ If error occurs:
        │     ├─ ROLLBACK all changes
        │     └─ Throw exception
        └─ If all succeeds:
           └─ COMMIT transaction


Read-Only Operations @Transactional(readOnly = true)
        ├─ Hint to database for optimization
        ├─ No INSERT/UPDATE/DELETE allowed
        └─ Better performance for queries


Nested Transactions:
Service1 @Transactional
    └─ Calls Service2 @Transactional
        ├─ By default: same transaction (PROPAGATION_REQUIRED)
        ├─ If Service2 fails: entire transaction rolled back
        └─ If Service1 succeeds: committed
```

---

## 10. Build & Deployment Process

```
Source Code (Java)
        ↓
Maven Compilation
    ├─ Compile Java → Bytecode
    ├─ Run MapStruct Processor
    │  └─ Generate Mapper Implementations
    ├─ Run Tests
    └─ Package WAR/JAR
        ↓
Spring Boot Application JAR
        ├─ Embedded Tomcat Server
        ├─ All dependencies included
        └─ Ready to deploy
        ↓
Runtime
    ├─ JVM loads JAR
    ├─ Spring Boot starts
    ├─ Initializes:
    │  ├─ DataSource (PostgreSQL)
    │  ├─ Hibernate (JPA)
    │  ├─ Controllers (REST)
    │  └─ Services
    └─ Listens on http://localhost:8080
        ↓
Ready to accept HTTP requests
```

---

This document provides comprehensive visual understanding of the system architecture, data flows, and component interactions.

