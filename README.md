# Education Management System

[![.NET](https://img.shields.io/badge/.NET-8-512BD4?style=flat&logo=dotnet&logoColor=white)](https://dotnet.microsoft.com/)
[![C#](https://img.shields.io/badge/C%23-239120?style=flat&logo=csharp&logoColor=white)](https://learn.microsoft.com/dotnet/csharp/)
[![ASP.NET Core](https://img.shields.io/badge/ASP.NET%20Core-Razor%20Pages-512BD4?style=flat)](https://dotnet.microsoft.com/apps/aspnet)
[![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=flat&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/sql-server)

A web-based education management platform built with **ASP.NET Core Razor Pages** (C# / .NET 8) and **SQL Server**, supporting courses, instructors, students, guest users, JTAs (Junior Teaching Assistants), assessments, discussions, feedback, notifications, and support tickets.

## Features

- **Razor Pages web app** — dynamic pages for course listing/details, instructor profiles, student enrollment/registration, login, contact, FAQ, and error handling.
- **Responsive frontend** — built on the EduChamp education template (HTML/CSS/JS, Bootstrap).
- **Relational database design** — 15-table SQL Server schema (Course, Student, Administrator, Guest, JTA, Assasment, Notification, Feedback, Discussion, Material, Department, support, Take, send, receive, solve) with primary/foreign keys and join tables.
- **Seed data** — sample courses, assessments, and exam/quiz records included.

## Structure

```
├── Models/                # C# entity classes (Student, Course, Administrator, Guest, JTA, ...)
├── Pages/                 # Razor Pages + code-behind (Courses, Contact, Register, Index, ...)
├── HTML/                  # static template pages
├── Views/                 # shared MVC views
├── Properties/            # launch settings
├── sql/
│   ├── schema.sql         # full 15-table relational schema
│   └── seed_data.sql      # sample INSERT statements
├── Program.cs             # ASP.NET Core startup
└── Project.csproj         # .NET 8 Razor Pages project
```

## Requirements

- .NET 8 SDK
- SQL Server (for the backing database)

## Run

```bash
dotnet restore
dotnet run
```

Apply `sql/schema.sql` and `sql/seed_data.sql` to your SQL Server instance, then open the app in your browser (see `Properties/launchSettings.json` for the URL).

## Database

The schema models the education domain:

- **Users** — Student, Administrator, Guest, JTA
- **Learning** — Course, Assasment (assignments/quizzes/tests), Material, Discussion
- **Communication** — Notification, Feedback, support (tickets)
- **Organization** — Department
- **Relationships** — Take (student–assessment), send (admin–notification), solve (admin–support), receive (admin–feedback)