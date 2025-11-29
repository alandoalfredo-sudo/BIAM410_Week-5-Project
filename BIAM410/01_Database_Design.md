# Online Bookstore Database Design

## Scenario: Online Bookstore (Sales Analysis)

### Business Requirements
An online bookstore needs a database to track:
- Book inventory and details
- Customer information
- Sales transactions
- Order details
- Author information
- Publisher information

---

## Entities and Attributes

### 1. **Authors** Table
- AuthorID (Primary Key, AutoNumber)
- FirstName (Text, 50)
- LastName (Text, 50)
- Email (Text, 100)
- Bio (Memo)

### 2. **Publishers** Table
- PublisherID (Primary Key, AutoNumber)
- PublisherName (Text, 100)
- Address (Text, 200)
- Phone (Text, 20)
- Email (Text, 100)

### 3. **Books** Table
- BookID (Primary Key, AutoNumber)
- ISBN (Text, 20, Unique)
- Title (Text, 200)
- AuthorID (Foreign Key → Authors.AuthorID)
- PublisherID (Foreign Key → Publishers.PublisherID)
- PublicationDate (Date/Time)
- Price (Currency)
- Category (Text, 50)
- StockQuantity (Number)
- Description (Memo)

### 4. **Customers** Table
- CustomerID (Primary Key, AutoNumber)
- FirstName (Text, 50)
- LastName (Text, 50)
- Email (Text, 100, Unique)
- Phone (Text, 20)
- Address (Text, 200)
- City (Text, 50)
- State (Text, 2)
- ZipCode (Text, 10)
- RegistrationDate (Date/Time)

### 5. **Orders** Table
- OrderID (Primary Key, AutoNumber)
- CustomerID (Foreign Key → Customers.CustomerID)
- OrderDate (Date/Time)
- ShippingAddress (Text, 200)
- ShippingCity (Text, 50)
- ShippingState (Text, 2)
- ShippingZipCode (Text, 10)
- OrderStatus (Text, 20) - e.g., "Pending", "Shipped", "Delivered", "Cancelled"
- TotalAmount (Currency)

### 6. **OrderDetails** Table
- OrderDetailID (Primary Key, AutoNumber)
- OrderID (Foreign Key → Orders.OrderID)
- BookID (Foreign Key → Books.BookID)
- Quantity (Number)
- UnitPrice (Currency)
- Subtotal (Currency) - Calculated as Quantity × UnitPrice

---

## Entity-Relationship Diagram (Text Description)

```
Authors (1) ────────< (Many) Books
Publishers (1) ────< (Many) Books
Customers (1) ─────< (Many) Orders
Orders (1) ────────< (Many) OrderDetails
Books (1) ─────────< (Many) OrderDetails
```

### Relationship Details:
- **Authors to Books**: One-to-Many (One author can write many books)
- **Publishers to Books**: One-to-Many (One publisher publishes many books)
- **Customers to Orders**: One-to-Many (One customer can place many orders)
- **Orders to OrderDetails**: One-to-Many (One order contains many order details)
- **Books to OrderDetails**: One-to-Many (One book can appear in many order details)

---

## Database Design Principles Applied

1. **Normalization**: Tables are in 3NF (Third Normal Form)
   - No redundant data
   - Each attribute depends on the primary key
   - No transitive dependencies

2. **Primary Keys**: Every table has a unique identifier (AutoNumber in Access)

3. **Foreign Keys**: Relationships properly defined with referential integrity

4. **Data Types**: Appropriate data types chosen for each field

5. **Constraints**: 
   - ISBN must be unique
   - Email in Customers must be unique
   - Quantity and prices must be positive (business rule)

---

## Business Rules

1. A book must have one author and one publisher
2. An order must belong to one customer
3. An order must have at least one order detail (enforced at application level)
4. Order total is calculated from order details
5. Stock quantity cannot be negative

