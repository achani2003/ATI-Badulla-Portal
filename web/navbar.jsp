<html>
    <head>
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
        </style>
    </head>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">ATI BADULLA</a>

        <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link text-white" href="index.jsp">Home</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="courses.jsp">Courses</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="gallery.jsp">Gallery</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="results.jsp">Results</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="https://lms.sliate.ac.lk/login/index.php">LMS</a></li>
                <li class="nav-item"><a class="nav-link text-white" href="login.jsp">Admin</a></li>
        </ul>
    </div>
</nav>
</html>