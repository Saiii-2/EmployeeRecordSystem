<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Record System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
            padding: 20px;
        }
        
        .container {
            max-width: 1400px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        h1 {
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .search-container {
            flex: 1;
            max-width: 400px;
            position: relative;
        }
        
        .search-box {
            width: 100%;
            padding: 12px 40px 12px 15px;
            border: 2px solid #ddd;
            border-radius: 25px;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .search-box:focus {
            outline: none;
            border-color: #4CAF50;
            box-shadow: 0 0 8px rgba(76, 175, 80, 0.3);
        }
        
        .search-icon {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #666;
            font-size: 18px;
        }
        
        .controls {
            display: flex;
            gap: 10px;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .btn {
            display: inline-block;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            border: none;
            transition: background-color 0.3s;
        }
        
        .btn-add {
            background-color: #4CAF50;
            color: white;
        }
        
        .btn-add:hover {
            background-color: #45a049;
        }
        
        .employee-count {
            color: #666;
            font-size: 14px;
            font-weight: bold;
        }
        
        .message {
            padding: 12px 20px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-weight: bold;
            text-align: center;
        }
        
        .success {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .warning {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }
        
        .table-wrapper {
            overflow-x: auto;
            margin-top: 20px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
            vertical-align: middle;
        }
        
        th {
            background-color: #4CAF50;
            color: white;
            font-weight: bold;
            text-align: center;
        }
        
        td {
            text-align: center;
        }
        
        tbody tr:nth-child(even) {
            background-color: #f9f9f9;
        }
        
        tbody tr:hover {
            background-color: #f1f1f1;
        }
        
        .action-buttons {
            display: flex;
            flex-direction: row;
            gap: 8px;
            align-items: center;
            justify-content: center;
        }
        
        .action-link {
            text-decoration: none;
            padding: 6px 15px;
            border-radius: 3px;
            font-size: 13px;
            display: inline-block;
            min-width: 70px;
            text-align: center;
        }
        
        .btn-edit {
            background-color: #2196F3;
            color: white;
        }
        
        .btn-edit:hover {
            background-color: #0b7dda;
        }
        
        .btn-delete {
            background-color: #f44336;
            color: white;
        }
        
        .btn-delete:hover {
            background-color: #da190b;
        }
        
        .no-records {
            padding: 40px;
            text-align: center;
            color: #999;
            font-size: 18px;
        }
        
        .no-results {
            display: none;
            padding: 40px;
            text-align: center;
            color: #999;
            font-size: 18px;
        }
        
        @media screen and (max-width: 768px) {
            .header-section {
                flex-direction: column;
            }
            
            .search-container {
                max-width: 100%;
            }
            
            table {
                font-size: 12px;
            }
            
            th, td {
                padding: 8px;
            }
            
            .action-link {
                padding: 4px 10px;
                font-size: 11px;
                min-width: 60px;
            }
            
            .action-buttons {
                flex-direction: column;
                gap: 5px;
            }
        }
    </style>
    <script>
        function confirmDelete(empName) {
            return confirm('Are you sure you want to delete employee: ' + empName + '?');
        }
        
        function searchTable() {
            const input = document.getElementById('searchInput');
            const filter = input.value.toLowerCase();
            const table = document.getElementById('employeeTable');
            const tbody = table.getElementsByTagName('tbody')[0];
            const tr = tbody.getElementsByTagName('tr');
            let visibleCount = 0;
            
            for (let i = 0; i < tr.length; i++) {
                if (tr[i].classList.contains('no-records-row')) {
                    continue;
                }
                
                const td = tr[i].getElementsByTagName('td');
                let found = false;
                
                for (let j = 0; j < td.length - 1; j++) {
                    const txtValue = td[j].textContent || td[j].innerText;
                    if (txtValue.toLowerCase().indexOf(filter) > -1) {
                        found = true;
                        break;
                    }
                }
                
                if (found) {
                    tr[i].style.display = '';
                    visibleCount++;
                } else {
                    tr[i].style.display = 'none';
                }
            }
            
            const noResults = document.getElementById('noResults');
            if (visibleCount === 0 && filter !== '') {
                noResults.style.display = 'table-row';
            } else {
                noResults.style.display = 'none';
            }
            
            document.getElementById('visibleCount').textContent = visibleCount;
        }
    </script>
</head>
<body>
    <div class="container">
        <h1>🏢 Employee Record System</h1>
        
        <%
            String msg = request.getParameter("msg");
            if ("added".equals(msg)) {
        %>
            <div class="message success">✓ Employee added successfully!</div>
        <%
            } else if ("updated".equals(msg)) {
        %>
            <div class="message success">✓ Employee updated successfully!</div>
        <%
            } else if ("deleted".equals(msg)) {
        %>
            <div class="message success">✓ Employee deleted successfully!</div>
        <%
            } else if ("notfound".equals(msg)) {
        %>
            <div class="message warning">⚠ Employee not found!</div>
        <%
            } else if ("error".equals(msg)) {
        %>
            <div class="message error">✗ Error occurred. Please try again.</div>
        <%
            }
        %>
        
        <div class="header-section">
            <div class="search-container">
                <input type="text" 
                       id="searchInput" 
                       class="search-box" 
                       onkeyup="searchTable()" 
                       placeholder="🔍 Search by Name, ID, Department, Designation...">
                <span class="search-icon">🔍</span>
            </div>
            
            <div class="controls">
                <a href="add_employee.html" class="btn btn-add">➕ Add New Employee</a>
                <%
                    List<HashMap<String, String>> employees = (List<HashMap<String, String>>)request.getAttribute("employees");
                    int employeeCount = (employees != null) ? employees.size() : 0;
                %>
                <div class="employee-count">
                    Showing: <span id="visibleCount"><%= employeeCount %></span> / <%= employeeCount %> Employees
                </div>
            </div>
        </div>
        
        <div class="table-wrapper">
            <table id="employeeTable">
                <thead>
                    <tr>
                        <th>Employee ID</th>
                        <th>Name</th>
                        <th>Department</th>
                        <th>Designation</th>
                        <th>Salary</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                    if (employees != null && !employees.isEmpty()) {
                        for (HashMap<String, String> emp : employees) {
                    %>
                    <tr>
                        <td><%= emp.get("emp_id") %></td>
                        <td><%= emp.get("name") %></td>
                        <td><%= emp.get("department") %></td>
                        <td><%= emp.get("designation") %></td>
                        <td>₹<%= emp.get("salary") %></td>
                        <td><%= emp.get("phone") %></td>
                        <td><%= emp.get("email") %></td>
                        <td>
                            <div class="action-buttons">
                                <a href="edit?id=<%= emp.get("id") %>" class="action-link btn-edit">✏️ Edit</a>
                                <a href="delete?id=<%= emp.get("id") %>" 
                                   class="action-link btn-delete" 
                                   onclick="return confirmDelete('<%= emp.get("name") %>')">🗑️ Delete</a>
                            </div>
                        </td>
                    </tr>
                    <%
                        }
                    } else {
                    %>
                    <tr class="no-records-row">
                        <td colspan="8" class="no-records">
                            📋 No employees found. Click "Add New Employee" to add your first employee!
                        </td>
                    </tr>
                    <%
                    }
                    %>
                    <tr id="noResults" class="no-results">
                        <td colspan="8" class="no-records">
                            🔍 No employees match your search criteria. Try different keywords.
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
