package com.blooddonation.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.blooddonation.dao.UserDAO;
import com.blooddonation.model.User;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = UserDAO.loginUser(email, password);

//        if (user != null) {
//            HttpSession session = request.getSession();
//            session.setAttribute("currentUser", user);
//
//            if ("admin".equals(user.getRole())) {
//                response.sendRedirect("adminDashboard.jsp");
//            } else {
//                response.sendRedirect("index.jsp");
//            }
//
//        } else {
//            response.sendRedirect("login.jsp?error=1");
//        }
        
        
//        if (user != null) {
//            HttpSession session = request.getSession();
//            session.setAttribute("currentUser", user);
//
//            if ("admin".equalsIgnoreCase(user.getRole().trim())) {
//                response.sendRedirect(request.getContextPath() + "/adminDashboard.jsp");
//            } else {
//                response.sendRedirect(request.getContextPath() + "/index.jsp");
//            }
//        } else {
//            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
//        }
        
        if (user != null) {

            HttpSession session = request.getSession();
            session.setAttribute("currentUser", user);

            String role = user.getRole();   // 👈 store first

            if (role != null && role.equalsIgnoreCase("admin")) {
                response.sendRedirect(request.getContextPath() + "/adminDashboard.jsp");
            } else {
                response.sendRedirect(request.getContextPath() + "/index.jsp");
            }

        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=1");
        }


    }
}