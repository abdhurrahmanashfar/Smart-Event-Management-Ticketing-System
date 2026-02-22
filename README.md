# Smart Event Management & Ticketing System (SEMTS)

![GitHub License](https://img.shields.io/badge/license-MIT-blue.svg)
![.NET Version](https://img.shields.io/badge/.NET-9.0-purple.svg)
![Database](https://img.shields.io/badge/Database-SQL--Server-red.svg)

SEMTS is a modern, full-stack web application designed for the Metropolitan Cultural Council to manage events and ticket sales. Built with **ASP.NET Core MVC** and **Entity Framework Core**, it features a robust booking engine, member dashboards, and an administrator management system.

---

## 🚀 Features

### 👤 Member Portal
- **Secure Authentication**: Session-based login/registration system.
- **Restricted Search**: Advanced filtering by category and price range to find the perfect event.
- **Personal Dashboard**: View detailed booking history and profile details.
- **Seat Selection**: Choose between Standard, VIP, and Balcony seating with dynamic pricing.

### 🛠️ Admin Management
- **Inquiry Handling**: Manage and respond to guest inquiries efficiently.
- **Capacity Monitoring**: Real-time reports on venue occupancy and ticket sales.
- **Data Analytics**: Track event performance and popular categories.

### 🛡️ System Integrity
- **Capacity Validation**: Automated checks to prevent overbooking based on venue capacity.
- **Relational Database**: Fully normalized SQL Server schema for high data integrity.
- **Modern UI**: Clean, responsive design with glassmorphism elements and smooth transitions.

---

## 🛠️ Technology Stack

- **Framework**: ASP.NET Core MVC 9.0
- **ORM**: Entity Framework Core
- **Database**: Microsoft SQL Server
- **Frontend**: HTML5, CSS3, JavaScript (Vanilla)
- **Diagrams**: Mermaid.js (styled for Oracle SQL Developer look)

---

## ⚙️ Setup & Installation

### Prerequisites
- [.NET 9.0 SDK](https://dotnet.microsoft.com/download)
- [SQL Server Express](https://www.microsoft.com/en-us/sql-server/sql-server-downloads)

### 1. Database Configuration
1. Create a new database in SQL Server named `SEMTS_DB`.
2. Execute the scripts in the `/db` folder:
   - Run `sqlserver_schema.sql` to create tables.
   - Run `seed.sql` to populate initial data.

### 2. Application Setup
1. Clone the repository:
   ```bash
   git clone https://github.com/abdhurrahmanashfar/Smart-Event-Management-Ticketing-System.git
   ```
2. Open `appsettings.json` and update the `DefaultConnection` string with your server name:
   ```json
   "DefaultConnection": "Server=YOUR_SERVER_NAME;Database=SEMTS_DB;..."
   ```
3. Run the application:
   ```bash
   cd web
   dotnet run
   ```

---

## 📊 Database Design

The system uses a highly optimized relational schema including:
- **Members**: User profiles and preferences.
- **Events**: Schedules, pricing, and venue mapping.
- **Bookings & Lines**: Transactional data and ticket details.
- **Venues & Seat Types**: Capacity management and pricing multipliers.

> [!NOTE]
> For a full visualization of the database structure, view the `diagrams/diagrams.html` file in your browser.

---

## 📜 License
This project is developed as part of a Coursework submission for Data and Web Development. Distributed under the MIT License.

Developed by **Abdhurrahman**.
