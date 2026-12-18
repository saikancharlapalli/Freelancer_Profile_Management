# 🚀 Freelancer Profile Management System

<h1 align="center">💼 FreelancerHub</h1>

<h3 align="center">Freelancer Profile Management & Job Application Portal</h3>

<p align="center">
  A Java-based web application that connects freelancers with job opportunities through a centralized platform.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-21-orange?style=for-the-badge&logo=openjdk" />
  <img src="https://img.shields.io/badge/JSP-Java%20Server%20Pages-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Servlets-Java-green?style=for-the-badge" />
  <img src="https://img.shields.io/badge/MySQL-Database-blue?style=for-the-badge&logo=mysql" />
  <img src="https://img.shields.io/badge/Apache%20Tomcat-9-yellow?style=for-the-badge&logo=apachetomcat" />
</p>

---

## 📌 Project Overview

**Freelancer Profile Management System (FreelancerHub)** is a dynamic Java web application designed to simplify freelancer profile management and job application activities.

The application provides a centralized platform where freelancers can register, log in, manage their professional profiles, showcase their skills and experience, explore available freelance jobs, and apply for suitable opportunities.

It also provides a dedicated Admin Dashboard through which administrators can manage job postings, maintain hourly-rate information, monitor freelancer applications, and update application statuses.

The system uses **Java, JSP, Servlets, JDBC, and MySQL**, following a modular MVC-style architecture.

## 🎯 Project Objectives

- Develop a centralized freelancer management platform.
- Provide secure login functionality for administrators and freelancers.
- Allow freelancers to maintain their professional profiles.
- Enable administrators to publish and manage freelance jobs.
- Provide job application functionality.
- Allow administrators to review applications and manage their statuses.
- Store and retrieve application information using MySQL.

---

## ✨ Key Features

### 👨‍💻 Freelancer Module

- 📝 **User Registration:** New freelancers can create their accounts.
- 🔐 **User Login:** Registered freelancers can securely access their accounts.
- 📊 **Freelancer Dashboard:** Access important profile and job information.
- 👤 **Profile Management:** View and update personal professional details.
- 🛠️ **Skills Management:** Maintain technical skills and expertise.
- 💼 **Experience Details:** Add professional experience and descriptions.
- 🌐 **Portfolio Management:** Add portfolio titles, URLs, and project details.
- 💰 **Hourly Rate:** Maintain freelancer hourly-rate information.
- 🔍 **Browse Jobs:** View available freelance opportunities.
- 📩 **Apply for Jobs:** Submit applications for suitable job postings.

### 🛡️ Admin Module

- 🔑 **Admin Authentication:** Dedicated administrator login.
- 📊 **Admin Dashboard:** Centralized administration panel.
- 👥 **Freelancer Management:** View registered freelancer information.
- 📋 **Job Management:** Add, view, update, and delete freelance jobs.
- 💵 **Hourly Rate Management:** Maintain freelancer hourly-rate information.
- 📥 **Application Management:** View submitted freelancer applications.
- ✅ **Application Approval:** Update application status to ACCEPTED.
- ❌ **Application Rejection:** Update application status to REJECTED.
- 🔄 **Application Tracking:** Review application information and status.
- 🚪 **Admin Logout:** Securely end the administrator session.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Java 21 | Backend programming |
| JSP | Dynamic web pages |
| Java Servlets | Request handling and application control |
| JDBC | Database connectivity |
| MySQL | Database management |
| HTML5 | Web page structure |
| CSS3 | User interface styling |
| Apache Tomcat 9 | Web application server |
| Eclipse IDE | Development environment |
| MySQL Connector/J | Java-MySQL connectivity |

---

## 🏗️ Project Architecture

The project follows a layered MVC-style architecture to separate application responsibilities.

