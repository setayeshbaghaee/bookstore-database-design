# Bookstore Relational Database Design

## 📌 Project Overview

This project is a relational database design for a bookstore management platform.
The main objective was to translate real-world business requirements into a well-structured relational schema and implement advanced SQL queries on top of it.

The system models customers, bookstore managers, employees, subscriptions, books (physical, digital, and audio), orders, notifications, and discount codes.

The database was designed and normalized up to Third Normal Form (3NF) to ensure data consistency, eliminate redundancy, and maintain integrity across relationships.

## System Features

The platform supports:

Customer registration and role-based access

Free and Premium subscription handling

Bookstore and employee management

Inventory tracking for physical, digital, and audio books

Online book reservation (Premium users only)

Order and purchase management

Notification system between managers and customers

Discount code assignment and validation

Access control based on subscription type

## Database Design Approach

The core entities of the system include:

Customer

Subscription

Shop

Employee

BookStoreManager

Book

Accessory

Order

Notification

DiscountCode

During the design process, I focused on:

Clear separation of responsibilities between entities

Avoiding redundancy

Maintaining scalability for future feature extensions

The schema was first modeled using an ER diagram and then transformed into relational tables with appropriate primary and foreign key constraints.

## ER Diagram

The ER diagram is available in the repository as:

ER Diagram.jpg

It illustrates entity relationships, cardinalities, and key constraints used in the final schema.

##  Relationship Modeling

The system includes both One-to-Many and Many-to-Many relationships.

One-to-Many Examples

One Shop → Many Employees

One Manager → Many Shops

One Customer → Many Orders

Many-to-Many Examples

Customers ↔ Books (handled through Purchase and Reservation tables)

Managers ↔ Notifications

Customers ↔ Discount Codes

All Many-to-Many relationships were resolved using junction tables to maintain normalization and relational integrity.

## SQL Implementation

The implementation includes:

Table creation scripts with Primary Keys and Foreign Keys

Proper constraint definitions

Complex JOIN queries

Aggregation queries using COUNT and SUM

Filtering with GROUP BY and HAVING

Business-driven analytical queries

Sample Queries Implemented

Customers who purchased at least one printed book

Managers who manage more than one bookstore

Total accessories purchased per customer

Orders with payment method and shipping status

Notifications sent by managers to customers

Discount codes sorted by highest percentage

These queries were designed to simulate real reporting requirements in a bookstore system.

## Challenges & Design Decisions
1️⃣ Modeling Roles and Responsibilities

At first, I considered merging all roles into a single "User" table.
However, this approach complicated permission handling and introduced nullable fields.

Instead, I separated Customer, Employee, and Manager into distinct entities and connected them through clear foreign key relationships.
This improved clarity and made the schema easier to maintain.

2️⃣ Subscription-Based Access Control

Implementing Free and Premium subscriptions required mapping business rules into relational logic.

Certain actions (such as reserving books or accessing audio books) are restricted to Premium users.
To handle this cleanly without breaking normalization, I introduced a dedicated Subscription entity linked to Customer.

3️⃣ Handling Multiple Many-to-Many Relationships

The system includes several Many-to-Many relationships.
Designing proper junction tables was essential to:

Avoid redundancy

Maintain data consistency

Support future extensibility

4️⃣ Supporting Analytical Queries

One important goal was ensuring the schema supports complex aggregation queries efficiently.

While designing tables, I carefully structured relationships to allow:

COUNT-based filtering

SUM aggregations

GROUP BY with HAVING clauses

This made analytical reporting straightforward and aligned with real-world use cases.

5️⃣ Maintaining Data Integrity

Special attention was given to foreign key structuring to prevent orphan records in:

Orders

Employees

Shops

Notifications

Primary and foreign key constraints were consistently applied to ensure referential integrity across the system.

## What I Learned

Through this project, I improved my ability to:

Translate business requirements into relational schemas

Design ER diagrams and normalize databases up to 3NF

Resolve complex relationships (especially Many-to-Many)

Write advanced SQL queries using JOIN, GROUP BY, HAVING, COUNT, and SUM

Think in terms of system-level data architecture rather than isolated tables

## 📌 Author

Setayesh Baghaee
Computer Engineering Student
