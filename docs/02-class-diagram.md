# Class Diagram --- Simple Store

Class diagram menggambarkan struktur class dalam aplikasi.

```plantuml
@startuml
skinparam linetype ortho

class Customer {
  - id : int
  - name : string
  - email : string
  - phone : string
}

class Product {
  - id : int
  - name : string
  - price : float
}

class Order {
  - id : int
  - orderDate : date
}

class OrderItem {
  - quantity : int
}

Customer "1" --> "many" Order
Order "1" --> "many" OrderItem
Product "1" --> "many" OrderItem
@enduml
```

## Penjelasan

Customer menyimpan data pelanggan.

Product menyimpan informasi produk.

Order merepresentasikan transaksi pemesanan.

OrderItem menyimpan detail produk dalam sebuah order.
