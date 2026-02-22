# SEMTS Web Application - README

## Setup Instructions
1. **Prerequisites**: .NET 6.0 or 8.0 SDK, SQL Server Express/LocalDB.
2. **Database Setup**:
   - Create a database named `SEMTS_DB`.
   - Run the scripts in `/db/sqlserver_schema.sql` and `/db/seed.sql`.
3. **Application Setup**:
   - Copy the files in this `/web/` folder into a new ASP.NET Core MVC project.
   - Update the `appsettings.json` connection string to point to your `SEMTS_DB`.
4. **Run**:
   - `dotnet run` or press F5 in Visual Studio.

## Test User Accounts
- **Member**: `john.doe@email.com` / `Password123`
- **Guest**: No login required.

## Key Design Decisions
- **Simple Custom Auth**: Used session-based authentication for easier explanation in the coursework report.
- **EF Core**: Models are designed to map exactly to the provided SQL Server schema.
- **Validation**: Server-side validation is implemented in the Models using Data Annotations.
