<%@page import="java.sql.*"%>
<%@page import="com.ati.db.DBConnection"%>

<!DOCTYPE html>
<html>
<head>

    <title>ATI Badulla Gallery</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        body{
            background:#f4f6f9;
        }

        .gallery-title{
            text-align:center;
            margin-top:40px;
            margin-bottom:40px;
            font-weight:bold;
            color:#0f172a;
        }

        .gallery-card{
            border:none;
            border-radius:15px;
            overflow:hidden;
            box-shadow:0 5px 15px rgba(0,0,0,0.1);
            transition:0.3s;
            background:white;
        }

        .gallery-card:hover{
            transform:translateY(-5px);
        }

        .gallery-image{
            width:100%;
            height:250px;
            object-fit:cover;
        }

        .gallery-content{
            padding:15px;
        }

        .gallery-date{
            color:gray;
            font-size:14px;
        }

    </style>

</head>

<body>
    <jsp:include page="navbar.jsp" />

<div class="container">

    <h1 class="gallery-title">

        ATI Badulla Gallery

    </h1>

    <div class="row">

        <%

            try{

                Connection con = DBConnection.getConnection();

                Statement st = con.createStatement();

                ResultSet rs = st.executeQuery(
                    "SELECT * FROM gallery ORDER BY upload_date DESC"
                );

                while(rs.next()){

        %>

        <div class="col-md-4 mb-4">

            <div class="gallery-card">

                <img src="<%= rs.getString("image_path") %>"
                     class="gallery-image">

                <div class="gallery-content">

                    <h5>

                        <%= rs.getString("title") %>

                    </h5>

                    <p>

                        <%= rs.getString("description") %>

                    </p>

                    <div class="gallery-date">

                        Uploaded :
                        <%= rs.getString("upload_date") %>

                    </div>

                </div>

            </div>

        </div>

        <%

                }

            }catch(Exception e){
                e.printStackTrace();
            }

        %>

    </div>

</div>

<script src="bootstrap/js/bootstrap.bundle.min.js"></script>

</body>
</html>