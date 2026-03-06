# Database Diagram --- Simple Store

Database yang digunakan pada sistem ini adalah **simple_store**.

## Entity Relationship Diagram

```plantuml
@startuml
hide circle
skinparam linetype ortho

entity "customers" as customers {
  * id : int <<PK>>
  * name : varchar
  * email : varchar
  phone : varchar
}

entity "products" as products {
  * id : int <<PK>>
  * name : varchar
  * price : decimal
}

entity "orders" as orders {
  * id : int <<PK>>
  * customer_id : int <<FK>>
  * order_date : date
}

entity "order_items" as order_items {
  * id : int <<PK>>
  * order_id : int <<FK>>
  * product_id : int <<FK>>
  * quantity : int
}

customers ||--o{ orders : places
orders ||--o{ order_items : contains
products ||--o{ order_items : included
@enduml
```

## Penjelasan

### Customers

Menyimpan data pelanggan.

### Products

Menyimpan daftar produk yang dijual.

### Orders

Menyimpan transaksi pesanan dari customer.

### Order Items

Menyimpan detail produk pada setiap pesanan.
