<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Dashboard</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #343a40; padding: 15px 20px; display: flex; gap: 20px; }
        .navbar a { color: white; text-decoration: none; font-weight: bold; }
        .navbar a:hover { color: #007bff; }
        .container { display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: calc(100vh - 50px); padding: 20px; }
        .stat-cards { display: flex; gap: 20px; justify-content: center; width: 100%; margin-top: 30px; }
        .stat-card { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); text-align: center; flex: 1; max-width: 250px; }
        .stat-card h3 { margin: 0; color: #555; }
        .stat-card .number { font-size: 48px; font-weight: bold; color: #007bff; margin: 10px 0 0 0; }
        h1 { color: #333; }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="/dashboard">Dashboard</a>
        <a href="/students">Students</a>
        <a href="/courses">Courses</a>
    </div>

    <div class="container">
        <h1>Welcome to Student-Course Management</h1>
        <div class="stat-cards">
            <div class="stat-card">
                <h3>Total Students</h3>
                <div class="number">${totalStudents}</div>
            </div>
            <div class="stat-card">
                <h3>Total Courses</h3>
                <div class="number">${totalCourses}</div>
            </div>
        </div>
    </div>
</body>
</html>
