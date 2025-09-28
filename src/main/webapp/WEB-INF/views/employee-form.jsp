<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Form</title>

    <!-- Bootstrap 5 CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #000; /* Black background */
            color: #FFD700;         /* Golden text */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .form-container {
            max-width: 600px;
            margin: 60px auto;
            background-color: #1a1a1a; /* Dark gray for contrast */
            border: 1px solid #FFD700;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 0 15px rgba(255, 215, 0, 0.5);
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            font-weight: 700;
            color: #FFD700;
        }
        .form-label {
            color: #FFD700;
        }
        .form-control {
            background-color: #000;
            border: 1px solid #FFD700;
            color: #FFD700;
        }
        .form-control:focus {
            background-color: #000;
            border-color: #ffda33;
            box-shadow: 0 0 8px #FFD700;
            color: #FFD700;
        }
        .btn-golden {
            background-color: #FFD700;
            color: #000;
            font-weight: 600;
        }
        .btn-golden:hover {
            background-color: #e6c200;
            color: #000;
        }
    </style>
</head>
<body>

<div class="form-container">
    <h2>Employee Form</h2>
    <form action="${pageContext.request.contextPath}/employees" method="post">
        <input type="hidden" name="id" value="${employee.id}" />

        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text" name="name" value="${employee.name}" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" value="${employee.email}" class="form-control" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Date of Birth</label>
            <input type="date" name="dobStr"
                   value="${employee.dob != null ? employee.dob.toString().substring(0,10) : ''}"
                   class="form-control">
        </div>

        <div class="mb-3">
            <label class="form-label">Department</label>
            <input type="text" name="department" value="${employee.department}" class="form-control">
        </div>

        <div class="text-center">
            <button type="submit" class="btn btn-golden px-4">Save</button>
        </div>
    </form>
</div>

<!-- Bootstrap JS (optional for interactivity) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
