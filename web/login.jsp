<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-5">

            <div class="card">

                <div class="card-header bg-blue text-black text-center">
                    Admin Login
                </div>

                <div class="card-body">

                    <form action="LoginServlet" method="post">

                        <input type="text" name="username" class="form-control mb-3" placeholder="Username">

                        <input type="password" name="password" class="form-control mb-3" placeholder="Password">

                        <button class="btn btn-primary w-100">Login</button>

                    </form>

                </div>
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>