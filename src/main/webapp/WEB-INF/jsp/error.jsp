<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Error</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #343a40; padding: 15px 20px; display: flex; gap: 20px; }
        .navbar a { color: white; text-decoration: none; font-weight: bold; }
        .navbar a:hover { color: #007bff; }
        .container { display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: calc(100vh - 50px); padding: 20px; }
        .card { background: white; width: 100%; max-width: 500px; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); text-align: center; }
        h2 { color: #dc3545; margin-top: 0; }
        p { color: #555; line-height: 1.5; }
        .btn { display: inline-block; background-color: #007bff; color: white; padding: 10px 15px; text-decoration: none; border: none; border-radius: 5px; margin-top: 20px; }
    </style>
</head>
<body>
    <div class="navbar">
        <a href="/dashboard">Dashboard</a>
        <a href="/students">Students</a>
        <a href="/courses">Courses</a>
    </div>

    <div class="container">
        <div class="card">
            <h2>Oops! Something went wrong.</h2>
            <p>${errorMessage}</p>
            <a href="/dashboard" class="btn">Return to Dashboard</a>
        </div>
    </div>
</body>
</html>
