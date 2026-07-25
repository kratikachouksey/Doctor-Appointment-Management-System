<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Add Appointment</title>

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
        <li><a href="viewAppointment.jsp">View Appointments</a></li>
    </ul>

</nav>

<div class="form-container">

    <div class="form-card">

        <h2>Add Appointment</h2>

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

        <form action="<%=request.getContextPath()%>/AddAppointmentServlet" method="post">

            <input type="number"
                   name="appointmentId"
                   placeholder="Appointment ID"
                   required>

            <input type="number"
                   name="patientId"
                   placeholder="Patient ID"
                   required>

            <input type="number"
                   name="doctorId"
                   placeholder="Doctor ID"
                   required>

            <input type="date"
                   name="appointmentDate"
                   required>

            <button type="submit">
                Add Appointment
            </button>

        </form>

    </div>

</div>

</body>
</html>