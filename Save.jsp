<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Home Page</title>

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background-color: lightblue;
        }
        .form {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }
    </style>
</head>
<body>
    <p class="display-2 text-primary text-center m-5">
        Student Registration Successful!!
    </p>

    <div class="form m-auto col-8">

        <!-- Add New Student -->
        <a href="index.jsp"
           class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 text-decoration-none shadow-lg">
            ➕ Add New Student
        </a>

        <!-- Display Students -->
        <form action="DisplayRecord">
            <input type="submit" value="📋 Display Students Info"
                   class="m-3 p-4 bg-danger text-white fw-bold fs-5 rounded-4 shadow-lg border-0">
        </form>

        <!-- Modify Student -->
        <a href="Modify.jsp"
           class="m-3 p-4 bg-warning text-white fw-bold fs-5 rounded-4 text-decoration-none shadow-lg">
            ✏️ Modify Student
        </a>

        <!-- Delete Student -->
        <a href="Delete.jsp"
           class="m-3 p-4 bg-dark text-white fw-bold fs-5 rounded-4 text-decoration-none shadow-lg">
            🗑️ Delete Student
        </a>

    </div>

    <!-- Bootstrap JS CDN -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
