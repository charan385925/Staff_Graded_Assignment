<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<html>
<head>
    <title>Update Student</title>
    <style>
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background-color: #f4f6f9; margin: 0; padding: 0; }
        .navbar { background-color: #343a40; padding: 15px 20px; display: flex; gap: 20px; }
        .navbar a { color: white; text-decoration: none; font-weight: bold; }
        .navbar a:hover { color: #007bff; }
        .container { display: flex; flex-direction: column; align-items: center; justify-content: center; min-height: calc(100vh - 50px); padding: 20px; }
        .card { background: white; width: 100%; max-width: 400px; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
        h2 { text-align: center; color: #333; margin-top: 0; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; color: #555; }
        input[type="text"], input[type="email"] { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; }
        .btn { display: inline-block; background-color: #007bff; color: white; padding: 10px 15px; text-decoration: none; border: none; border-radius: 5px; cursor: pointer; text-align: center; width: 100%; box-sizing: border-box; font-size: 16px; margin-top: 10px; }
        .btn:hover { background-color: #0056b3; }
        .btn-cancel { background-color: #6c757d; margin-top: 10px; }
        .btn-cancel:hover { background-color: #5a6268; }
        .error-msg { color: #dc3545; font-size: 14px; margin-top: 5px; display: block; }
        .checkbox-group { display: flex; flex-direction: column; gap: 8px; max-height: 150px; overflow-y: auto; border: 1px solid #ccc; padding: 10px; border-radius: 5px;}
        .checkbox-item { display: flex; align-items: center; gap: 8px; }
        .checkbox-item input { margin: 0; width: auto; }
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
            <h2>Update Student</h2>

            <c:if test="${not empty error}">
                <span class="error-msg" style="text-align: center; margin-bottom: 15px;">${error}</span>
            </c:if>

            <form:form action="/students/update" method="post" modelAttribute="student">
                <form:hidden path="id" />
                <div class="form-group">
                    <label for="name">Name:</label>
                    <form:input path="name" id="name" />
                    <form:errors path="name" cssClass="error-msg" />
                </div>
                <div class="form-group">
                    <label for="email">Email:</label>
                    <form:input path="email" id="email" type="email" />
                    <form:errors path="email" cssClass="error-msg" />
                </div>
                <div class="form-group">
                    <label>Enroll in Courses:</label>
                    <div class="checkbox-group">
                        <c:forEach var="course" items="${allCourses}">
                            <div class="checkbox-item">
                                <form:checkbox path="courses" value="${course.id}" id="course_${course.id}" />
                                <label for="course_${course.id}" style="margin: 0;">${course.title}</label>
                            </div>
                        </c:forEach>
                    </div>
                </div>
                <button type="submit" class="btn">Update Student</button>
                <a href="/students" class="btn btn-cancel">Cancel</a>
            </form:form>
        </div>
    </div>
</body>
</html>