```text
             USER / ADMIN
                  |
                  |
              JSP PAGES
                  |
                  |
             SERVLETS
             (Controller)
                  |
                  |
             DAO LAYER
          (Database Operations)
                  |
                  |
             DBConnection
                  |
                  |
              MySQL DB
```

### 📂 Main Project Packages

```text
Freelancer_Profile_Management
│
├── src/main/java
│   │
│   └── com.demo
│       │
│       ├── controller / servlet
│       │   ├── RegisterServlet.java
│       │   ├── LoginServlet.java
│       │   ├── LogoutServlet.java
│       │   ├── DashboardServlet.java
│       │   ├── ProfileServlet.java
│       │   ├── UpdateProfileServlet.java
│       │   ├── AdminDashboardServlet.java
│       │   └── AdminLogoutServlet.java
│       │
│       ├── dao
│       │   ├── FreelancerDAO.java
│       │   ├── ApplicationDAO.java
│       │   └── FreelanceJobDAO.java
│       │
│       ├── model
│       │   ├── Freelancer.java
│       │   ├── Admin.java
│       │   ├── Application.java
│       │   └── FreelanceJob.java
│       │
│       └── util
│           └── DBConnection.java
│
├── src/main/webapp
│   │
│   ├── WEB-INF
│   │   ├── web.xml
│   │   └── lib
│   │
│   ├── login.jsp
│   ├── register.jsp
│   ├── dashboard.jsp
│   ├── profile.jsp
│   ├── adminDashboard.jsp
│   ├── adminFreelancers.jsp
│   ├── adminJobs.jsp
│   └── adminApplications.jsp
│
└── README.md
```

*Note: The directory structure above is a logical overview. Adjust filenames and folders to match the final Eclipse project.*

---

## 🗄️ Database Design

**Database Name:** `freelancer_db`

The application uses MySQL to store and manage its information.

### Database Tables

| Table Name | Description |
|---|---|
| `admin_users` | Stores administrator account information. |
| `freelancers` | Stores freelancer account and professional profile details. |
| `freelance_jobs` | Stores freelance job postings. |
| `applications` | Stores freelancer job applications and their statuses. |

### 🔗 Database Relationships

- One freelancer can submit multiple job applications.
- One freelance job can receive multiple applications.
- Each application belongs to a freelancer and a job.
- Administrator accounts are used for managing portal activities.

### Application Status

| Status | Description |
|---|---|
| PENDING | Application submitted and awaiting review. |
| ACCEPTED | Application approved by administrator. |
| REJECTED | Application rejected by administrator. |

---

## 🔄 Application Workflow

### Freelancer Workflow

```text
       Start
         |
         v
    Registration
         |
         v
       Login
         |
         v
     Dashboard
         |
         v
   Manage Profile
         |
         v
     Browse Jobs
         |
         v
     Apply for Job
         |
         v
  Application Submitted
         |
         v
    Check Status
         |
         v
        End
```

### Admin Workflow

```text
       Start
         |
         v
     Admin Login
         |
         v
   Admin Dashboard
         |
         v
    Manage Jobs
         |
         v
 Manage Hourly Rates
         |
         v
 View Applications
         |
         v
 Review Applications
         |
         v
 Update Application Status
         |
         v
     Admin Logout
```

---

## ⚙️ Installation & Setup

Follow these steps to run the project locally.

### 1️⃣ Prerequisites

Install the following software:

- Java Development Kit (JDK 21)
- Eclipse IDE
- Apache Tomcat 9
- MySQL Server
- MySQL Workbench
- MySQL Connector/J

### 2️⃣ Clone the Repository

```bash
git clone https://github.com/saikancharlapalli/Freelancer_Profile_Management.git
```

### 3️⃣ Import into Eclipse

1. Open Eclipse IDE.
2. Select **File → Import**.
3. Choose **Existing Projects into Workspace**.
4. Select the cloned project folder.
5. Click Finish.

### 4️⃣ Configure MySQL Database

Create the database:

```sql
CREATE DATABASE freelancer_db;
```

