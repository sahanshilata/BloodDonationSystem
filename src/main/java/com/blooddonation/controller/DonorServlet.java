package com.blooddonation.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.blooddonation.dao.DonorDAO;
import com.blooddonation.model.Donor;

@WebServlet("/DonorServlet")
public class DonorServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        try {
            // ===== Get parameters =====
            String name = request.getParameter("name");
            String bloodGroup = request.getParameter("bloodGroup");
            int age = Integer.parseInt(request.getParameter("age"));
            String gender = request.getParameter("gender");
            String city = request.getParameter("city");
            double weight = Double.parseDouble(request.getParameter("weight"));
            double height = Double.parseDouble(request.getParameter("height"));
            String phone = request.getParameter("phone");
            String email = request.getParameter("email");
            String disease = request.getParameter("disease");

            // ===== Create Donor object =====
            Donor donor = new Donor();
            donor.setName(name);
            donor.setBloodGroup(bloodGroup);
            donor.setAge(age);
            donor.setGender(gender);
            donor.setCity(city);
            donor.setWeight(weight);
            donor.setHeight(height);
            donor.setPhone(phone);
            donor.setEmail(email);
            donor.setDisease(disease);

            // ===== Save donor =====
            boolean status = DonorDAO.addDonor(donor);

            // ===== Stay on same JSP =====
            if (status) {
                response.sendRedirect("register.jsp?success=1");
            } else {
                response.sendRedirect("register.jsp?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("register.jsp?error=1");
        }
    }
}
