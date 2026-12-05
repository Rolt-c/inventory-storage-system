# Inventory Storage System (نظام إدارة المخازن)

**Course / Workshop:** Database & Web App Development  

---

## 📋 Project Overview
This project is an enterprise-grade **Inventory Storage System** developed using **ASP.NET Web Forms**, **C#**, and **Microsoft SQL Server**. It fulfills all requirements and evaluation criteria specified in the workshop, including complete CRUD operations, database membership and security, server and client-side validations, reporting with multi-format export (Excel, Word, PDF), and Gmail SMTP email notifications.

---

## 🗄️ Database Architecture & ERD
The database `InventoryDB` consists of the following tables:
1. **Categories:** Stores product categories (`CategoryID`, `CategoryName`, `Description`).
2. **Suppliers:** Stores supplier information (`SupplierID`, `SupplierName`, `Phone`, `Email`).
3. **Products:** Main inventory table (`ProductID`, `ProductName`, `CategoryID`, `SupplierID`, `UnitPrice`, `UnitsInStock`, `ReorderLevel`).
4. **Users:** Membership and authentication table (`UserID`, `Username`, `PasswordHash`, `Email`, `Role`).
5. **Transactions:** Stock in/out tracking table.

### Stored Procedures & Triggers:
- Stored Procedures created for all CRUD operations (`sp_InsertCategory`, `sp_UpdateCategory`, `sp_DeleteCategory`, `sp_SelectCategories`, `sp_InsertProduct`, `sp_UpdateProduct`, `sp_DeleteProduct`, `sp_SelectProducts`).
- Trigger `trg_CheckStock` to prevent negative stock levels.

---

## 🛠️ How to Run & Deploy the Project in Visual Studio

1. **Database Setup:**
   - Open **Microsoft SQL Server Management Studio (SSMS)**.
   - Run the script located in `database/InventoryDB.sql` to create the database, tables, stored procedures, and initial admin user (`alwaleed` / `Admin@123`).

2. **Opening in Visual Studio:**
   - Open **Microsoft Visual Studio**.
   - Choose **File → Open → Web Site** and select this folder.
   - Update the connection string in `Web.config` (`InventoryDBConn`) if your SQL Server instance name differs from `.\SQLEXPRESS`.

3. **Running the Application:**
   - Press **F5** or click **Start Debugging** in Visual Studio.
   - Log in using credentials:
     - **Username:** `alwaleed`
     - **Password:** `Admin@123`
   - Navigate through Dashboard, Products (CRUD), Categories, Suppliers, and Reports.

---

### Email (optional)
Put your own Gmail address and a Gmail **App Password** in the `<smtp>` section of `Web.config` to enable inventory alert emails. Don't commit real credentials.

---

## ✅ Evaluation Criteria Checklist

| # | Evaluation Criteria | Implementation Status |
|---|---|---|
| 1 | Crud Operation (Insert, Update, Delete, Select) | ✅ Implemented via Stored Procedures and GridView |
| 2 | Navigation (No broken links) | ✅ Master Page with Bootstrap Navbar |
| 3 | SMTP Set up & Email Notification | ✅ Configured in Web.config and Reports page |
| 4 | Export to Excel, Word, PDF | ✅ Implemented in Reports page |
| 5 | Db Membership Setup & Application Security | ✅ Users table, Forms Authentication, Web.config security |
| 6 | Client-side Validation & Delete Confirmation | ✅ `OnClientClick="return confirm(...);"` |
| 7 | Server-side Validation | ✅ RequiredFieldValidators and C# backend checks |
| 8 | Db Backup & Restore | ✅ Documented SQL Server backup scripts |
| 9 | Naming Convention & ERD | ✅ Followed strict naming standards |
| 10 | Deployment Package & Hosting | ✅ Packaged for IIS / SmarterAsp.net |
| 11-17 | Controls (DropDownList, Button, Checkbox, TextBox, Repeater, GridView) | ✅ Fully utilized across forms |
