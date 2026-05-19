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

    <title>Manage Results</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body{
            background:#f4f6f9;
        }

        .card{
            border:none;
            border-radius:15px;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
        }

        .table th{
            background:#dc3545;
            color:white;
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


<div class="container mt-5">

    <div class="card">

        <div class="card-header bg-danger text-white">

            <h3>Result Management</h3>

        </div>

        <div class="card-body">

            <!-- Add Result Form -->

            <form action="../AddResultServlet"
                  method="post">

                <div class="mb-3">

                    <label class="form-label">

                        Student Name

                    </label>

                    <input type="text"
                           name="student_name"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Registration Number

                    </label>

                    <input type="text"
                           name="reg_no"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Course

                    </label>

                    <input type="text"
                           name="course"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        GPA / Result

                    </label>

                    <input type="text"
                           name="gpa"
                           class="form-control"
                           required>

                </div>

                <button class="btn btn-danger">

                    Add Result

                </button>

            </form>

            <hr>

            <!-- Result Table -->

            <h4 class="mb-4">

                All Results

            </h4>

            <table class="table table-bordered table-hover">

                <tr>

                    <th>ID</th>
                    <th>Student Name</th>
                    <th>Reg No</th>
                    <th>Course</th>
                    <th>GPA</th>
                    <th width="150">Action</th>

                </tr>

                <%

                    try{

                        Connection con = DBConnection.getConnection();

                        Statement st = con.createStatement();

                        ResultSet rs = st.executeQuery(
                            "SELECT * FROM results ORDER BY id DESC"
                        );

                        while(rs.next()){

                %>

                <tr>

                    <td>
                        <%= rs.getInt("id") %>
                    </td>

                    <td>
                        <%= rs.getString("student_name") %>
                    </td>

                    <td>
                        <%= rs.getString("reg_no") %>
                    </td>

                    <td>
                        <%= rs.getString("course") %>
                    </td>

                    <td>
                        <%= rs.getString("gpa") %>
                    </td>

                    <td>

                        <a href="../DeleteResultServlet?id=<%= rs.getInt("id") %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this result?')">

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

<script src="../bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>