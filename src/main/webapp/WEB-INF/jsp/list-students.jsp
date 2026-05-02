<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Students List</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #343a40; padding: 15px 20px; display: flex; gap: 20px; }
        .navbar a { color: white; text-decoration: none; font-weight: bold; }
        .navbar a:hover { color: #007bff; }
        .container { display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: calc(100vh - 50px); padding: 20px; }
        .card { background: white; width: 100%; max-width: 900px; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; margin-top: 0; }
        .top-actions { display: flex; justify-content: space-between; width: 100%; margin-bottom: 20px; align-items: center; }
        .search-bar { display: flex; gap: 10px; }
        .search-bar input { width: 250px; padding: 8px; border: 1px solid #ccc; border-radius: 5px; }
        .btn { display: inline-block; background-color: #007bff; color: white; padding: 8px 15px; text-decoration: none; border: none; border-radius: 5px; cursor: pointer; text-align: center; }
        .btn:hover { background-color: #0056b3; }
        .btn-danger { background-color: #dc3545; }
        .btn-danger:hover { background-color: #c82333; }
        .btn-small { width: auto; padding: 5px 10px; font-size: 14px; }
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #ddd; }
        th { background-color: #f8f9fa; color: #333; }
        tr:nth-child(even) { background-color: #f9f9f9; }
        .course-list { margin: 0; padding-left: 20px; }
    </style>
    <script>
        function confirmDelete(id) {
            if (confirm("Are you sure you want to delete this student?")) {
                window.location.href = "/students/delete/" + id;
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
            <h2>Students List</h2>

            <div class="top-actions">
                <a href="/students/add" class="btn">Add New Student</a>
                
                <form action="/students/search" method="get" class="search-bar">
                    <input type="text" name="keyword" placeholder="Search by name or email..." value="${param.keyword}">
                    <button type="submit" class="btn">Search</button>
                    <a href="/students" class="btn btn-cancel" style="background-color: #6c757d;">Clear</a>
                </form>
            </div>

            <div class="table-container">
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Enrolled Courses</th>
                        <th>Actions</th>
                    </tr>
                    <c:forEach var="student" items="${students}">
                        <tr>
                            <td>${student.id}</td>
                            <td>${student.name}</td>
                            <td>${student.email}</td>
                            <td>
                                <ul class="course-list">
                                    <c:forEach var="course" items="${student.courses}">
                                        <li>${course.title}</li>
                                    </c:forEach>
                                </ul>
                            </td>
                            <td>
                                <a href="/students/edit/${student.id}" class="btn btn-small">Edit</a>
                                <button onclick="confirmDelete(${student.id})" class="btn btn-small btn-danger">Delete</button>
                            </td>
                        </tr>
                    </c:forEach>
                </table>
            </div>
        </div>
    </div>
</body>
</html>
