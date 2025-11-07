# 🏦 Online Banking Management System (SQL Server Project)

### 📘 Overview
This project simulates an online banking environment using Microsoft SQL Server Management Studio (SSMS).  
It demonstrates how to design and implement a secure banking database entirely in SQL — including customer management, fund transfers, and audit logs.

---

### ⚙️ Features
- Customer and Account creation  
- Fund transfer using stored procedure (`TransferMoney`)  
- Automatic logging using SQL Trigger (`trg_Transaction_Audit`)  
- Transaction and Audit reports  
- Data integrity checks using constraints and transactions  

---

### 🧱 Database Design
**Tables:**
1. Customers  
2. Accounts  
3. Transactions  
4. AuditLog  

**Relationships:**
- One Customer → Many Accounts  
- Each Transaction links two Accounts (from/to)  
- AuditLog records all debit/credit actions via trigger  

---

### 💾 How to Run
1. Open SQL Server Management Studio (SSMS)
2. Create a new query
3. Copy & execute scripts in this order:
   - `01_create_database.sql`
   - `02_create_tables.sql`
   - `03_insert_data.sql`
   - `04_stored_procedure.sql`
   - `05_trigger.sql`
   - `06_reports.sql`

---

### 📊 Example Reports
- List all customers and balances  
- Transaction history  
- Monthly transaction summary  
- Top 5 transactions by amount  
- Customer-wise total sent & received  

---

### 🧠 Concepts Covered
- Primary/Foreign Keys  
- Constraints  
- Transactions  
- Stored Procedures  
- Triggers  
- Aggregations & Reporting  

---

### 👩‍💻 Author
N.Pushpa latha 
Built for learning and demonstration of SQL skills.
