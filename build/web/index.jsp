<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Doctor Appointment System</title>
    <link rel="stylesheet" href="<%=request.getContextPath()%>/style.css">

    <link rel ="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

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
    <section class="hero">
        <div class="hero-text">
            <h1>Doctor Appointment Management System</h1>
            <p>
                Manage Doctors, Patients and Appointments efficiency through a modern  healthcare platform.
            </p>
            <button ><a href="addDoctor.html" class="btn">Get Started</a></button>
        </div>
        <div class="hero-image">
            <i class="fa-solid fa-user-doctor doctor-icon"></i>
        </div>
    </section>

    <section class="cards">
        <a href="addDoctor.html" class="card">
            <i class="fa-solid fa-user-doctor"></i>
            <h3>Doctors Management</h3>
            <p>Add ,view & Manage Doctors </p>
        </a>

        <a href="addPatient.html" class="card">
            <i class="fa-solid fa-users"></i>
            <h3>Patient Management</h3>
            <p>Add & Manage Patient Records</p>
        </a>

        <a href="bookAppointment.html" class="card">
            <i class="fa-solid fa-calendar-check"></i>
            <h3>Appointment Booking</h3>
            <p>Schedule & Track Appointment</p>
        </a>
        <a href="cancelAppointment.html" class="card">
            <i class="fa-solid fa-ban"></i>
            <h3>Cancel Appointment</h3>
            <p>Remove Existing Booking</p>
        </a>
        <a href="viewAppointment.html" class="card">
            <i class="fa-solid fa-table"></i>
            <h3>View Appointments</h3>
            <p>See All Booked Appointments</p>
        </a>
        
    </section>
    <div class="stats">
        <div class="stat-box">
            <h3>50+</h3>
            <p>Doctors</p>
        </div>
    
        <div class="stat-box">
            <h3>500+</h3>
            <p>Patients</p>
        </div>
    
        <div class="stat-box">
            <h3>1000+</h3>
            <p>Appointments</p>
        </div>
    </div>
    <footer>
        <p>© 2026 HealthCare Hub | All Rights Reserved</p>
    </footer>
</body>
</html>