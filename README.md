# Profile Management System (CSC584 Individual Assignment 2)

## Student Information
* **Student Name:** MUHAMMAD SHAHRUL IMAN BIN KAMAL 
* **Student ID:** 2025382685 
* **Course:** CSC584 – Enterprise Programming

---

## Brief Project Description
The **Profile Management System** is a Java EE web application built using the **Model–View–Controller (MVC)** architectural pattern. It enhances the basic profile application into a persistent database-driven system integrated with **Apache Derby (Java DB)** via **JDBC**. Users can register student profiles, store and retrieve records using a `ProfileBean` JavaBean model, search profiles by Student ID or Name, and update existing profile information.

---

## System Architecture (MVC)
* **Model (`ProfileBean.java`):** Encapsulates student profile attributes (`studentID`, `name`, `programme`, `email`, `hobbies`, `introduction`) using private fields and public getter/setter methods.
* **View (`index.html`, `profile.jsp`, `viewProfiles.jsp`, `editProfile.jsp`, `style.css`):** Provides a responsive, styled user interface for submitting, viewing, searching, and editing student records.
* **Controller (`ProfileServlet.java` & `DBConnection.java`):** Handles HTTP `GET` and `POST` requests, manages JDBC database connections, executes parameterized SQL queries (`INSERT`, `SELECT`, `UPDATE`), and forwards data to JSP views.

---

## List of Implemented Features
1. **Create & Save Student Profile:** Submits student details via HTML form (`POST`) and saves them into the `StudentProfilesDB` database (`Profile` table).
2. **Profile Confirmation View (`profile.jsp`):** Displays newly saved or updated profile details immediately after submission.
3. **View All Profiles (`viewProfiles.jsp`):** Retrieves and displays all stored student profiles in a structured HTML table.
4. **Option A – Search Profile:** Allows users to search and filter student records dynamically by **Student ID** or **Name** (case-insensitive partial matching).
5. **Option B – Edit Profile:** Allows users to select any existing student record, pre-fill an edit form (`editProfile.jsp`), and update the information in the database.

---

## Screenshots of the System

### 1. Create Student Profile (`index.html`)
![Create Student Profile](pic/create.png)

### 2. Profile Confirmation / Directory View (`profile.jsp` & `viewProfiles.jsp`)
![Profile View](pic/profile.png)

### 3. Option A – Search Profile by Student ID or Name
![Search Profile](pic/search.png)

### 4. Option B – Edit Student Profile (`editProfile.jsp`)
![Edit Profile](pic/edit.png)

---
