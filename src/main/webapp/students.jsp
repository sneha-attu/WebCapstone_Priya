<%@ page import="com.webcapstone.PriyaStudent" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>

    <title>All Students — Priya's Registry</title>

    <style>

        body {
            font-family: Arial, sans-serif;
            max-width: 750px;
            margin: 40px auto;
            padding: 0 20px;
            background: #f5f5f5;
        }

        h2 {
            color: #2c3e50;
            border-bottom: 2px solid #3498db;
            padding-bottom: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            box-shadow: 0 1px 4px rgba(0,0,0,0.1);
            border-radius: 6px;
            overflow: hidden;
        }

        th {
            background: #2c3e50;
            color: white;
            padding: 12px 15px;
            text-align: left;
        }

        td {
            padding: 10px 15px;
            border-bottom: 1px solid #eee;
        }

        tr:last-child td {
            border-bottom: none;
        }

        tr:hover td {
            background: #f0f7ff;
        }

        .btn-delete {
            background: #e74c3c;
            color: white;
            padding: 4px 10px;
            border: none;
            border-radius: 3px;
            cursor: pointer;
            font-size: 12px;
            text-decoration: none;
        }

        .btn-delete:hover {
            background: #c0392b;
        }

        .nav-link {
            display: inline-block;
            margin-top: 15px;
            color: #3498db;
            text-decoration: none;
            font-weight: bold;
        }

        .empty-msg {
            text-align: center;
            padding: 30px;
            color: #7f8c8d;
            background: white;
        }

        .count-badge {
            background: #3498db;
            color: white;
            padding: 3px 10px;
            border-radius: 12px;
            font-size: 13px;
            margin-left: 8px;
        }

    </style>

</head>

<body>

<h2>

    📋 Student Registry

    <%
        List<PriyaStudent> students =
                (List<PriyaStudent>) request.getAttribute("students");

        int count =
                (students != null) ? students.size() : 0;
    %>

    <span class="count-badge">
        <%= count %> students
    </span>

</h2>

<h4 style="color:#7f8c8d; margin-top:-10px">
    WebCapstone — Priya's Registry
</h4>

<% if (students == null || students.isEmpty()) { %>

<div class="empty-msg">

    <p>📭 No students registered yet.</p>

    <p>
        Add your first student using the registration form.
    </p>

</div>

<% } else { %>

<table>

    <thead>

    <tr>

        <th>ID</th>
        <th>Name</th>
        <th>Department</th>
        <th>Course</th>
        <th>Action</th>

    </tr>

    </thead>

    <tbody>

    <%
        for (PriyaStudent s : students) {
    %>

    <tr>

        <td><%= s.getId() %></td>

        <td><%= s.getName() %></td>

        <td><%= s.getDepartment() %></td>

        <td><%= s.getCourse() %></td>

        <td>

            <a class="btn-delete"
               href="<%= request.getContextPath() %>/students?delete=<%= s.getId() %>"
               onclick="return confirm('Delete <%= s.getName() %>?')">

                🗑 Delete

            </a>

        </td>

    </tr>

    <%
        }
    %>

    </tbody>

</table>

<% } %>

<br>

<a class="nav-link"
   href="<%= request.getContextPath() %>/index.jsp">

    ← Register Another Student

</a>

</body>
</html>