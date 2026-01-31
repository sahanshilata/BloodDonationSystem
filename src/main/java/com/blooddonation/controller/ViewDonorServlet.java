package com.blooddonation.controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.blooddonation.dao.DonorDAO;
import com.blooddonation.model.Donor;

@WebServlet("/ViewDonorServlet")
public class ViewDonorServlet extends HttpServlet {

    private static final int PAGE_SIZE = 3; // 3 records per page

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ===== Get current page =====
        int page = 1;
        if (request.getParameter("page") != null) {
            try {
                page = Integer.parseInt(request.getParameter("page"));
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        // ===== Get search keyword (optional) =====
        String search = request.getParameter("search");
        if (search == null) {
            search = "";
        }

        // ===== Calculate offset =====
        int offset = (page - 1) * PAGE_SIZE;

        // ===== Get paginated and filtered donor list =====
        List<Donor> donorList = DonorDAO.getDonorsByPageAndSearch(offset, PAGE_SIZE, search);

        // ===== Get total donors count (with search) =====
        int totalDonors = DonorDAO.getSearchCount(search);

        // ===== Calculate total pages =====
        int totalPages = (int) Math.ceil((double) totalDonors / PAGE_SIZE);

        // ===== Set attributes for JSP =====
        request.setAttribute("donorList", donorList);
        request.setAttribute("currentPage", page);
        request.setAttribute("totalPages", totalPages);
        request.setAttribute("totalDonors", totalDonors);
        request.setAttribute("search", search);

        // ===== Forward to JSP =====
        request.getRequestDispatcher("donorList.jsp").forward(request, response);
    }
}
