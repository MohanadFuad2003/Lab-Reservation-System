<h1 align="center">🔬 Lab Reservation System</h1>

<p align="center">
  A Java web application for booking university laboratories, computers, scientific equipment and meeting rooms.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-Servlets-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white" alt="Java Servlets">
  <img src="https://img.shields.io/badge/Views-JSP%20%2F%20JSTL-1F4E79?style=for-the-badge" alt="JSP">
  <img src="https://img.shields.io/badge/SQL%20Server-Stored%20Procedures-CC2927?style=for-the-badge" alt="SQL Server">
  <img src="https://img.shields.io/badge/Server-GlassFish%207-F0A500?style=for-the-badge" alt="GlassFish 7">
</p>

---

## 💡 The idea

A student or a faculty member searches for a free resource and sends a reservation request. The laboratory administrator approves it or rejects it with a reason. The system never lets two people book the same resource at the same time, even when both requests arrive at the same moment.

## 🔄 How a reservation works

```mermaid
flowchart LR
    A[Search] --> B[Send request]
    B --> C{Administrator}
    C -->|approve| D[Approved]
    C -->|reject + reason| E[Rejected]
    D --> F[Completed]
    B --> G[Cancelled]
    D --> G
```

Every change of the status is saved in the history of the reservation, with the user who made it and the date.

## 👥 Roles

| Role | What they can do |
|---|---|
| 🎓 Student | Search, reserve for study or research, cancel their own reservations |
| 👨‍🏫 Faculty member | The same, for research or teaching, and can see resources that are hidden from students |
| 🧪 Lab administrator | Manage the resources of their department, approve or reject requests, schedule maintenance, see statistics |
| ⚙️ System administrator | Everything, plus users, faculties, departments, categories and settings |

## 📸 Screenshots

| Resources | Requests |
|---|---|
| ![Resources](screenshots/resources.png) | ![Requests](screenshots/requests.png) |

| Resource details | Statistics |
|---|---|
| ![Resource details](screenshots/details.png) | ![Statistics](screenshots/statistics.png) |

## 🧱 Architecture

```mermaid
flowchart LR
    A[JSP] --> B[Servlet]
    B --> C[DataHelper]
    C --> D[(SQL Server<br/>Stored procedures)]
```

```
src/main/java/com/lab/
├── servlet/    one servlet for each page
├── filter/     AuthFilter: login and role check for every request
├── data/       DataHelper: one generic class that calls the stored procedures
├── model/      User, Resource, Reservation, Maintenance, ...
├── factory/    Factory Method: creates the right resource for each type
├── strategy/   Strategy: one class for each way of searching
├── enums/      roles, statuses and types
└── common/     form values and password hashing
```

**Design patterns**

- **Factory Method**: a laboratory, a workstation, a piece of equipment and a meeting room have different fields, so each type has its own factory.
- **Strategy**: search by name, type, faculty or department, location, availability, capacity, specifications, or date and time. The filters can be combined.

## 📏 Main rules

- Two reservations of the same resource cannot overlap. The procedure locks the resource inside a transaction.
- No reservations during maintenance or outside the operating hours.
- A rejection needs a reason.
- Users cancel only before the start time.
- Passwords are hashed with PBKDF2, and every query uses a prepared statement.
- Images are JPG or PNG, up to 5 MB.

## 🚀 Run locally

**You need:** JDK 25, Apache NetBeans, GlassFish 7.1 and SQL Server 2025 or later (the Express edition is enough).

1. Copy `database/LabReservation.bak` to the backup folder of your SQL Server, for example `C:\Program Files\Microsoft SQL Server\MSSQL17.MSSQLSERVER\MSSQL\Backup`. In SQL Server Management Studio right-click **Databases**, choose **Restore Database**, then **Device**, select the file and press **OK**. The backup has sample data and needs SQL Server 2025 or later.
2. Turn on **TCP/IP** on port **1433** in SQL Server Configuration Manager and restart the service.
3. Download the [Microsoft JDBC Driver for SQL Server](https://learn.microsoft.com/en-us/sql/connect/jdbc/download-microsoft-jdbc-driver-for-sql-server) and copy:
   - `mssql-jdbc-*.jar` to `glassfish/domains/domain1/lib`
   - `mssql-jdbc_auth-*.x64.dll` to `glassfish/lib`
4. Add this line to the JVM options in `domain.xml`:
   ```xml
   <jvm-options>-Djava.library.path=${com.sun.aas.installRoot}/lib</jvm-options>
   ```
5. Open the project in NetBeans, then **Clean and Build**, then **Run**.
6. Open `http://localhost:8080/LabReservation` and create an account from the **Register** page.
7. Make it the first system administrator, then sign in again:
   ```sql
   UPDATE dbo.Users SET RoleId = 4 WHERE UserId = 1;
   ```

The connection string is in `src/main/resources/db.properties` and uses Windows Authentication.


## 👤 Author

Muhannad Al-Oshaibe