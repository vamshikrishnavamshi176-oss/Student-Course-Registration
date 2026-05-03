<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Modify Student</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f0f4f8; display: flex; justify-content: center; align-items: center; min-height: 100vh; margin: 0; }
        .container { background-color: white; padding: 30px 40px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.15); width: 400px; }
        h2 { text-align: center; color: #2c3e50; margin-bottom: 20px; }
        label { display: block; margin-top: 12px; font-weight: bold; color: #555; }
        input, select { width: 100%; padding: 8px 10px; margin-top: 5px; border: 1px solid #ccc; border-radius: 6px; box-sizing: border-box; }
        input[type="submit"] { background-color: #f39c12; color: white; border: none; padding: 10px; margin-top: 20px; cursor: pointer; font-size: 16px; border-radius: 6px; width: 100%; }
        input[type="submit"]:hover { background-color: #d68910; }
        .msg { text-align: center; color: green; font-weight: bold; margin-bottom: 10px; }
        .nav { text-align: center; margin-top: 15px; }
        .nav a { margin: 0 10px; color: #2980b9; text-decoration: none; }
    </style>
</head>
<body>
<div class="container">
    <h2>Modify Student</h2>

    <%-- Success message after redirect --%>
    <%
        String updated = request.getParameter("updated");
        if ("true".equals(updated)) {
    %>
        <p class="msg">✅ Student updated successfully!</p>
    <%  } %>

    <form action="ModifyRecord" method="post">
        <label>Student ID (to find record):</label>
        <input type="number" name="sid" placeholder="Enter Student ID" required />

        <label>Full Name:</label>
        <input type="text" name="fn" placeholder="Enter Full Name" required />

        <label>Gender:</label>
        <select name="gender">
            <option value="Male">Male</option>
            <option value="Female">Female</option>
            <option value="Other">Other</option>
        </select>

        <label>City:</label>
        <input type="text" name="city" placeholder="Enter City" required />

        <label>Course:</label>
        <input type="text" name="course" placeholder="Enter Course" required />

        <label>Amount:</label>
        <input type="number" step="0.01" name="amount" placeholder="Enter Amount" required />

        <input type="submit" value="Update Student" />
    </form>

    <div class="nav">
        <a href="index.jsp">➕ Add Student</a>
        <a href="DisplayRecord">📋 View All</a>
        <a href="Delete.jsp">🗑️ Delete Student</a>
    </div>
</div>
</body>
</html>
