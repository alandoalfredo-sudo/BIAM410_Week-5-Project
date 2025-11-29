-- Sample Data INSERT Statements for Online Bookstore Database
-- Insert at least 5-10 rows into each table

-- Insert Authors
INSERT INTO Authors (FirstName, LastName, Email, Bio) VALUES
('J.K.', 'Rowling', 'jkrowling@email.com', 'British author, best known for the Harry Potter series'),
('Stephen', 'King', 'sking@email.com', 'American author of horror, supernatural fiction, suspense, and fantasy novels'),
('Jane', 'Austen', 'jausten@email.com', 'English novelist known primarily for her six major novels'),
('George', 'Orwell', 'gorwell@email.com', 'English novelist, essayist, journalist and critic'),
('Agatha', 'Christie', 'achristie@email.com', 'English writer known for her detective novels'),
('Ernest', 'Hemingway', 'ehemingway@email.com', 'American novelist, short-story writer, and journalist'),
('Toni', 'Morrison', 'tmorrison@email.com', 'American novelist, essayist, editor, and professor'),
('Maya', 'Angelou', 'mangelou@email.com', 'American poet, memoirist, and civil rights activist'),
('Isaac', 'Asimov', 'iasimov@email.com', 'American writer and professor of biochemistry, known for science fiction'),
('Virginia', 'Woolf', 'vwoolf@email.com', 'English writer, considered one of the most important modernist authors');

-- Insert Publishers
INSERT INTO Publishers (PublisherName, Address, Phone, Email) VALUES
('Penguin Random House', '1745 Broadway, New York, NY 10019', '212-782-9000', 'info@penguinrandomhouse.com'),
('HarperCollins', '195 Broadway, New York, NY 10007', '212-207-7000', 'info@harpercollins.com'),
('Simon & Schuster', '1230 Avenue of the Americas, New York, NY 10020', '212-698-7000', 'info@simonandschuster.com'),
('Macmillan Publishers', '120 Broadway, New York, NY 10271', '646-307-5151', 'info@macmillan.com'),
('Hachette Book Group', '1290 Avenue of the Americas, New York, NY 10104', '212-364-1100', 'info@hachettebookgroup.com');

