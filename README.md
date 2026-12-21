# HostelSystem

HostelSystem is a Java web application for managing student accommodation. It has separate workflows for students, hostel staff, and administrators. Students can apply for accommodation, check application decisions, report maintenance issues, and access hostel fee pages. Staff and administrators can review applications and manage hostels, blocks, residents, announcements, activities, and merit records.

## Technology and layout

The project uses Java 8, Java EE 7 web APIs (`javax.servlet`), JSP, JDBC with MySQL, and a NetBeans Ant build.

| Path | Contents |
| --- | --- |
| `src/java/com/hostel/` | Servlet controllers, models, and helpers |
| `web/` | JSP views, HTML, and static assets |
| `web/WEB-INF/web.xml` | Web application deployment descriptor |
| `nbproject/` and `build.xml` | NetBeans and Ant project configuration |

## Local setup

1. Open the project in Apache NetBeans with Java web support and register a Java EE 7-compatible application server. Use a JDK compatible with the server and the project's Java 8 source target.
2. Add MySQL Connector/J to the project or the server runtime. Restore the original project schema into a local development database. This repository does not include a database dump or migration scripts.
3. Set `HOSTEL_DB_URL`, `HOSTEL_DB_USER`, and `HOSTEL_DB_PASSWORD` in the application server process environment. For example, use a URL such as `jdbc:mysql://localhost:3306/hostel` with your own local database name. The server must inherit these settings when it starts.
4. Build and run the project from NetBeans. Open the context URL shown by the server and use test accounts and data for local development.

Keep database credentials, student records, and uploaded files in local storage. The repository excludes runtime uploads, generated build output, and NetBeans machine-specific settings.