Create the required tables using the SQL scripts included in the project.

Required tables:

```sql
admin_users
freelancers
freelance_jobs
applications
```

### 5️⃣ Configure Database Connection

Open:

```text
com.demo.util.DBConnection.java
```

Configure your MySQL connection details:

```java
String url = "jdbc:mysql://localhost:3306/freelancer_db";
String username = "root";
String password = "YOUR_MYSQL_PASSWORD";
```

Make sure the MySQL Connector/J library is added to the project.

### 6️⃣ Configure Apache Tomcat

1. Open the Servers tab in Eclipse.
2. Add Apache Tomcat 9.
3. Configure the project runtime.
4. Add Freelancer_Profile_Management to the server.
5. Start the Tomcat server.

### 7️⃣ Run the Application

Right-click the project:

```text
Run As → Run on Server
```

Open the application using its configured context path, for example:

```text
http://localhost:8080/Freelancer_Profile_Management/
```

---

## 🧪 Testing

The following functional scenarios should be verified:

| Test Scenario | Expected Result |
|---|---|
| Freelancer Registration | New account created |
| Freelancer Login | Freelancer dashboard displayed |
| Admin Login | Admin dashboard displayed |
| Profile Update | Profile details updated |
| Job Creation | New job saved |
| Job Listing | Available jobs displayed |
| Job Application | Application submitted |
| View Applications | Applications displayed to admin |
| Accept Application | Status changed to ACCEPTED |
| Reject Application | Status changed to REJECTED |
| Logout | User session terminated |

---

## 📸 Screenshots

Add screenshots of your actual running application here.

Suggested screenshots:

1. Login Page
2. Freelancer Registration Page
3. Freelancer Dashboard
4. Freelancer Profile Page
5. Available Jobs Page
6. Job Application Page
7. Admin Dashboard
8. Admin Job Management
9. Admin Freelancer Management
10. Admin Application Management

Example:

```markdown
![Login Page](screenshots/login.png)

![Freelancer Dashboard](screenshots/freelancer-dashboard.png)

![Admin Dashboard](screenshots/admin-dashboard.png)
```

Create a `screenshots` folder in your GitHub repository and upload the screenshots.

---

## 🚀 Future Enhancements

The following features can be added in future versions:

- 📧 Email notifications for application updates.
- 🔎 Advanced freelancer and job search filters.
- 📄 Resume upload and download functionality.
- 💬 Real-time communication between clients and freelancers.
- 💳 Online payment integration.
- 📱 Responsive mobile-friendly interface.
- 📊 Advanced analytics and reports.
- 🔐 Password reset and enhanced security features.

---

## 🎓 Learning Outcomes

Through this project, the following technical concepts were implemented and practiced:

- Java web application development.
- Java Servlet request and response handling.
- JSP-based dynamic page development.
- JDBC database connectivity.
- MySQL database design and CRUD operations.
- MVC-style application architecture.
- Session management and authentication.
- Role-based application workflows.
- Integration of frontend, backend, and database components.
- Deployment using Apache Tomcat.

---

## 👨‍💻 Developer

**Developed by: Saikrishna Kancharlapalli**

Java Full Stack Developer

<p>
  <a href="https://github.com/saikancharlapalli">
    <img src="https://img.shields.io/badge/GitHub-Profile-black?style=for-the-badge&logo=github" />
  </a>
  <a href="https://linkedin.com/in/saikrishna-kancharlapalli-5086232ba">
    <img src="https://img.shields.io/badge/LinkedIn-Connect-blue?style=for-the-badge&logo=linkedin" />
  </a>
</p>

---

## ⭐ Support

If you find this project useful, consider giving the repository a ⭐ on GitHub.

**Thank you for visiting FreelancerHub!**

<p align="center">
  <b>FreelancerHub — Empowering Freelancers, Connecting Opportunities. 🚀</b>
</p>
