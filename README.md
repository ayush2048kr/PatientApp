# Patient Management System

A Java MVC web application for managing patient records using Servlets, JSP, JDBC, MySQL, Maven, and Apache Tomcat.

## Features

- User Login Authentication
- Add Patient
- View Patient Records
- Edit Patient Information
- Delete Patient
- Search Patients
- Session Logout

---

## Tech Stack

- Java JDK 17+
- Apache Maven
- Apache Tomcat 9
- MySQL 8.0
- IntelliJ IDEA Ultimate
- JSP / Servlets
- JDBC
- Bootstrap 5

---

## Project Structure

PatientApp/
│
├── src/main/java/com/patient/
│   ├── controller/
│   ├── dao/
│   ├── model/
│   └── util/
│
├── src/main/webapp/
│   ├── WEB-INF/
│   ├── login.jsp
│   ├── dashboard.jsp
│   ├── add-patient.jsp
│   └── edit-patient.jsp
│
├── schema.sql
├── pom.xml
└── README.md

---

## Prerequisites

Install:

- Java JDK
- MySQL Server
- Apache Tomcat 9
- IntelliJ IDEA Ultimate

---

## Database Setup

### Create Database

Open MySQL Workbench and run:

SOURCE path/to/schema.sql;

This creates:

- patient_db
- users table
- patients table

Default Login:

Username: admin
Password: admin123

---

## Configure Database Connection

Edit:

src/main/java/com/patient/util/DBConnection.java

Update:

private static final String USER = "root";
private static final String PASSWORD = "ayush14piyush";

---

## Maven Build

Load Maven Project in IntelliJ.

Run:

mvn clean package

---

## Tomcat Configuration

1. Run → Edit Configurations
2. Add New Configuration
3. Select Tomcat Server → Local
4. Set Tomcat Home
5. Deployment:
   PatientApp:war exploded
6. Application Context:

/PatientApp

---

## Run Application

Start Tomcat.

Open:

http://localhost:8080/PatientApp

---

## Login Credentials

Username: admin
Password: admin123

---

## Troubleshooting

### Maven Error

Reload Maven Project

### MySQL Access Denied

Check DBConnection.java password

### Port 8080 Busy

Change Tomcat port to 8081

### HTTP 404

Check deployment context:

/PatientApp

---

## Author

Ayush Sharma
