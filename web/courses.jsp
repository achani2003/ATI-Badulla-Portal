<%@page import="java.sql.*"%>
<%@page import="com.ati.db.DBConnection"%>

<!DOCTYPE html>
<html>
<head>
    <title>Courses</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  
</head>
<body>

<jsp:include page="navbar.jsp" />

<div class="container mt-5">

    <h2>Courses</h2>

    <table class="table table-bordered">

        <tr>
            <th>ID</th>
            <th>Course</th>
            <th>Duration</th>
            <th>Description</th>
        </tr>

        <%
            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("SELECT * FROM courses");

            while(rs.next()){
        %>

        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("course_name") %></td>
            <td><%= rs.getString("duration") %></td>
            <td><%= rs.getString("description") %></td>
        </tr>

        <%
            }
        %>

    </table>

</div>

</body>
</html>