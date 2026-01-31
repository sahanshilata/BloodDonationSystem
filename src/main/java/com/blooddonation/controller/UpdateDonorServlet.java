package com.blooddonation.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.blooddonation.dao.DonorDAO;
import com.blooddonation.model.Donor;

@WebServlet("/UpdateDonorServlet")
public class UpdateDonorServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ===== Get ID =====
        int id = Integer.parseInt(request.getParameter("id"));

        // ===== Get all parameters =====
        String name = request.getParameter("name");
        String bloodGroup = request.getParameter("bloodGroup");
        String phone = request.getParameter("phone");
        String city = request.getParameter("city");
        String ageStr = request.getParameter("age");
        String gender = request.getParameter("gender");
        String weightStr = request.getParameter("weight");
        String heightStr = request.getParameter("height");
        String disease = request.getParameter("disease");
        String email = request.getParameter("email");

        // ===== Convert numeric fields =====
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
        donor.setId(id);
        donor.setName(name);
        donor.setBloodGroup(bloodGroup);
        donor.setPhone(phone);
        donor.setCity(city);
        donor.setAge(age);
        donor.setGender(gender);
        donor.setWeight(weight);
        donor.setHeight(height);
        donor.setDisease(disease);
        donor.setEmail(email);

        // ===== Update donor =====
        boolean status = DonorDAO.updateDonor(donor);

        // ===== Redirect =====
        if (status) {
            response.sendRedirect("adminDashboard.jsp?success=1");
        } else {
            response.sendRedirect("adminDashboard.jsp?error=1");
        }
    }
}
