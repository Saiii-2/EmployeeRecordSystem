package com.employee.servlets;

import com.employee.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

public class EditEmployeeServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        
        if (id == null || id.trim().isEmpty()) {
            response.sendRedirect("view?msg=error");
            return;
        }
        
        String sql = "SELECT * FROM employees WHERE id = ?";
        
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, Integer.parseInt(id));
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                request.setAttribute("id", rs.getInt("id"));
                request.setAttribute("emp_id", rs.getString("emp_id"));
                request.setAttribute("name", rs.getString("name"));
                request.setAttribute("department", rs.getString("department"));
                request.setAttribute("designation", rs.getString("designation"));
                request.setAttribute("doj", rs.getDate("doj"));
                request.setAttribute("salary", rs.getDouble("salary"));
                request.setAttribute("email", rs.getString("email"));
                request.setAttribute("phone", rs.getString("phone"));
                request.setAttribute("address", rs.getString("address"));
                
                request.getRequestDispatcher("edit_employee.jsp").forward(request, response);
            } else {
                response.sendRedirect("view?msg=notfound");
            }
            
            rs.close();
            ps.close();
            conn.close();
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view?msg=error");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String id = request.getParameter("id");
        String empId = request.getParameter("emp_id");
        String name = request.getParameter("name");
        String dept = request.getParameter("department");
        String desig = request.getParameter("designation");
        String doj = request.getParameter("doj");
        String salary = request.getParameter("salary");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        
        String sql = "UPDATE employees SET emp_id=?, name=?, department=?, designation=?, doj=?, salary=?, email=?, phone=?, address=? WHERE id=?";
        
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
            ps.setInt(10, Integer.parseInt(id));
            
            int rows = ps.executeUpdate();
            
            ps.close();
            conn.close();
            
            if (rows > 0) {
                response.sendRedirect("view?msg=updated");
            } else {
                response.sendRedirect("view?msg=error");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view?msg=error");
        }
    }
}
