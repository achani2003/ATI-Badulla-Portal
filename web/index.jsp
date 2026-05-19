<%@page import="java.sql.*"%>
<%@page import="com.ati.db.DBConnection"%>

<!DOCTYPE html>
<html>
<head>
    <title>ATI Badulla</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>

        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
            font-family:'Poppins', sans-serif;
        }

        body{
            background:#f5f7fa;
        }

        /* NAVBAR FIXED */
        .navbar{
            box-shadow:0 4px 10px rgba(0,0,0,0.3);
            padding: 17px 0;
        }

        .nav-link{
            margin-left:15px;
            font-size:17px;
            transition:0.3s;
        }

        .nav-link:hover{
            color:#00b4d8 !important;
            transform:scale(1.05);
        }
        .navbar-brand{
            color: blue;
            font-size: 25px;
        }

        /* HERO SECTION */
        .hero-section{
            position:relative;
        }

        .home-image{
            width:100%;
            height:450px;
            object-fit:cover;
        }

        .hero-text{
            position:absolute;
            top:50%;
            left:50%;
            transform:translate(-50%, -50%);
            text-align:center;
            color:white;
            background:rgba(0,0,0,0.5);
            padding:25px;
            border-radius:15px;
        }

        .hero-text h1{
            font-size:45px;
            font-weight:bold;
            color:whitesmoke;
        }

        .hero-text p{
            font-size:18px;
        }
        .text-center{
            font-weight: bold;
        }

        /* SECTION TITLE */
        .section-title{
            text-align:center;
            margin:50px 0 20px;
            font-size:30px;
            font-weight:600;
            color:#0d1b2a;
        }

        /* CAROUSEL */
        .carousel img{
            height:450px;
            object-fit:cover;
            border-radius:15px;
        }
        
        footer{
            background-color: black;
            color: white;
            padding: 15px 0px;
            font-size: 15px;
            
        }

    </style>
</head>

<body>

<!-- NAVBAR (FIXED BOOTSTRAP VERSION) -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">

    <div class="container">

        <a class="navbar-brand fw-bold" href="#">
            ATI BADULLA
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#menu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse justify-content-end" id="menu">

            <ul class="navbar-nav">
            
                <li class="nav-item"><a class="nav-link text-white" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="courses.jsp">Courses</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="gallery.jsp">Gallery</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="results.jsp">Results</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="https://lms.sliate.ac.lk/login/index.php">LMS</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="login.jsp">Admin</a></li>

            </ul>

        </div>

    </div>

</nav>

<!-- HERO IMAGE -->

<div class="hero-section">

    <img src="image/image_01.png" class="home-image">

    <div class="hero-text">
        <h1>Welcome to ATI Badulla</h1>
        <p>Advanced Technological Institute - Badulla</p>
    </div>

</div>

<!-- COURSES SECTION START -->

<div class="container mt-5">

    <h2 class="text-center mb-4">
        
        Our Courses
       
    </h2>
         <p class="lead text-center">
            We provide a wide variety of HND programs tailored to meet the demands of today?s competitive job market.
        </p> 

    <div class="row">

        <!-- Course 1 -->

        <div class="col-md-4">

            <div class="card course-card shadow">

                <img src="image/HNDIT.jpg"
                     class="card-img-top"
                     height="250">

                <div class="card-body">

                    <h5 class="card-title">
                        Higher National Diploma in Information Technology
                    </h5>

                    <p class="card-text">
                        Learn programming, databases, networking and web development.
                    </p>

                    <a href="courses.jsp" class="btn btn-primary">
                        Read More
                    </a>

                </div>

            </div>

        </div>

        <!-- Course 2 -->

        <div class="col-md-4">

            <div class="card course-card shadow">

                <img src="image/Accountancy.jpg"
                     class="card-img-top"
                     height="250">

                <div class="card-body">

                    <h5 class="card-title">
                        Higher National Diploma in Accountancy
                    </h5>

                    <p class="card-text">
                        A practical, career-focused alternative to a Bachelor of Commerce degree.

                    </p>

                    <a href="courses.jsp" class="btn btn-primary">
                        Read More
                    </a>

                </div>

            </div>

        </div>
         <!-- Course 2 -->

        <div class="col-md-4">

            <div class="card course-card shadow">

                <img src="image/HNDE.jpg"
                     class="card-img-top"
                     height="250">

                <div class="card-body">

                    <h5 class="card-title">
                        Higher National Diploma in English
                    </h5>

                    <p class="card-text">
                        Builds English language and communication skills for career opportunities.

                    </p>

                    <a href="courses.jsp" class="btn btn-primary">
                        Read More
                    </a>

                </div>

            </div>

        </div>

        
         <!-- Course 4 -->

        <div class="col-md-4">

            <div class="card course-card shadow">

                <img src="image/HNDTM.png"
                     class="card-img-top"
                     height="250">

                <div class="card-body">

                    <h5 class="card-title">
                       Higher National Diploma in Tourism & Hospitality Management
                    </h5>

                    <p class="card-text">
                        Develops practical skills for careers in tourism, hotel operations, and hospitality management.

                    </p>

                    <a href="courses.jsp" class="btn btn-primary">
                        Read More
                    </a>

                </div>

            </div>

        </div>


        <!-- Course 3 -->

        <div class="col-md-4">

            <div class="card course-card shadow">

                <img src="image/HNDM.jpg"
                     class="card-img-top"
                     height="250">

                <div class="card-body">

                    <h5 class="card-title">
                        Higher National Diploma in Management
                    </h5>

                    <p class="card-text">
                        Develops practical skills in business, leadership, and management for professional career opportunities.

                    </p>

                    <a href="courses.jsp" class="btn btn-primary">
                        Read More
                    </a>

                </div>

            </div>

        </div>

    </div>

</div>

<!-- COURSES SECTION END -->

<!-- Notices Section -->

<div class="container mt-5">

    <h2 class="mb-4 text-center">

        Latest Notices

    </h2>

    <div class="row">

    <%

        try{

            Connection con = DBConnection.getConnection();

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery(
                "SELECT * FROM notices ORDER BY notice_date DESC"
            );

            while(rs.next()){

    %>

    <div class="col-md-6 mb-4">

        <div class="card shadow">

            <div class="card-header bg-primary text-white">

                <h5>

                    <%= rs.getString("title") %>

                </h5>

            </div>

            <div class="card-body">

                <p>

                    <%= rs.getString("content") %>

                </p>

            </div>

            <div class="card-footer text-muted">

                Date :
                <%= rs.getString("notice_date") %>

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

        <!-- CONTROLS -->

        <button class="carousel-control-prev" type="button" data-bs-target="#carouselExample" data-bs-slide="prev">
            <span class="carousel-control-prev-icon"></span>
        </button>

        <button class="carousel-control-next" type="button" data-bs-target="#carouselExample" data-bs-slide="next">
            <span class="carousel-control-next-icon"></span>
        </button>

    </div>

</div>
        
        <!-- FOOTER START -->

<footer class="text-center">

    <h5>ATI Badulla</h5>
    <p>
        Advanced Technological Institute - Badulla
    </p>
    <p>
        Email: info@atibadulla.lk
    </p>
    <p>
        Phone: 055-1234567
    </p>
    <p>
        © 2026 ATI Badulla. All Rights Reserved.
    </p>
</footer>

<!-- FOOTER END -->

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>