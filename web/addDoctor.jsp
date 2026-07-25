
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<link rel="stylesheet" href="<%=request.getContextPath()%>/style.css">
<!DOCTYPE html>
<html lang="en">
<head>

    <title> Add Doctor</title>
</head>
<body>
    <nav>
        <div class="logo">🏥 
            <i class="fa-solid fa-hospital"></i>
            HealthCare Hub

        </div>
        <ul>
            <li><a href="dashboard.jsp">Home</a></li>
            <li><a href="addDoctor.jsp">Doctors</a></li>
            <li><a href="addPatient.jsp">Patients</a></li>
            <li><a href="addAppointment.jsp">Appointments</a></li>
            <li><a href="viewAppointment.jsp">View Appointments</a></li>
        </ul>
    </nav>
   <div class="form-container">

    <div class="form-card">
        <h2>Add Doctor</h2>
        <%
String success = (String)session.getAttribute("success");

if(success != null){
%>

<div class="success-msg">
    <%=success%>
</div>

<%
session.removeAttribute("success");
}
%>
<form action="<%=request.getContextPath()%>/AddDoctorServlet" method="post">
            <input type="number"
                   name="doctorId"
                   placeholder="Doctor Id"
                   required>
        
            <input type="text"
                   name="doctorName"
                   placeholder="Doctor Name"
                   required>
        
            <input type="text"
                   name="specialization"
                   placeholder="Specialization"
                   required>
        
            <button type="submit">
                Add Doctor
            </button>
        
        </form>

    </div>

   </div>
</body>
</html>