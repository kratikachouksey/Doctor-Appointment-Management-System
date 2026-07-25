package com.hospital.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DeletePatientServlet")
public class DeletePatientServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            Connection con = DBConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(
                "DELETE FROM patients WHERE patient_id=?");

            ps.setInt(1, id);

            ps.executeUpdate();

            response.sendRedirect("viewPatients.jsp");

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}