package com.employee.servlets;

import com.employee.utils.DBConnection;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

public class ViewEmployeeServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        List<HashMap<String, String>> list = new ArrayList<>();
        String sql = "SELECT * FROM employees ORDER BY id ASC";
        
        try {
            Connection conn = DBConnection.getConnection();
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                HashMap<String, String> m = new HashMap<>();
                m.put("id", String.valueOf(rs.getInt("id")));
                m.put("emp_id", rs.getString("emp_id"));
                m.put("name", rs.getString("name"));
                m.put("department", rs.getString("department"));
                m.put("designation", rs.getString("designation"));
                m.put("doj", String.valueOf(rs.getDate("doj")));
                m.put("salary", String.valueOf(rs.getDouble("salary")));
                m.put("email", rs.getString("email"));
                m.put("phone", rs.getString("phone"));
                m.put("address", rs.getString("address"));
                list.add(m);
            }
            
            rs.close();
            ps.close();
            conn.close();
            
            request.setAttribute("employees", list);
            request.getRequestDispatcher("employee_list.jsp").forward(request, response);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("text/html");
            response.getWriter().println("<h1>Error</h1>");
            response.getWriter().println("<p>Database Error: " + e.getMessage() + "</p>");
        }
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doGet(request, response);
    }
}
