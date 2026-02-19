# Bookstore Relational Database Design

## 📌 Project Overview
This project presents the design and implementation of a relational database system for managing a bookstore platform.  
The system supports customers, bookstore managers, employees, publishers, subscriptions, orders, notifications, and discount management.

The goal of this project was to design a fully normalized relational schema and implement complex SQL queries.

---

## 🧠 System Features

- Customer registration and role-based access
- Free and Premium subscription management
- Bookstore and employee management
- Book inventory tracking (physical, digital, audio)
- Online reservation system (for premium users)
- Order and purchase management
- Notification system
- Discount code management
- Access control based on subscription type

---

## 🗂️ Database Design

The database includes entities such as:

- Customer
- Subscription
- Shop
- Employee
- BookStoreManager
- Book
- Accessory
- Order
- Notification
- DiscountCode

The schema was designed using ER modeling and normalized up to 3NF to ensure data consistency and integrity.

---

## 📊 ER Diagram

The ERD of the system is available in the repository as: ER Diagram.jpg


---
## 🔗 Relationship Modeling

The system includes multiple types of relationships:

- One-to-Many:
  - One Shop → Many Employees
  - One Manager → Many Shops
  - One Customer → Many Orders

- Many-to-Many:
  - Customers ↔ Books (via Purchase/Reservation tables)
  - Managers ↔ Notifications
  - Customers ↔ Discount Codes

Foreign key constraints were used to maintain referential integrity.

---

## 🛠️ SQL Implementation

The project includes:

- Table creation scripts (Primary Keys, Foreign Keys, Constraints)
- Relationship modeling (One-to-Many, Many-to-Many)
- Complex JOIN queries
- Aggregation queries (COUNT, SUM)
- Grouping and filtering with HAVING
- Business requirement-based analytical queries

Examples of implemented queries:

- Customers who purchased at least one printed book
- Managers managing more than one bookstore
- Total accessories purchased per customer
- Orders with payment method and shipping status
- Notifications sent by managers to customers
- Discount codes sorted by highest percentage

---


## 🎯 Technical Highlights

- Relational database modeling
- Constraint-based schema design
- Complex SQL joins and aggregations
- Business logic mapping to database structure
- Real-world bookstore scenario simulation

---

## 📌 Author

Setayesh Baghaee  
Computer Engineering Student  
