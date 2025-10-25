package com.employee.servlets;

import com.employee.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

public class AddEmployeeServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String empId = request.getParameter("emp_id");
        String name = request.getParameter("name");
        String dept = request.getParameter("department");
        String desig = request.getParameter("designation");
        String doj = request.getParameter("doj");
        String salary = request.getParameter("salary");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        String sql = "INSERT INTO employees (emp_id, name, department, designation, doj, salary, email, phone, address) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, empId);
            ps.setString(2, name);
            ps.setString(3, dept);
            ps.setString(4, desig);
            ps.setString(5, doj);
            ps.setString(6, salary);
            ps.setString(7, email);
            ps.setString(8, phone);
            ps.setString(9, address);
            ps.executeUpdate();
            ps.close();
            conn.close();
            response.sendRedirect("view?msg=added");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view?msg=error");
        }
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        resp.sendRedirect("view");
    }
}
