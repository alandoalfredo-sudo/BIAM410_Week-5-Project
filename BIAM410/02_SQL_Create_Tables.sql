-- SQL Script to Create Online Bookstore Database Tables
-- Compatible with Microsoft Access SQL

-- Create Authors Table
CREATE TABLE Authors (
    AuthorID AUTOINCREMENT PRIMARY KEY,
    FirstName TEXT(50) NOT NULL,
    LastName TEXT(50) NOT NULL,
    Email TEXT(100),
    Bio MEMO
);

-- Create Publishers Table
CREATE TABLE Publishers (
    PublisherID AUTOINCREMENT PRIMARY KEY,
    PublisherName TEXT(100) NOT NULL,
    Address TEXT(200),
    Phone TEXT(20),
    Email TEXT(100)
);

-- Create Books Table
CREATE TABLE Books (
    BookID AUTOINCREMENT PRIMARY KEY,
    ISBN TEXT(20) NOT NULL UNIQUE,
    Title TEXT(200) NOT NULL,
    AuthorID LONG NOT NULL,
    PublisherID LONG NOT NULL,
    PublicationDate DATETIME,
    Price CURRENCY NOT NULL,
    Category TEXT(50),
    StockQuantity LONG NOT NULL DEFAULT 0,
    Description MEMO,
    CONSTRAINT FK_Books_Author FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID),
    CONSTRAINT FK_Books_Publisher FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID)
);

-- Create Customers Table
CREATE TABLE Customers (
    CustomerID AUTOINCREMENT PRIMARY KEY,
    FirstName TEXT(50) NOT NULL,
    LastName TEXT(50) NOT NULL,
    Email TEXT(100) NOT NULL UNIQUE,
    Phone TEXT(20),
    Address TEXT(200),
    City TEXT(50),
    State TEXT(2),
    ZipCode TEXT(10),
    RegistrationDate DATETIME DEFAULT NOW()
);

-- Create Orders Table
CREATE TABLE Orders (
    OrderID AUTOINCREMENT PRIMARY KEY,
    CustomerID LONG NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT NOW(),
    ShippingAddress TEXT(200) NOT NULL,
    ShippingCity TEXT(50) NOT NULL,
    ShippingState TEXT(2) NOT NULL,
    ShippingZipCode TEXT(10) NOT NULL,
    OrderStatus TEXT(20) NOT NULL DEFAULT 'Pending',
    TotalAmount CURRENCY NOT NULL DEFAULT 0,
    CONSTRAINT FK_Orders_Customer FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- Create OrderDetails Table
CREATE TABLE OrderDetails (
    OrderDetailID AUTOINCREMENT PRIMARY KEY,
    OrderID LONG NOT NULL,
    BookID LONG NOT NULL,
    Quantity LONG NOT NULL,
    UnitPrice CURRENCY NOT NULL,
    Subtotal CURRENCY NOT NULL,
    CONSTRAINT FK_OrderDetails_Order FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    CONSTRAINT FK_OrderDetails_Book FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Create Indexes for Better Performance
CREATE INDEX idx_Books_AuthorID ON Books(AuthorID);
CREATE INDEX idx_Books_PublisherID ON Books(PublisherID);
CREATE INDEX idx_Books_Category ON Books(Category);
CREATE INDEX idx_Orders_CustomerID ON Orders(CustomerID);
CREATE INDEX idx_Orders_OrderDate ON Orders(OrderDate);
CREATE INDEX idx_OrderDetails_OrderID ON OrderDetails(OrderID);
CREATE INDEX idx_OrderDetails_BookID ON OrderDetails(BookID);

