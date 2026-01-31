package com.blooddonation.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.blooddonation.dao.DonorDAO;

@WebServlet("/DeleteDonorServlet")
public class DeleteDonorServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);

                boolean deleted = DonorDAO.deleteDonor(id);

                if (deleted) {
                    // Successfully deleted
                    response.sendRedirect("adminDashboard.jsp?msg=deleted");
                } else {
                    // Donor not found or deletion failed
                    response.sendRedirect("adminDashboard.jsp?msg=error");
                }

            } catch (NumberFormatException e) {
                // Invalid id parameter
                response.sendRedirect("adminDashboard.jsp?msg=invalid_id");
            }
        } else {
            // id parameter missing
            response.sendRedirect("adminDashboard.jsp?msg=no_id");
        }
    }

    // Optional: handle POST as well if needed
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
