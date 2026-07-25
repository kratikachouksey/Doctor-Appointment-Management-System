/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.hospital.servlet;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.sql.PreparedStatement;


@WebServlet(name = "AddDoctorServlet", urlPatterns = {"/AddDoctorServlet"})
public class AddDoctorServlet extends HttpServlet {

      @Override
      protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {  
      
          response.getWriter().println("Servlet Running......");
      }
 
      @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
       
            /* TODO output your page here. You may use following sample code. */
            String  doctorName = request.getParameter("doctorName");
            response.setContentType("text/html");
            PrintWriter out=response.getWriter();
            out.println("<h2>Doctor Name :"+doctorName+"</h2>");
            int doctorId=Integer.parseInt(request.getParameter("doctorId"));
            String specialization=request.getParameter("specialization");
            try{
            Connection con=DBConnection.getConnection();
            
            PreparedStatement ps=con.prepareStatement("INSERT INTO doctors(doctor_id,name,specialization)VALUES (?,?,?)"
            );
            
                    ps.setInt(1,doctorId);
                    ps.setString(2,doctorName);
                    ps.setString(3,specialization);
                    
                    int rows =ps.executeUpdate();
                    
                    if(rows>0){
                    if(rows > 0){

    request.getSession().setAttribute("success", "Doctor Added Successfully!");

    response.sendRedirect("addDoctor.jsp");
}                        
                    }
            }catch(Exception e){
                  e.printStackTrace();
                  out.println(e.getMessage());
            }
        
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
