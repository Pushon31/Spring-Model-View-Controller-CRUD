<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employees</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #000;   /* Black background */
            color: #FFD700;           /* Golden text */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        h2 {
            text-align: center;
            margin: 40px 0 25px;
            color: #FFD700;
            font-weight: 700;
        }
        .btn-golden {
            background-color: #FFD700;
            color: #000;
            font-weight: 600;
            border: none;
        }
        .btn-golden:hover {
            background-color: #e6c200;
            color: #000;
        }
        .table-dark-golden {
            background-color: #1a1a1a;  /* Dark gray table background */
            color: #FFD700;
        }
        .table-dark-golden thead th {
            background-color: #000;
            color: #FFD700;
            border-color: #FFD700;
        }
        .table-dark-golden tbody td {
            border-color: #FFD700;
        }
        a.link-golden {
            color: #FFD700;
            text-decoration: none;
            font-weight: 600;
        }
        a.link-golden:hover {
            color: #e6c200;
            text-decoration: underline;
        }
        .container-box {
            max-width: 90%;
            margin: 0 auto;
        }
    </style>
</head>
<body>

<div class="container-box">
    <h2>Employee List</h2>

    <div class="mb-3 text-end">
        <a href="${pageContext.request.contextPath}/employees/new" class="btn btn-golden">Add Employee</a>
    </div>

    <div class="table-responsive">
        <table class="table table-dark-golden table-bordered text-center align-middle">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>DOB</th>
                    <th>Department</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="emp" items="${employees}">
                    <tr>
                        <td>${emp.id}</td>
                        <td>${emp.name}</td>
                        <td>${emp.email}</td>
                        <td>${emp.dob}</td>
                        <td>${emp.department}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/employees/edit/${emp.id}" class="link-golden me-2">Edit</a>
                            <a href="${pageContext.request.contextPath}/employees/delete/${emp.id}" class="link-golden">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<!-- Bootstrap JS (optional) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
