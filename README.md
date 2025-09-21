# Totototo Daycare Database

## 📌 Overview

This project is a **MySQL database** for managing daycare operations. It is designed to track children, their parents, emergency contacts, staff, attendance, activities, meals, progress reports, and supplies.

The goal of the database is to provide a structured way to manage daily daycare information, ensure safety, and support reporting.

---

## 🛠️ Features

* **Children Management** – Store child details, favorite toys, and allergies.
* **Emergency Contacts** – One-to-one relationship with each child for safety.
* **Parents/Guardians** – Store parent information and link to children (many-to-many).
* **Activities** – Track activities and participation by children.
* **Attendance** – Record check-in/check-out times for children.
* **Meals** – Store meals served and track how children ate them.
* **Progress Reports** – Document developmental milestones and growth.
* **Staff** – Manage staff members and their roles.
* **Supplies** – Track inventory with categories and restocking needs.

---

## 🏗️ Database Structure

Main tables include:

* `children`
* `emergency_contacts`
* `parents`
* `child_parents`
* `activities`
* `activity_participation`
* `attendance`
* `meals`
* `meal_consumption`
* `progress_reports`
* `staff`
* `child_staff`
* `supplies`

---

## 🚀 How to Use

1. Clone or download this project.

2. Open MySQL Workbench (or your preferred SQL client).

3. Run the SQL script in your database environment:

   ```sql
   CREATE DATABASE totototo_daycare;
   USE totototo_daycare;
   -- then paste the rest of the script
   ```

4. View sample data using:

   ```sql
   SELECT * FROM children;
   SELECT * FROM staff;
   SELECT * FROM attendance;
   SELECT * FROM meals;
   ```

## ✅ Sample Queries

* Get all children with their parents:

  ```sql
  SELECT c.first_name AS child, p.first_name AS parent, cp.relationship
  FROM child_parents cp
  JOIN children c ON cp.children_id = c.children_id
  JOIN parents p ON cp.parent_id = p.parent_id;
  ```

* Check meal consumption logs:

  ```sql
  SELECT c.first_name, m.main_dish, mc.ate_well, mc.special_notes
  FROM meal_consumption mc
  JOIN children c ON mc.children_id = c.children_id
  JOIN meals m ON mc.meal_id = m.meal_id;
  ```

---

## 📖 Notes

* Auto-increment IDs for children start at 5.
* Auto-increment IDs for staff start at 26.
* Sample data is provided for testing and demonstration.

