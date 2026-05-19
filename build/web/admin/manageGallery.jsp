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

    <title>Manage Gallery</title>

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
            background:#ffc107;
            color:black;
        }

        .gallery-img{
            width:120px;
            height:80px;
            object-fit:cover;
            border-radius:8px;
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


<div class="container mt-5">

    <div class="card">

        <div class="card-header bg-warning">

            <h3>Gallery Management</h3>

        </div>

        <div class="card-body">

            <!-- Upload Form -->

            <form action="../AddGalleryServlet"
                  method="post"
                  enctype="multipart/form-data">

                <div class="mb-3">

                    <label class="form-label">

                        Image Title

                    </label>

                    <input type="text"
                           name="title"
                           class="form-control"
                           required>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Description

                    </label>

                    <textarea name="description"
                              class="form-control"
                              rows="4"
                              required></textarea>

                </div>

                <div class="mb-3">

                    <label class="form-label">

                        Select Image

                    </label>

                    <input type="file"
                           name="image"
                           class="form-control"
                           required>

                </div>

                <button class="btn btn-warning">

                    Upload Image

                </button>

            </form>

            <hr>

            <!-- Gallery Table -->

            <h4 class="mb-4">

                All Gallery Images

            </h4>

            <table class="table table-bordered table-hover">

                <tr>

                    <th>ID</th>
                    <th>Image</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Date</th>
                    <th width="150">Action</th>

                </tr>

                <%

                    try{

                        Connection con = DBConnection.getConnection();

                        Statement st = con.createStatement();

                        ResultSet rs = st.executeQuery(
                            "SELECT * FROM gallery ORDER BY upload_date DESC"
                        );

                        while(rs.next()){

                %>

                <tr>

                    <td>
                        <%= rs.getInt("id") %>
                    </td>

                    <td>

                        <img src="../<%= rs.getString("image_path") %>"
                             class="gallery-img">

                    </td>

                    <td>
                        <%= rs.getString("title") %>
                    </td>

                    <td>
                        <%= rs.getString("description") %>
                    </td>

                    <td>
                        <%= rs.getString("upload_date") %>
                    </td>

                    <td>

                        <a href="../DeleteGalleryServlet?id=<%= rs.getInt("id") %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this image?')">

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