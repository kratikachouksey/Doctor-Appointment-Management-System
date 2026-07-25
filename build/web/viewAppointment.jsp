<%@page import="java.sql.*"%>
<%@page import="com.hospital.servlet.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>View Appointments</title>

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

<div class="table-container">

<h2>Appointments List</h2>

<table border="1">

<tr>
    <th>Appointment ID</th>
    <th>Patient ID</th>
    <th>Doctor ID</th>
    <th>Appointment Date</th>
    <th>Action</th>
</tr>

<%
try{

Connection con = DBConnection.getConnection();

Statement st = con.createStatement();

ResultSet rs = st.executeQuery("SELECT * FROM appointments");

while(rs.next()){
%>

<tr>

<td><%=rs.getInt("appointment_id")%></td>

<td><%=rs.getInt("patient_id")%></td>

<td><%=rs.getInt("doctor_id")%></td>

<td><%=rs.getDate("appointment_date")%></td>

<td>

<a href="CancelAppointmentServlet?id=<%=rs.getInt("appointment_id")%>">
        <button>Cancel</button>

</a>

</td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}
%>

</table>

</div>

</body>
</html>