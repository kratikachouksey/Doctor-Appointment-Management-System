<%@page import="java.sql.*"%>
<%@page import="com.hospital.servlet.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <title>View Patients</title>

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
        <li><a href="viewAppointments.jsp">Appointments List</a></li>
    </ul>

</nav>

<div class="table-container">

<h2>
<i class="fa-solid fa-users"></i>
Patients List
</h2>

<table>

<tr>

<th>Patient ID</th>
<th>Patient Name</th>
<th>Age</th>
<th>Action</th>

</tr>

<%

try{

Connection con=DBConnection.getConnection();

Statement st=con.createStatement();

ResultSet rs=st.executeQuery("SELECT * FROM patients");

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("patient_id")%></td>

<td><%=rs.getString("name")%></td>

<td><%=rs.getInt("age")%></td>

<td>

<a class="cancel-btn"
href="<%=request.getContextPath()%>/DeletePatientServlet?id=<%=rs.getInt("patient_id")%>">

Delete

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