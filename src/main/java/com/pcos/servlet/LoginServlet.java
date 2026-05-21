package com.pcos.servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.pcos.util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Connection con = DBConnection.getConnection();

         // Check if user exists
            String checkQuery = "SELECT * FROM customers WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(checkQuery);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            HttpSession session = request.getSession();
            if(rs.next()) {
                // User exists → login
                session.setAttribute("userEmail", email);
                response.sendRedirect("pcosInfo.jsp");
            } else {
            	// Insert new user
            	String insertQuery = "INSERT INTO customers(email, password) VALUES(?, ?)";
                PreparedStatement psInsert = con.prepareStatement(insertQuery);
                psInsert.setString(1, email);
                psInsert.setString(2, password);
                psInsert.executeUpdate();

                session.setAttribute("userEmail", email);
                response.sendRedirect("pcosInfo.jsp");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error: " + e.getMessage() + "</h3>");
        }
    }
}