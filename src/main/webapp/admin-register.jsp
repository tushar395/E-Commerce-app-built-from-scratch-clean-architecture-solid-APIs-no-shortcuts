<!DOCTYPE html>
<html>
<head>
<title>Admin Registration</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
      rel="stylesheet">
</head>

<body class="p-4">

<h2 class="text-center mb-4">Admin Registration</h2>

<form action="admin-register" method="post" class="w-50 mx-auto border p-4 rounded shadow">

    <label>Name:</label>
    <input type="text" name="name" class="form-control" required><br>

    <label>Email:</label>
    <input type="email" name="email" class="form-control" required><br>

    <label>Password:</label>
    <input type="password" name="password" class="form-control" required><br>

    <label>Admin Secret Key:</label>
    <input type="text" name="secret" class="form-control"
           placeholder="Enter secret key" required><br>

    <button class="btn btn-dark w-100">Create Admin</button>
</form>

</body>
</html>
