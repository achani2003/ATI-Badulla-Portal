<%@page import="java.sql.*"%>
<%@page import="com.ati.db.DBConnection"%>

<%
    if(session.getAttribute("admin") == null){
        response.sendRedirect("../login.jsp");
        return;
    }

    int totalCourses = 0;
    int totalNotices = 0;
    int totalGallery = 0;
    int totalResults = 0;

    try{

        Connection con = DBConnection.getConnection();

        Statement st = con.createStatement();

        ResultSet rs1 = st.executeQuery("SELECT COUNT(*) FROM courses");
        if(rs1.next()){
            totalCourses = rs1.getInt(1);
        }

        ResultSet rs2 = st.executeQuery("SELECT COUNT(*) FROM notices");
        if(rs2.next()){
            totalNotices = rs2.getInt(1);
        }

        ResultSet rs3 = st.executeQuery("SELECT COUNT(*) FROM gallery");
        if(rs3.next()){
            totalGallery = rs3.getInt(1);
        }

        ResultSet rs4 = st.executeQuery("SELECT COUNT(*) FROM results");
        if(rs4.next()){
            totalResults = rs4.getInt(1);
        }

    }catch(Exception e){
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>

    <title>ATI Badulla Admin Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            background:#f1f5f9;
            font-family:Arial, Helvetica, sans-serif;
        }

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

        .content{
            padding:30px;
        }

        .dashboard-title{
            margin-bottom:25px;
            font-weight:bold;
            color:#0f172a;
        }

        .card-box{
            border-radius:15px;
            padding:25px;
            color:white;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
            transition:0.3s;
        }

        .card-box:hover{
            transform:translateY(-5px);
        }

        .card-box h5{
            font-size:18px;
            margin-bottom:10px;
        }

        .card-box h1{
            font-size:45px;
            font-weight:bold;
        }

        .bg1{
            background:linear-gradient(45deg,#2563eb,#3b82f6);
        }

        .bg2{
            background:linear-gradient(45deg,#059669,#10b981);
        }

        .bg3{
            background:linear-gradient(45deg,#d97706,#f59e0b);
        }

        .bg4{
            background:linear-gradient(45deg,#dc2626,#ef4444);
        }

        .recent-card{
            background:white;
            border-radius:15px;
            padding:20px;
            margin-top:30px;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
        }

        .table th{
            background:#0f172a;
            color:white;
        }

        .welcome-box{
            background:linear-gradient(45deg,#0f172a,#1e293b);
            color:white;
            padding:30px;
            border-radius:15px;
            margin-bottom:30px;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
        }

        .welcome-box h2{
            font-weight:bold;
        }

    </style>

</head>

<body>

<!-- Sidebar -->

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

<!-- Main Content -->

<div class="main">

    <!-- Topbar -->

    <div class="topbar">

        <h3>ATI Badulla Dashboard</h3>

        <h5>
            Welcome :
            <%= session.getAttribute("admin") %>
        </h5>

    </div>

    <!-- Content -->

    <div class="content">

        <!-- Welcome -->

        <div class="welcome-box">

            <h2>Welcome To ATI Badulla Admin Panel</h2>

            <p>
                Manage courses, notices, gallery images, and student results
                from this dashboard.
            </p>

        </div>

        <!-- Dashboard Cards -->

        <div class="row g-4">

            <!-- Courses -->

            <div class="col-md-3">

                <div class="card-box bg1">

                    <h5>Total Courses</h5>

                    <h1><%= totalCourses %></h1>

                    <a href="manageCourses.jsp"
                       class="btn btn-light mt-3">
                        Manage Courses
                    </a>

                </div>

            </div>
                    <br>

            <!-- Notices -->

            <div class="col-md-3">

                <div class="card-box bg2">

                    <h5>Total Notices</h5>

                    <h1><%= totalNotices %></h1>

                    <a href="manageNotices.jsp"
                       class="btn btn-light mt-3">
                        Manage Notices
                    </a>

                </div>

            </div>
                    <br>

            <!-- Gallery -->

            <div class="col-md-3">

                <div class="card-box bg3">

                    <h5>Total Images</h5>

                    <h1><%= totalGallery %></h1>

                    <a href="manageGallery.jsp"
                       class="btn btn-dark mt-3">
                        Manage Gallery
                    </a>

                </div>

            </div>
                    <br>

            <!-- Results -->

            <div class="col-md-3">

                <div class="card-box bg4">

                    <h5>Total Results</h5>

                    <h1><%= totalResults %></h1>

                    <a href="manageResults.jsp"
                       class="btn btn-light mt-3">
                        Manage Results
                    </a>

                </div>

            </div>

        </div>
                    <br>

        <!-- Recent Activities -->

        <div class="recent-card">

            <h3 class="mb-4">
                Recent Activities
            </h3>

            <table class="table table-bordered table-hover">

                <tr>
                    <th>ID</th>
                    <th>Activity</th>
                    <th>Status</th>
                    <th>Date</th>
                </tr>

                <tr>
                    <td>1</td>
                    <td>New Course Added</td>
                    <td>
                        <span class="badge bg-success">
                            Completed
                        </span>
                    </td>
                    <td>2026-05-12</td>
                </tr>

                <tr>
                    <td>2</td>
                    <td>Gallery Image Uploaded</td>
                    <td>
                        <span class="badge bg-primary">
                            Uploaded
                        </span>
                    </td>
                    <td>2026-05-12</td>
                </tr>

                <tr>
                    <td>3</td>
                    <td>Results Updated</td>
                    <td>
                        <span class="badge bg-warning text-dark">
                            Updated
                        </span>
                    </td>
                    <td>2026-05-12</td>
                </tr>

            </table>

        </div>

    </div>

</div>

<script src="../bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>