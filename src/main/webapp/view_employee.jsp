<%@ page import="java.sql.*" %>
<%@ page import="com.employee.utils.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Employees</title>
    <style>
        body { font-family: Arial; background: #f4f4f4; padding: 20px; }
        table { width: 100%; border-collapse: collapse; background: white; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: center; }
        th { background: #4CAF50; color: white; }
        a.button { padding: 5px 10px; background: #4CAF50; color: white; text-decoration: none; border-radius: 5px; }
    </style>
</head>
<body>
<h2>All Employees</h2>
<a href="add_employee.html" class="button">Add New Employee</a>
<br><br>
<table>
<tr>
    <th>ID</th>
    <th>Emp ID</th>
    <th>Name</th>
    <th>Dept</th>
    <th>Designation</th>
    <th>Salary</th>
    <th>Action</th>
</tr>

<%
try {
    Connection conn = DBConnection.getConnection();
    PreparedStatement ps = conn.prepareStatement("SELECT * FROM employees");
    ResultSet rs = ps.executeQuery();
    while (rs.next()) {
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("emp_id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("department") %></td>
    <td><%= rs.getString("designation") %></td>
    <td><%= rs.getDouble("salary") %></td>
    <td>
        <a href="edit?id=<%=rs.getInt("id")%>" class="button">Edit</a>
        <a href="delete?id=<%=rs.getInt("id")%>" class="button" style="background:red;">Delete</a>
    </td>
</tr>
<%
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>
</table>
</body>
</html>
