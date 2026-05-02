<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Courses List</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #343a40; padding: 15px 20px; display: flex; gap: 20px; }
        .navbar a { color: white; text-decoration: none; font-weight: bold; }
        .navbar a:hover { color: #007bff; }
        .container { display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: calc(100vh - 50px); padding: 20px; }
        .card { background: white; width: 100%; max-width: 900px; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; margin-top: 0; }
        .top-actions { display: flex; justify-content: space-between; width: 100%; margin-bottom: 20px; align-items: center; }
        .btn { display: inline-block; background-color: #007bff; color: white; padding: 8px 15px; text-decoration: none; border: none; border-radius: 5px; cursor: pointer; text-align: center; }
        .btn:hover { background-color: #0056b3; }
        .btn-danger { background-color: #dc3545; }
        .btn-danger:hover { background-color: #c82333; }
        .btn-small { width: auto; padding: 5px 10px; font-size: 14px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #f8f9fa; color: #333; }
        tr:nth-child(even) { background-color: #f9f9f9; }
    </style>
    <script>
        function confirmDelete(id) {
            if (confirm("Are you sure you want to delete this course?")) {
                window.location.href = "/courses/delete/" + id;
            }
        }
    </script>
</head>
<body>
    <div class="navbar">
        <a href="/dashboard">Dashboard</a>
        <a href="/students">Students</a>
        <a href="/courses">Courses</a>
    </div>

    <div class="container">
        <div class="card card-wide">
            <h2>Courses List</h2>

            <div class="top-actions">
                <a href="/courses/add" class="btn">Add New Course</a>
            </div>

            <div class="table-container">
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Description</th>
                        <th>Actions</th>
                    </tr>
                    <c:forEach var="course" items="${courses}">
                        <tr>
                            <td>${course.id}</td>
                            <td>${course.title}</td>
                            <td>${course.description}</td>
                            <td>
                                <a href="/courses/edit/${course.id}" class="btn btn-small">Edit</a>
                                <button onclick="confirmDelete(${course.id})" class="btn btn-small btn-danger">Delete</button>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
