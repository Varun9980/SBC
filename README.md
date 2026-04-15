Student Bus Complaint System
ASP.NET Core MVC + SQL Server

====================================================
1. SOFTWARE REQUIRED
====================================================

1. Visual Studio Community 2022 or later
2. .NET 7 SDK
3. SQL Server
4. SQL Server Management Studio (SSMS)

====================================================
2. PROJECT STRUCTURE
====================================================

Create a folder named:

StudentBusComplaintSystem

Inside it, create the following folders:

Controllers
Models
Data
Views
Views\Home
Views\Student
Views\Admin
Views\Shared
wwwroot
wwwroot\css

Then place each generated file into its exact folder.

====================================================
3. HOW TO OPEN THE PROJECT IN VISUAL STUDIO
====================================================

1. Open Visual Studio Community.
2. Click "Open a project or solution".
3. Select the StudentBusComplaintSystem folder or the StudentBusComplaintSystem.csproj file.
4. Let Visual Studio load the project.
5. Restore packages if prompted.

====================================================
4. HOW TO RESTORE NUGET PACKAGES
====================================================

Option 1:
- Visual Studio usually restores packages automatically.

Option 2:
- In Visual Studio, go to:
  Tools -> NuGet Package Manager -> Package Manager Console
- Run:
  dotnet restore

====================================================
5. HOW TO CREATE THE DATABASE IN SSMS
====================================================

1. Open SQL Server Management Studio (SSMS).
2. Connect to your SQL Server instance.
3. Open the file DatabaseScript.sql.
4. Execute the full script.
5. This creates the database:
   StudentBusComplaintDB
6. It also creates tables and inserts sample data.

====================================================
6. DEFAULT ADMIN LOGIN
====================================================

Username: admin
Password: admin123

====================================================
7. SAMPLE STUDENT LOGIN
====================================================

Register Number: REG1001
Password: student123

You can also register a new student from the application.

====================================================
8. HOW TO UPDATE THE CONNECTION STRING
====================================================

Open appsettings.json and update this line if needed:

"DefaultConnection": "Server=.;Database=StudentBusComplaintDB;Trusted_Connection=True;TrustServerCertificate=True;"

Examples:
- For local default SQL Server:
  Server=.;Database=StudentBusComplaintDB;Trusted_Connection=True;TrustServerCertificate=True;

- For SQL Express:
  Server=.\SQLEXPRESS;Database=StudentBusComplaintDB;Trusted_Connection=True;TrustServerCertificate=True;

- For SQL Server with username/password:
  Server=YOUR_SERVER_NAME;Database=StudentBusComplaintDB;User Id=sa;Password=yourpassword;TrustServerCertificate=True;

====================================================
9. HOW TO BUILD AND RUN
====================================================

1. Open the project in Visual Studio.
2. Ensure appsettings.json has the correct SQL Server connection string.
3. Build the solution.
4. Run the application.
5. The home page will open in the browser.
6. Use:
   - Student Register / Student Login
   - Admin Login
   - Contact page
   - Complaint management pages

====================================================
10. IMPORTANT NOTE ABOUT DATABASE APPROACH
====================================================

This project uses:
- Entity Framework Core in code
- SQL script for database creation in SSMS

Because the SQL script manually creates the database tables, you do not need to run EF migrations for the first setup if you use DatabaseScript.sql.

====================================================
11. OPTIONAL EF CORE COMMANDS
====================================================

If you want to use EF migrations later, open Package Manager Console and run:

Add-Migration InitialCreate
Update-Database

Only do this if you want EF to manage the schema instead of using the SQL script manually.

====================================================
12. SECURITY NOTE
====================================================

For beginner simplicity, passwords are stored as plain text in this version.
For a production-ready system, use password hashing and authentication/authorization improvements.

====================================================
13. FINAL CHECKLIST
====================================================

[ ] Place every file in the correct folder
[ ] Run DatabaseScript.sql in SSMS
[ ] Update appsettings.json connection string if needed
[ ] Open project in Visual Studio
[ ] Restore NuGet packages
[ ] Build and run
[ ] Login using admin/admin123

Project ready.
