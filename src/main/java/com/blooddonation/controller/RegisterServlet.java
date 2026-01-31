package com.blooddonation.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.blooddonation.dao.DonorDAO;
import com.blooddonation.model.Donor;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ===== Get parameters from form =====
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String city = request.getParameter("city");
        String bloodGroup = request.getParameter("bloodGroup");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String weightStr = request.getParameter("weight");
        String heightStr = request.getParameter("height");
        String disease = request.getParameter("disease");

        // ===== Convert numeric fields safely =====
        int age = 0;
        double weight = 0;
        double height = 0;

        try {
            age = Integer.parseInt(ageStr);
        } catch (NumberFormatException e) {
            age = 0;
        }

        try {
            weight = Double.parseDouble(weightStr);
        } catch (NumberFormatException e) {
            weight = 0.0;
        }

        try {
            height = Double.parseDouble(heightStr);
        } catch (NumberFormatException e) {
            height = 0.0;
        }

        // ===== Create Donor object =====
        Donor donor = new Donor();
        donor.setName(name);
        donor.setEmail(email);
        donor.setPhone(phone);
        donor.setCity(city);
        donor.setBloodGroup(bloodGroup);
        donor.setAge(age);
        donor.setGender(gender);
        donor.setWeight(weight);
        donor.setHeight(height);
        donor.setDisease(disease);

        // ===== Save donor =====
        boolean status = DonorDAO.addDonor(donor);

        // ===== Redirect based on success/failure =====
        if (status) {
            response.sendRedirect("register.jsp?success=1");
        } else {
            response.sendRedirect("register.jsp?error=1");
        }
    }
}
