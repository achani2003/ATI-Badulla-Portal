<%@page import="java.sql.*"%>
<%@page import="com.ati.db.DBConnection"%>

<%
    if(session.getAttribute("admin")==null){
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Courses</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body{
            background:#f4f6f9;
        }

        /* SIDEBAR */
        .sidebar{
            width:250px;
            height:100vh;
            position:fixed;
            background:#0f172a;
            padding-top:20px;
        }

        .sidebar h2{
            color:white;
            text-align:center;
            margin-bottom:30px;
            font-weight:bold;
        }

        .sidebar a{
            display:block;
            color:#cbd5e1;
            padding:15px 25px;
            text-decoration:none;
            font-size:16px;
            transition:0.3s;
        }

        .sidebar a:hover{
            background:#1e293b;
            color:white;
            padding-left:35px;
        }

        /* MAIN CONTENT */
         .main{
            margin-left:250px;
        }

        .topbar{
            background:white;
            padding:20px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            box-shadow:0 2px 10px rgba(0,0,0,0.1);
        }

        .topbar h3{
            margin:0;
            color:#0f172a;
        }

        /* CARD */
        .card{
            border:none;
            border-radius:15px;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
        }

        .table th{
            background:#0d6efd;
            color:white;
        }

    </style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h2>ATI ADMIN</h2>

    <a href="dashboard.jsp">Dashboard</a>
    <a href="manageCourses.jsp">Manage Courses</a>
    <a href="manageNotices.jsp">Manage Notices</a>
    <a href="manageGallery.jsp">Manage Gallery</a>
    <a href="manageResults.jsp">Manage Results</a>
    <a href="../index.jsp">View Website</a>
    <a href="../LogoutServlet">Logout</a>

</div>

<!-- MAIN -->
<div class="main">

    <!-- TOPBAR -->
    <div class="topbar">

        <h4>ATI Badulla Dashboard</h4>

        <div>
            Welcome :
            <b><%= session.getAttribute("admin") %></b>
        </div>

    </div>

    <!-- CONTENT CARD -->
    <div class="card">

        <div class="card-header bg-primary text-white">
            <h4>Course Management</h4>
        </div>

        <div class="card-body">

            <!-- ADD COURSE -->
            <form action="../AddCourseServlet" method="post">

                <div class="mb-3">
                    <label>Course Name</label>
                    <input type="text" name="course_name" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label>Duration</label>
                    <input type="text" name="duration" class="form-control" required>
                </div>

                <div class="mb-3">
                    <label>Description</label>
                    <textarea name="description" class="form-control" rows="3" required></textarea>
                </div>

                <button class="btn btn-success">Add Course</button>

            </form>

            <hr>

            <!-- TABLE -->
            <h5>All Courses</h5>

            <div class="table-responsive">

                <table class="table table-bordered table-hover mt-3">

                    <tr>
                        <th>ID</th>
                        <th>Course Name</th>
                        <th>Duration</th>
                        <th>Description</th>
                        <th>Action</th>
                    </tr>

                    <%
                        try{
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
                        <td>
                            <a href="../DeleteCourseServlet?id=<%= rs.getInt("id") %>"
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Delete this course?')">
                                Delete
                            </a>
                        </td>
                    </tr>

                    <%
                            }
                        }catch(Exception e){
                            e.printStackTrace();
                        }
                    %>

                </table>

            </div>

        </div>

    </div>

</div>

</body>
</html>