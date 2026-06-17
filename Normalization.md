# Database Normalization

## Introduction
Normalization is the process of organizing data
to reduce redundancy and improve data integrity.

---


## Benefits of Normalization

- Reduces duplicate data
- Improves data consistency
- Prevents update and delete anomalies
- Improves database efficiency
- Makes maintenance easier

---

# First Normal Form (1NF)

- All columns contain atomic values
- No repeating groups
- Each row is unique

Example:
Customer details stored in separate rows.

---

# Second Normal Form (2NF)

- Database is already in 1NF
- No partial dependency
- Product details separated from order details

Example:
Products and Orders are stored in separate tables.

---

# Third Normal Form (3NF)

- Database is already in 2NF
- No transitive dependency
- Customer, Payments, and Employees separated

Example:
Customer payment information stored separately.

---

# Conclusion

The classicmodels database follows 3NF normalization
which improves scalability and reduces redundancy.