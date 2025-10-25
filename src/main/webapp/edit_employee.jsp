<%@ page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Employee</title>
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
            max-width: 800px;
            margin: 0 auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        h1 {
            color: #333;
            margin-bottom: 30px;
            text-align: center;
            border-bottom: 3px solid #4CAF50;
            padding-bottom: 15px;
        }
        
        form {
            width: 100%;
        }
        
        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        
        .form-group {
            flex: 1;
            display: flex;
            flex-direction: column;
        }
        
        .form-group.full-width {
            flex: 1 1 100%;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
            font-size: 14px;
        }
        
        label span {
            color: red;
        }
        
        input[type="text"],
        input[type="email"],
        input[type="date"],
        input[type="number"],
        textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 14px;
            transition: border-color 0.3s;
        }
        
        input:focus,
        textarea:focus {
            outline: none;
            border-color: #4CAF50;
            box-shadow: 0 0 5px rgba(76, 175, 80, 0.2);
        }
        
        textarea {
            resize: vertical;
            min-height: 80px;
            font-family: Arial, sans-serif;
        }
        
        .btn-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            justify-content: center;
        }
        
        button {
            padding: 12px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: all 0.3s;
            min-width: 150px;
        }
        
        .btn-update {
            background-color: #4CAF50;
            color: white;
        }
        
        .btn-update:hover {
            background-color: #45a049;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
        
        .btn-cancel {
            background-color: #f44336;
            color: white;
        }
        
        .btn-cancel:hover {
            background-color: #da190b;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.2);
        }
        
        .required {
            color: red;
            font-size: 12px;
            margin-top: 5px;
        }
        
        @media screen and (max-width: 768px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }
            
            .container {
                padding: 20px;
            }
            
            .btn-group {
                flex-direction: column;
            }
            
            button {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>✏️ Edit Employee Details</h1>
        
        <form action="edit" method="post" onsubmit="return validateForm()">
            <input type="hidden" name="id" value="<%= request.getAttribute("id") %>">
            
            <div class="form-row">
                <div class="form-group">
                    <label>Employee ID <span>*</span></label>
                    <input type="text" name="emp_id" id="emp_id" value="<%= request.getAttribute("emp_id") %>" required>
                </div>
                
                <div class="form-group">
                    <label>Full Name <span>*</span></label>
                    <input type="text" name="name" id="name" value="<%= request.getAttribute("name") %>" required>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label>Department <span>*</span></label>
                    <input type="text" name="department" id="department" value="<%= request.getAttribute("department") %>" required>
                </div>
                
                <div class="form-group">
                    <label>Designation <span>*</span></label>
                    <input type="text" name="designation" id="designation" value="<%= request.getAttribute("designation") %>" required>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label>Date of Joining <span>*</span></label>
                    <input type="date" name="doj" id="doj" value="<%= request.getAttribute("doj") %>" required>
                </div>
                
                <div class="form-group">
                    <label>Salary <span>*</span></label>
                    <input type="number" name="salary" id="salary" value="<%= request.getAttribute("salary") %>" step="0.01" min="0" required>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group">
                    <label>Email <span>*</span></label>
                    <input type="email" name="email" id="email" value="<%= request.getAttribute("email") %>" required>
                </div>
                
                <div class="form-group">
                    <label>Phone <span>*</span></label>
                    <input type="text" name="phone" id="phone" value="<%= request.getAttribute("phone") %>" pattern="[0-9]{10}" maxlength="10" required>
                    <small class="required">10 digits required</small>
                </div>
            </div>
            
            <div class="form-row">
                <div class="form-group full-width">
                    <label>Address <span>*</span></label>
                    <textarea name="address" id="address" required><%= request.getAttribute("address") %></textarea>
                </div>
            </div>
            
            <div class="btn-group">
                <button type="submit" class="btn-update">💾 Update Employee</button>
                <button type="button" class="btn-cancel" onclick="window.location.href='view'">❌ Cancel</button>
            </div>
        </form>
    </div>
    
    <script>
        function validateForm() {
            const phone = document.getElementById('phone').value;
            const salary = document.getElementById('salary').value;
            
            // Validate phone number
            if (phone.length !== 10 || isNaN(phone)) {
                alert('Phone number must be exactly 10 digits!');
                return false;
            }
            
            // Validate salary
            if (parseFloat(salary) <= 0) {
                alert('Salary must be greater than 0!');
                return false;
            }
            
            return confirm('Are you sure you want to update this employee?');
        }
    </script>
</body>
</html>
