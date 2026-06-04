<html>
<head>
    <title>Student Login</title>

    <style>
    body{
        background-color:#6e95b8;
        font-family:Arial, sans-serif;
    }

    .container{
        width:350px;
        margin:100px auto;
        padding:20px;
        border:2px solid #333;
        border-radius:10px;
        background-color:white;
        text-align:center;
    }

    input{
        margin:5px;
        padding:5px;
    }

    input[type=submit]{
        background-color:#4CAF50;
        color:white;
        border:none;
        padding:8px 15px;
        cursor:pointer;
    }

    h2{
        color:#2c3e50;
    }
    </style>

</head>

<body>

<div class="container">

    <h2>Student Login</h2>

    <form action="validate.jsp" method="post">

        Username:
        <input type="text" name="username"><br><br>

        Password:
        <input type="password" name="password"><br><br>

        <input type="submit" value="Login">

    </form>

</div>

</body>
</html>