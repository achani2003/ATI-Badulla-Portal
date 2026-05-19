<%@page import="java.sql.*"%>
<%@page import="com.ati.db.DBConnection"%>

<!DOCTYPE html>
<html>
<head>

    <title>ATI Badulla Results</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body{
            background:#f4f6f9;
        }

        .result-box{
            background:white;
            padding:30px;
            border-radius:15px;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
        }

        .title{
            text-align:center;
            margin-bottom:30px;
            font-weight:bold;
            color:#dc3545;
        }

        .table th{
            background:#dc3545;
            color:white;
        }

    </style>

</head>

<body>
    <jsp:include page="navbar.jsp" />

<div class="container mt-5">

    <div class="result-box">

        <h1 class="title">

            ATI Badulla Examination Results

        </h1>

        <!-- Search Form -->

        <form method="get"
              action="results.jsp"
              class="row mb-4">

            <div class="col-md-10">

                <input type="text"
                       name="search"
                       class="form-control"
                       placeholder="Enter Registration Number"
                       required>

            </div>

            <div class="col-md-2">

                <button class="btn btn-danger w-100">

                    Search

                </button>

            </div>

        </form>

        <!-- Result Table -->

        <table class="table table-bordered table-hover">

            <tr>

                <th>ID</th>
                <th>Student Name</th>
                <th>Registration No</th>
                <th>Course</th>
                <th>GPA / Result</th>

            </tr>

            <%

                String search = request.getParameter("search");

                try{

                    Connection con = DBConnection.getConnection();

                    PreparedStatement ps;

                    if(search != null && !search.isEmpty()){

                        ps = con.prepareStatement(
                            "SELECT * FROM results WHERE reg_no=?"
                        );

                        ps.setString(1, search);

                    }else{

                        ps = con.prepareStatement(
                            "SELECT * FROM results"
                        );

                    }

                    ResultSet rs = ps.executeQuery();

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

                    <span class="badge bg-success">

                        <%= rs.getString("gpa") %>

                    </span>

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

<script src="bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>