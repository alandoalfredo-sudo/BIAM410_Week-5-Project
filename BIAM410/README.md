# Online Bookstore Database Design Project
## BIAM410 - AI-Assisted Database Design Assignment

This project contains a complete database design for an online bookstore, created with AI assistance and implemented in Microsoft Access.

---

## Project Structure

### Documentation Files
- **01_Database_Design.md** - Complete database schema design, entities, attributes, and ER diagram
- **02_SQL_Create_Tables.sql** - SQL script to create all database tables
- **03_Sample_Data.sql** - Sample INSERT statements to populate tables
- **04_BI_Analysis_Queries.sql** - Business intelligence queries for sales analysis
- **05_AI_Conversation_Documentation.md** - Complete documentation of AI prompts and responses
- **06_Reflection_Report_Template.md** - Template for the reflection report

---

## Database Schema

### Tables
1. **Authors** - Author information (10 sample records)
2. **Publishers** - Publisher details (5 sample records)
3. **Books** - Book inventory and details (10 sample records)
4. **Customers** - Customer information (10 sample records)
5. **Orders** - Sales transactions (10 sample records)
6. **OrderDetails** - Individual items in each order (18 sample records)

### Relationships
- Authors (1) → (Many) Books
- Publishers (1) → (Many) Books
- Customers (1) → (Many) Orders
- Orders (1) → (Many) OrderDetails
- Books (1) → (Many) OrderDetails

---

## Implementation Steps

### 1. Create Database in Microsoft Access
1. Open Microsoft Access
2. Create a new blank database
3. Save as "Bookstore_Database.accdb"

### 2. Create Tables
1. Go to "Create" → "Query Design"
2. Close the "Show Table" dialog
3. Click "SQL View" in the ribbon
4. Copy and paste SQL from `02_SQL_Create_Tables.sql`
5. Execute each CREATE TABLE statement separately
6. Verify tables appear in the Navigation Pane

### 3. Populate Sample Data
1. Open each table in Datasheet View
2. Manually enter data OR
3. Use SQL INSERT statements from `03_Sample_Data.sql` in Query Design → SQL View

### 4. Test Relationships
1. Go to "Database Tools" → "Relationships"
2. Add all tables
3. Verify foreign key relationships are displayed correctly

### 5. Run BI Queries
1. Create new queries using SQL View
2. Copy queries from `04_BI_Analysis_Queries.sql`
3. Execute and review results

---

## Key Features

### Database Design Principles
- ✅ Normalized to 3NF (Third Normal Form)
- ✅ Proper primary and foreign keys
- ✅ Referential integrity enforced
- ✅ Appropriate data types
- ✅ Indexes on foreign keys for performance

### Business Intelligence Queries
1. Total Revenue by Month
2. Top Selling Books
3. Revenue by Category
4. Top Customers by Purchase Value
5. Sales by Author
6. Monthly Sales Trends
7. Low Stock Inventory Alerts
8. Customer Segmentation
9. Books Never Sold
10. Daily Sales Summary

---

## Notes for Microsoft Access

### SQL Syntax Differences
- Use `AUTOINCREMENT` instead of `AUTO_INCREMENT`
- Use `#date#` format for date literals
- Use `&` for string concatenation
- Some window functions (like `LAG()`) may not be available in older versions

### Importing SQL
- Access may require executing CREATE TABLE statements one at a time
- Foreign key constraints may need to be created after all tables exist
- Some complex queries may need to be adjusted for Access SQL limitations

---

## Assignment Deliverables Checklist

- [x] Database schema design (entities, attributes, relationships)
- [x] ER diagram documentation
- [x] SQL CREATE TABLE statements
- [x] Sample data INSERT statements (at least 2 tables with 5-10 rows)
- [x] Example BI analysis queries
- [x] AI conversation documentation
- [ ] Screenshots of AI conversation (to be added)
- [ ] Screenshots of Access database (to be added)
- [ ] Reflection report (template provided)

---

## Next Steps

1. **Implement in Access**: Follow the implementation steps above
2. **Take Screenshots**: 
   - AI conversation interface
   - Database tables in Access
   - Query results
   - Relationships diagram
3. **Complete Reflection Report**: Use the template in `06_Reflection_Report_Template.md`
4. **Test Everything**: Verify all queries work correctly
5. **Submit**: Include all documentation, screenshots, and the Access database file

---

## Contact & Support

For questions about this database design, refer to:
- Database design documentation: `01_Database_Design.md`
- AI conversation log: `05_AI_Conversation_Documentation.md`

---

**Project Created:** [Date]  
**Last Updated:** [Date]  
**Database Version:** 1.0

# BIAM410_Week-5-Project
