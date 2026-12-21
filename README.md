# Kerawang System — Hostel Management System

Kerawang System is a web application for managing student hostel operations. It brings together applications, room assignments, merit records, hostel fees, announcements, and maintenance requests. The project was developed for **CSC584 – Enterprise Programming** to reduce repetitive administrative work and make hostel application and placement decisions easier to track.

**Project type:** Full-stack web application  
**Development approach:** MVC architecture, rule-based automation, and relational database management

## Features by role

| Role | Workflows |
| --- | --- |
| **Student** | Register and sign in, apply for accommodation, check results, appeal a rejection, view fee reminders, and submit maintenance requests. |
| **Hostel staff** | Review applications and appeals, approve or reject requests, manage activities and merit records, publish announcements, and update maintenance requests. |
| **Administrator** | Manage student and staff records, hostel rooms and blocks, room-location images, resident lists, applications, merit records, and announcements. |

## How applications and room assignment work

1. **Submit an application.** The form-loading servlet checks the deadline from hostel announcements and displays a closed-state message after the cutoff. On submission, the system checks for an existing application, totals the student’s activity merit, and records the request as `Pending`.
2. **Review the request.** Staff and administrators review applications and appeals. Their review queues use five merit points as a threshold when filtering pending applications. Bulk approval is staff-triggered. The current batch query selects applications by status, so the review-queue threshold is not a system-wide approval rule.
3. **Find a room.** After approval, the system looks for an available room in the appropriate gender block. It first tries a room whose existing residents match the student’s course, academic part (batch), and gender. If there is no exact match, it falls back to an available room in the appropriate gender block.
4. **Record the placement.** When a room is found, the system creates a resident record and an unpaid **RM210** fee, reduces the room’s available quota, and marks the application as `Assign`. The student dashboard displays a reminder while the fee is unpaid.
5. **Record payment.** The fee workflow records payment details and updates the fee status. The checked-in implementation updates a database record and has no external payment gateway integration.

See the [student application servlet](src/java/com/hostel/controller/SubmitStudentApplicationServlet.java), [room assignment helper](src/java/com/hostel/helper/ApproveApplicationHelper.java), and [student dashboard servlet](src/java/com/hostel/controller/StudentDashboardServlet.java).

## Technology and architecture

| Layer | Implementation |
| --- | --- |
| **View** | JSP, HTML, CSS, and JavaScript for forms, dashboards, lists, and status messages. |
| **Controller** | Java Servlets handle form submissions, session-based role routing, and workflows such as approval, room assignment, and fee updates. |
| **Model** | JavaBeans represent students, staff, applications, hostels, residents, fees, and other records. |
| **Persistence** | JDBC reads and writes MySQL records. SQL remains in some servlets, JSPs, and the assignment helper. Moving it into a data access layer would make the code easier to maintain and test. |
| **Build and deployment** | NetBeans Ant project targeting Java 8 and Java EE 7 web APIs (`javax.servlet`). The build produces `HostelSystem.war`. |

### Repository layout

| Path | Purpose |
| --- | --- |
| [`src/java/com/hostel/controller/`](src/java/com/hostel/controller/) | Servlets for login, applications, maintenance, fees, and administration |
| [`src/java/com/hostel/model/`](src/java/com/hostel/model/) | JavaBeans for hostel management records |
| [`src/java/com/hostel/helper/`](src/java/com/hostel/helper/) | Shared application approval and room allocation logic |
| [`web/`](web/) | JSP pages, forms, dashboards, and static assets |
| [`web/WEB-INF/web.xml`](web/WEB-INF/web.xml) | Servlet mappings, session configuration, and welcome page |
| [`build.xml`](build.xml) and [`nbproject/`](nbproject/) | Ant build and NetBeans project configuration |

## Run locally

### Prerequisites

- Apache NetBeans with Java web project support.
- A JDK compatible with the chosen server and the project’s Java 8 target.
- A server compatible with the project’s Java EE 7 web APIs and `javax.servlet` imports.
- A MySQL development database and MySQL Connector/J. Some existing code loads `com.mysql.jdbc.Driver`, so use a driver that provides that class or update the driver references in your local copy.

### Setup

1. Clone the repository and open the checked-out folder as a project in NetBeans.

   ```bash
   git clone https://github.com/NanaBalqis/HostelSystem.git
   ```

2. Register your application server in NetBeans and select it in the project settings. Add Connector/J to the project or server runtime.
3. Restore the original project schema to a local MySQL database and use test records. The repository does not include a database dump, migrations, or seeded accounts.
4. Set the following variables in the application server’s environment before starting it. If NetBeans launches the server, make sure that process inherits the settings.

   | Variable | Example or purpose |
   | --- | --- |
   | `HOSTEL_DB_URL` | `jdbc:mysql://localhost:3306/hostel` |
   | `HOSTEL_DB_USER` | Your local MySQL application user |
   | `HOSTEL_DB_PASSWORD` | The password for that local user |

5. If you need to test room-location images, update the local upload paths in [`AddHostelServlet.java`](src/java/com/hostel/controller/AddHostelServlet.java) and [`EditHostelFormAdminServlet.java`](src/java/com/hostel/controller/EditHostelFormAdminServlet.java). The checked-in paths point to the original Windows project location. Add your own test images and ensure the application can read and write the configured folder.
6. Choose **Clean and Build**, then **Run** in NetBeans. Open the application URL reported by the server. The deployment descriptor uses `index.html` as the welcome page.

### Database overview

The app expects the original table and column names. These are the main groups used by the current source:

| Area | Tables |
| --- | --- |
| Accounts and roles | `user`, `student`, `staff`, `admin` |
| Applications and accommodation | `hostelapplication`, `hostel`, `block`, `resident` |
| Student services | `activity`, `merit`, `fee`, `announcement`, `maintenance` |

To check the main workflow with test data, submit an application as a student, approve it as staff, and confirm that a room with capacity produces a resident record and an unpaid fee. Then check the student dashboard and submit a sample maintenance request.

## Project scope

This repository contains the course project source and static assets. Database credentials are read from the server environment. Student records, runtime uploads, generated build output, and NetBeans machine-specific settings are kept outside Git.
