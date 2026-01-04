# Database Schema - Tartaleta Bakery MVP

## Entity Relationship Diagram

```mermaid
erDiagram
    users {
        uuid id PK
        string email UK "unique"
        string password_hash
        enum role "owner, staff"
        datetime inserted_at
        datetime updated_at
    }

    products {
        uuid id PK
        string name
        text description "nullable"
        decimal base_price
        boolean active
        datetime inserted_at
        datetime updated_at
    }

    orders {
        uuid id PK
        string customer_name
        string customer_phone
        date delivery_date
        time delivery_time
        enum status "received, in_production, ready, delivered, cancelled"
        text notes "nullable"
        datetime inserted_at
        datetime updated_at
    }

    order_items {
        uuid id PK
        uuid order_id FK
        uuid product_id FK
        integer quantity
        decimal unit_price "price snapshot"
        datetime inserted_at
    }

    production_days {
        uuid id PK
        date date UK "unique"
        datetime inserted_at
    }

    orders ||--o{ order_items : "has many"
    products ||--o{ order_items : "referenced in"
```

## Bounded Contexts

### 1. Accounts
- **Module**: `Tartaleta.Accounts`
- **Schemas**: `User`
- **Purpose**: System user management

### 2. Catalog
- **Module**: `Tartaleta.Catalog`
- **Schemas**: `Product`
- **Purpose**: Bakery product management

### 3. Orders (Core Domain)
- **Module**: `Tartaleta.Orders`
- **Schemas**: `Order`, `OrderItem`
- **Purpose**: Customer order management and lifecycle

### 4. Production
- **Module**: `Tartaleta.Production`
- **Schemas**: `ProductionDay`
- **Purpose**: Daily production planning

## Enums

### User Roles
```elixir
[:owner, :staff]
```

### Order Status
```elixir
[:received, :in_production, :ready, :delivered, :cancelled]
```

## Key Relationships

1. **Orders → Order Items** (1:N)
   - One order can have multiple items
   - Cascade delete: when order is deleted, items are deleted

2. **Products → Order Items** (1:N)
   - One product can appear in multiple order items
   - `unit_price` stores a snapshot at order time

3. **Production Days** (Standalone)
   - No direct FK relationships
   - Logically linked to orders via `delivery_date`

## Data Integrity Rules

- All IDs are UUIDs
- `users.email` must be unique
- `production_days.date` must be unique
- `order_items.unit_price` captures price at order time (immutable)
- All tables use `inserted_at` and `updated_at` (except `order_items` only has `inserted_at`)

## Notes

- **Code Language**: English (all modules, schemas, fields)
- **UI Language**: Spanish (optional)
- **Database**: PostgreSQL
- **ORM**: Ecto
