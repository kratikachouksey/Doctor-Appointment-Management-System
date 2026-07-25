<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Doctor Management System</title>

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
        <li><a href="viewAppointment.jsp">View</a></li>
        <li><a href="login.jsp">Logout</a></li>
    </ul>
</nav>

<section class="hero">

    <div class="hero-text">
        <h1>Doctor Appointment  Management System</h1>

        <p>
                       Manage Doctors, Patients and Appointments efficiency through a modern  healthcare platform.

        </p>
        
                    <button ><a href="addDoctor.jsp" class="btn">Get Started</a></button>


    </div>

    <div class="hero-image">
        <i class="fa-solid fa-user-doctor doctor-icon"></i>
    </div>

</section>

<section class="cards">

    <a href="addDoctor.jsp" class="card">
        <i class="fa-solid fa-user-doctor"></i>
        <h3>Add Doctor</h3>
        <p>Register New Doctor</p>
    </a>

    <a href="viewDoctors.jsp" class="card">
        <i class="fa-solid fa-stethoscope"></i>
        <h3>View Doctors</h3>
        <p>Manage Doctors</p>
    </a>

    <a href="addPatient.jsp" class="card">
        <i class="fa-solid fa-user"></i>
        <h3>Add Patient</h3>
        <p>Register Patient</p>
    </a>

    <a href="viewPatients.jsp" class="card">
        <i class="fa-solid fa-users"></i>
        <h3>View Patients</h3>
        <p>Manage Patient Records</p>
    </a>

    <a href="addAppointment.jsp" class="card">
        <i class="fa-solid fa-calendar-check"></i>
        <h3>Book Appointment</h3>
        <p>Create Appointment</p>
    </a>

    <a href="viewAppointments.jsp" class="card">
        <i class="fa-solid fa-table"></i>
        <h3>View Appointments</h3>
        <p>Manage Appointments</p>
    </a>

</section>

<div class="stats">

    <div class="stat-box">
        <h3>Doctors</h3>
        <p>Manage Records</p>
    </div>

    <div class="stat-box">
        <h3>Patients</h3>
        <p>Manage Records</p>
    </div>

    <div class="stat-box">
        <h3>Appointments</h3>
        <p>Manage Records</p>
    </div>

</div>

<footer>
    <p>© 2026 HealthCare Hub | All Rights Reserved</p>
</footer>

</body>
</html>