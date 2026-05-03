<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Student</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f0f4f8; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .container { background-color: white; padding: 30px 40px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.15); width: 380px; }
        h2 { text-align: center; color: #2c3e50; margin-bottom: 20px; }
        label { display: block; margin-top: 12px; font-weight: bold; color: #555; }
        input { width: 100%; padding: 8px 10px; margin-top: 5px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; }
        input[type="submit"] { background-color: #e74c3c; color: white; border: none; padding: 10px; margin-top: 20px; cursor: pointer; font-size: 16px; border-radius: 6px; width: 100%; }
        input[type="submit"]:hover { background-color: #c0392b; }
        .msg { text-align: center; color: green; font-weight: bold; margin-bottom: 10px; }
        .nav { text-align: center; margin-top: 15px; }
        .nav a { margin: 0 10px; color: #2980b9; text-decoration: none; }
        .warning { background-color: #fdf3cd; border: 1px solid #f0ad4e; border-radius: 6px; padding: 10px; margin-top: 10px; font-size: 13px; color: #856404; }
    </style>
</head>
<body>
<div class="container">
    <h2>Delete Student</h2>

    <%-- Success message after redirect --%>
    <%
        String deleted = request.getParameter("deleted");
        if ("true".equals(deleted)) {
    %>
        <p class="msg">✅ Student deleted successfully!</p>
    <%  } %>

    <div class="warning">
        ⚠️ This action is <strong>permanent</strong>. The student record will be removed from the database.
    </div>

    <form action="DeleteRecord" method="post">
        <label>Student ID:</label>
        <input type="number" name="sid" placeholder="Enter Student ID to delete" required />

        <input type="submit" value="Delete Student" />
    </form>

    <div class="nav">
        <a href="index.jsp">➕ Add Student</a>
        <a href="DisplayRecord">📋 View All</a>
        <a href="Modify.jsp">✏️ Modify Student</a>
    </div>
</div>
</body>
</html>
