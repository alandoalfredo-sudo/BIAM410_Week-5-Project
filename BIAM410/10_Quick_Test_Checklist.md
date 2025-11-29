# Quick Test Checklist
## Fast Validation for Online Bookstore Database

Use this checklist when testing your database in Microsoft Access.

---

## Pre-Implementation Checks ✅

- [ ] All SQL files are present
- [ ] Microsoft Access is installed and ready
- [ ] You have a backup location for the database

---

## Step 1: Create Database ✅

- [ ] Open Microsoft Access
- [ ] Create new blank database
- [ ] Save as "Bookstore_Database.accdb"
- [ ] Database created successfully

---

## Step 2: Create Tables ✅

- [ ] Open Query Design → SQL View
- [ ] Copy and paste CREATE TABLE statements from `02_SQL_Create_Tables.sql`
- [ ] Execute each CREATE TABLE statement
- [ ] Verify all 6 tables appear in Navigation Pane:
  - [ ] Authors
  - [ ] Publishers
  - [ ] Books
  - [ ] Customers
  - [ ] Orders
  - [ ] OrderDetails

**If errors occur:**
- Check for syntax errors
- Ensure tables are created in order (Authors and Publishers before Books)
- Verify Access version compatibility

---

## Step 3: Verify Table Structure ✅

- [ ] Open each table in Design View
- [ ] Verify primary keys are set (AutoNumber)
- [ ] Verify data types are correct
- [ ] Check Relationships window (Database Tools → Relationships)
- [ ] Verify foreign key relationships are shown

---

## Step 4: Insert Sample Data ✅

- [ ] Open Query Design → SQL View
- [ ] Copy INSERT statements from `03_Sample_Data.sql`
- [ ] Execute INSERT statements in order:
  - [ ] Authors (10 records)
  - [ ] Publishers (5 records)
  - [ ] Books (10 records)
  - [ ] Customers (10 records)
  - [ ] Orders (10 records)
  - [ ] OrderDetails (18 records)

**Verify record counts:**
- [ ] Authors: 10 records
- [ ] Publishers: 5 records
- [ ] Books: 10 records
- [ ] Customers: 10 records
- [ ] Orders: 10 records
- [ ] OrderDetails: 18 records

---

## Step 5: Test Relationships ✅

- [ ] Open Relationships window
- [ ] Verify all relationships are displayed
- [ ] Test referential integrity:
  - [ ] Try to delete an Author with books (should fail or cascade)
  - [ ] Try to delete a Customer with orders (should fail or cascade)
- [ ] Verify one-to-many relationships are correct

---

## Step 6: Run Test Suite ✅

- [ ] Open `07_Test_Suite.sql`
- [ ] Run each test section:
  - [ ] Test 1: Table Structure (all should return counts)
  - [ ] Test 2: Primary Keys (should return 0 rows for duplicates)
  - [ ] Test 3: Unique Constraints (should return 0 rows)
  - [ ] Test 4: Foreign Keys (should return 0 rows)
  - [ ] Test 5: Business Rules (should return 0 rows)
  - [ ] Test 6: Data Completeness (should return 0 rows)
  - [ ] Test 7: Relationships (verify results)
  - [ ] Test 8: Sample Data (verify counts)
  - [ ] Test 9: Query Functionality (should return results)
  - [ ] Test 10: Performance (verify indexes)

**Expected Results:**
- Most tests should return 0 rows (indicating no problems)
- Test 8 should show correct record counts
- Test 9 should return query results

---

## Step 7: Test BI Queries ✅

Test each query from `04_BI_Analysis_Queries.sql`:

- [ ] Query 1: Total Revenue by Month - **Should work**
- [ ] Query 2: Top Selling Books - **Should work**
- [ ] Query 3: Revenue by Category - **Should work**
- [ ] Query 4: Top Customers - **Should work**
- [ ] Query 5: Sales by Author - **Should work**
- [ ] Query 6: Monthly Sales Trend - **May need alternative** (use `04_BI_Analysis_Queries_Access_Compatible.sql`)
- [ ] Query 7: Low Stock Alert - **Should work**
- [ ] Query 8: Customer Segmentation - **May need alternative** (use `04_BI_Analysis_Queries_Access_Compatible.sql`)
- [ ] Query 9: Books Never Sold - **Should work**
- [ ] Query 10: Daily Sales Summary - **Should work**

**If queries fail:**
- Check error messages
- Use alternative queries from `04_BI_Analysis_Queries_Access_Compatible.sql`
- Verify data is properly loaded

---

## Step 8: Data Validation ✅

- [ ] Verify no negative values:
  - [ ] Stock quantities are all >= 0
  - [ ] Prices are all > 0
  - [ ] Order amounts are all > 0

- [ ] Verify calculations:
  - [ ] OrderDetail.Subtotal = Quantity × UnitPrice
  - [ ] Order.TotalAmount matches sum of OrderDetails

- [ ] Verify relationships:
  - [ ] All books have valid authors
  - [ ] All books have valid publishers
  - [ ] All orders have valid customers
  - [ ] All order details have valid orders and books

---

## Step 9: Documentation ✅

- [ ] Take screenshots:
  - [ ] Database tables in Navigation Pane
  - [ ] Relationships diagram
  - [ ] Sample query results
  - [ ] Table design views

- [ ] Complete test results:
  - [ ] Fill in `08_Test_Results_Report.md`
  - [ ] Document any issues found
  - [ ] Note which queries worked/didn't work

---

## Step 10: Final Checks ✅

- [ ] All tables created successfully
- [ ] All sample data loaded
- [ ] All relationships working
- [ ] At least 8 out of 10 BI queries working
- [ ] Test suite passes
- [ ] Screenshots taken
- [ ] Documentation complete

---

## Common Issues and Solutions

### Issue: "Syntax error in CREATE TABLE"
**Solution:** 
- Check for typos
- Ensure AUTOINCREMENT (not AUTO_INCREMENT)
- Verify data types are Access-compatible

### Issue: "Cannot add or change record because related record required"
**Solution:**
- Insert data in correct order (Authors/Publishers before Books)
- Ensure foreign key values exist before referencing them

### Issue: "Query too complex"
**Solution:**
- Break complex queries into smaller parts
- Use subqueries instead of nested aggregations
- Check Access version compatibility

### Issue: "LAG function not recognized"
**Solution:**
- Use alternative query from `04_BI_Analysis_Queries_Access_Compatible.sql`
- Or upgrade to Access 2016 or later

---

## Success Criteria ✅

Your database is ready when:
- ✅ All 6 tables exist and are populated
- ✅ All relationships are properly defined
- ✅ At least 8 out of 10 BI queries work
- ✅ Test suite shows no critical errors
- ✅ Sample data meets requirements (2+ tables, 5-10 rows each)

---

## Test Results Summary

**Date Tested:** _______________

**Tables Created:** ___ / 6  
**Sample Data Loaded:** ___ / 6 tables  
**Relationships Working:** Yes / No  
**BI Queries Working:** ___ / 10  
**Test Suite Passed:** Yes / No  

**Overall Status:** ✅ PASS / ⚠️ NEEDS FIXES / ❌ FAIL

**Notes:**
_________________________________________________
_________________________________________________
_________________________________________________

---

**Ready for Submission:** Yes / No