-- Insert Books
INSERT INTO Books (ISBN, Title, AuthorID, PublisherID, PublicationDate, Price, Category, StockQuantity, Description) VALUES
('978-0439708180', 'Harry Potter and the Sorcerer''s Stone', 1, 1, #1997-06-26#, 12.99, 'Fantasy', 50, 'The first book in the Harry Potter series'),
('978-0307277673', 'The Shining', 2, 2, #1977-01-28#, 9.99, 'Horror', 30, 'A horror novel about a writer who becomes caretaker of a haunted hotel'),
('978-0141439518', 'Pride and Prejudice', 3, 1, #1813-01-28#, 8.99, 'Classic', 40, 'A romantic novel of manners'),
('978-0452284234', '1984', 4, 3, #1949-06-08#, 10.99, 'Dystopian', 35, 'A dystopian social science fiction novel'),
('978-0062073488', 'Murder on the Orient Express', 5, 2, #1934-01-01#, 9.99, 'Mystery', 25, 'A detective novel featuring Hercule Poirot'),
('978-0684801469', 'The Old Man and the Sea', 6, 2, #1952-09-01#, 8.99, 'Fiction', 20, 'A short novel about an aging Cuban fisherman'),
('978-1400033416', 'Beloved', 7, 1, #1987-09-02#, 11.99, 'Fiction', 28, 'A novel about a former slave haunted by her past'),
('978-0345514400', 'I Know Why the Caged Bird Sings', 8, 4, #1969-01-01#, 10.99, 'Memoir', 22, 'The first of seven autobiographical works'),
('978-0553293357', 'Foundation', 9, 4, #1951-05-01#, 9.99, 'Science Fiction', 33, 'The first book in the Foundation series'),
('978-0156028196', 'Mrs. Dalloway', 10, 5, #1925-05-14#, 8.99, 'Modernist', 18, 'A modernist novel following a day in the life of Clarissa Dalloway');

-- Insert Customers
INSERT INTO Customers (FirstName, LastName, Email, Phone, Address, City, State, ZipCode, RegistrationDate) VALUES
('John', 'Smith', 'john.smith@email.com', '555-0101', '123 Main St', 'New York', 'NY', '10001', #2024-01-15#),
('Sarah', 'Johnson', 'sarah.j@email.com', '555-0102', '456 Oak Ave', 'Los Angeles', 'CA', '90001', #2024-02-20#),
('Michael', 'Brown', 'm.brown@email.com', '555-0103', '789 Pine Rd', 'Chicago', 'IL', '60601', #2024-01-10#),
('Emily', 'Davis', 'emily.davis@email.com', '555-0104', '321 Elm St', 'Houston', 'TX', '77001', #2024-03-05#),
('David', 'Wilson', 'd.wilson@email.com', '555-0105', '654 Maple Dr', 'Phoenix', 'AZ', '85001', #2024-02-14#),
('Jessica', 'Martinez', 'j.martinez@email.com', '555-0106', '987 Cedar Ln', 'Philadelphia', 'PA', '19101', #2024-01-28#),
('Robert', 'Anderson', 'r.anderson@email.com', '555-0107', '147 Birch Way', 'San Antonio', 'TX', '78201', #2024-03-12#),
('Amanda', 'Taylor', 'a.taylor@email.com', '555-0108', '258 Spruce Ct', 'San Diego', 'CA', '92101', #2024-02-08#),
('James', 'Thomas', 'j.thomas@email.com', '555-0109', '369 Willow St', 'Dallas', 'TX', '75201', #2024-01-22#),
('Lisa', 'Jackson', 'l.jackson@email.com', '555-0110', '741 Ash Blvd', 'San Jose', 'CA', '95101', #2024-03-18#);

-- Insert Orders
INSERT INTO Orders (CustomerID, OrderDate, ShippingAddress, ShippingCity, ShippingState, ShippingZipCode, OrderStatus, TotalAmount) VALUES
(1, #2024-03-01#, '123 Main St', 'New York', 'NY', '10001', 'Delivered', 22.98),
(2, #2024-03-05#, '456 Oak Ave', 'Los Angeles', 'CA', '90001', 'Shipped', 19.98),
(3, #2024-03-10#, '789 Pine Rd', 'Chicago', 'IL', '60601', 'Pending', 18.98),
(4, #2024-03-12#, '321 Elm St', 'Houston', 'TX', '77001', 'Shipped', 29.97),
(5, #2024-03-15#, '654 Maple Dr', 'Phoenix', 'AZ', '85001', 'Delivered', 10.99),
(6, #2024-03-18#, '987 Cedar Ln', 'Philadelphia', 'PA', '19101', 'Pending', 20.98),
(7, #2024-03-20#, '147 Birch Way', 'San Antonio', 'TX', '78201', 'Shipped', 9.99),
(8, #2024-03-22#, '258 Spruce Ct', 'San Diego', 'CA', '92101', 'Delivered', 30.97),
(1, #2024-03-25#, '123 Main St', 'New York', 'NY', '10001', 'Pending', 11.99),
(3, #2024-03-28#, '789 Pine Rd', 'Chicago', 'IL', '60601', 'Shipped', 19.98);

-- Insert OrderDetails
INSERT INTO OrderDetails (OrderID, BookID, Quantity, UnitPrice, Subtotal) VALUES
(1, 1, 1, 12.99, 12.99),
(1, 3, 1, 8.99, 8.99),
(2, 2, 1, 9.99, 9.99),
(2, 5, 1, 9.99, 9.99),
(3, 4, 1, 10.99, 10.99),
(3, 6, 1, 8.99, 8.99),
(4, 1, 2, 12.99, 25.98),
(4, 7, 1, 11.99, 11.99),
(5, 4, 1, 10.99, 10.99),
(6, 2, 1, 9.99, 9.99),
(6, 8, 1, 10.99, 10.99),
(7, 5, 1, 9.99, 9.99),
(8, 1, 1, 12.99, 12.99),
(8, 3, 1, 8.99, 8.99),
(8, 9, 1, 9.99, 9.99),
(9, 7, 1, 11.99, 11.99),
(10, 2, 1, 9.99, 9.99),
(10, 6, 1, 8.99, 8.99),
(10, 10, 1, 8.99, 8.99);

