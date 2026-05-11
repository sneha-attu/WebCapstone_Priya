<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Registry — Priya</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 500px;
            margin: 40px auto;
            padding: 0 20px;
            background: #f5f5f5;
        }

        h2 {
            color: #2c3e50;
            border-bottom: 2px solid #3498db;
            padding-bottom: 8px;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }

        input, select {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
            font-size: 14px;
        }

        button {
            background: #3498db;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 15px;
            width: 100%;
        }

        button:hover {
            background: #2980b9;
        }

        .nav-link {
            display: block;
            margin-top: 15px;
            text-align: center;
            color: #3498db;
            text-decoration: none;
        }

        .success-msg {
            background: #d4edda;
            color: #155724;
            padding: 10px;
            border-radius: 4px;
            margin-bottom: 15px;
            border: 1px solid #c3e6cb;
        }
    </style>
</head>

<body>

<h2>🎓 Student Registration</h2>

<h4 style="color:#7f8c8d">
    WebCapstone — Priya's Registry
</h4>

<%
    String saved = request.getParameter("saved");

    if ("true".equals(saved)) {
%>

<div class="success-msg">
    ✅ Student saved successfully!
</div>

<%
    }
%>

<form method="POST"
      action="<%= request.getContextPath() %>/students">

    <div class="form-group">

        <label>Full Name:</label>

        <input type="text"
               name="name"
               placeholder="e.g. Priya Sharma"
               required>

    </div>

    <div class="form-group">

        <label>Department:</label>

        <select name="department">

            <option value="Computer Science">
                Computer Science
            </option>

            <option value="Mathematics">
                Mathematics
            </option>

            <option value="Physics">
                Physics
            </option>

            <option value="Information Technology">
                Information Technology
            </option>

        </select>

    </div>

    <div class="form-group">

        <label>Course:</label>

        <select name="course">

            <option value="BCA">BCA</option>
            <option value="MCA">MCA</option>
            <option value="BSc">BSc</option>
            <option value="MSc">MSc</option>

        </select>

    </div>

    <button type="submit">
        Register Student →
    </button>

</form>

<a class="nav-link"
   href="<%= request.getContextPath() %>/students">

    📋 View All Students

</a>

</body>
</html>