<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <title>Add Patient</title>

    <link rel="stylesheet" href="<%=request.getContextPath()%>/style.css">

    <link rel="stylesheet"
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>

<body>

<nav>

    <div class="logo">
        <i class="fa-solid fa-hospital"></i>
        HealthCare Hub
    </div>

    <ul>
        <li><a href="dashboard.jsp">Home</a></li>
        <li><a href="addDoctor.jsp">Doctors</a></li>
        <li><a href="addPatient.jsp">Patients</a></li>
        <li><a href="addAppointment.jsp">Appointments</a></li>
        <li><a href="viewAppointments.jsp">View Appointments</a></li>
    </ul>

</nav>

<div class="form-container">

    <div class="form-card">

        <h2>Add Patient</h2>
        <%
String success=(String)session.getAttribute("success");

if(success!=null){
%>

<div class="success-msg">
    <%=success%>
</div>

<%
session.removeAttribute("success");
}
%>

<form action="<%=request.getContextPath()%>/AddPatientServlet" method="post">

    <input type="number"
           name="patientId"
           placeholder="Patient ID"
           required>

    <input type="text"
           name="patientName"
           placeholder="Patient Name"
           required>

    <input type="number"
           name="age"
           placeholder="Age"
           required>

    <button type="submit">
        Add Patient
    </button>

</form>

    </div>

</div>

</body>
</html>