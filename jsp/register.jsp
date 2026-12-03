<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Customer Registration</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #FFFBEA, #F8EFCB);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
        }

        /* Registration card */
        .register-container {
            width: 100%;
            max-width: 450px;
            background: #ffffff;
            padding: 35px 40px;
            border-radius: 18px;
            box-shadow: 0 8px 25px rgba(166, 124, 22, 0.15);
            border: 1px solid #F5EBCB;
        }

        /* Heading */
        h2 {
            text-align: center;
            color: #A67C16;
            font-size: 30px;
            margin-bottom: 30px;
        }

        /* Form */
        form {
            width: 100%;
        }

        label {
            display: block;
            color: #78643A;
            font-size: 14px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        /* All input fields */
        input[type="text"],
        input[type="tel"],
        input[type="password"] {
            display: block;
            width: 100%;
            box-sizing: border-box;
            padding: 13px;
            border: 1px solid #E8DDBB;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 15px;
            font-family: Arial, sans-serif;
            outline: none;
            background: #FFFEFA;
            color: #78643A;
            transition: 0.3s;
        }

        /* Input focus */
        input[type="text"]:focus,
        input[type="tel"]:focus,
        input[type="password"]:focus {
            border-color: #D9B548;
            box-shadow: 0 0 5px rgba(217, 181, 72, 0.3);
        }

        /* Browser autofill styling */
        input:-webkit-autofill {
            -webkit-box-shadow: 0 0 0 1000px #FFFEFA inset;
            -webkit-text-fill-color: #78643A;
            transition: background-color 5000s ease-in-out 0s;
        }

        /* Register button */
        button[type="submit"] {
            display: block;
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #D9B548, #BE982D);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: 0.3s;
            margin-top: 5px;
        }

        button[type="submit"]:hover {
            background: #A67C16;
            transform: translateY(-2px);
        }

       
        .login-link {
            text-align: center;
            margin-top: 25px;
        }

        .login-link a {
            color: #A67C16;
            text-decoration: none;
            font-size: 14px;
        }

        .login-link a:hover {
            color: #78643A;
            text-decoration: underline;
        }

       
        @media (max-width: 480px) {
            .register-container {
                padding: 30px 25px;
            }

            h2 {
                font-size: 26px;
            }
        }
    </style>
</head>

<body>

    <div class="register-container">

        <h2>Customer Registration</h2>

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <label>Customer Name:</label>
            <input type="text"
                   name="customerName"
                   autocomplete="name"
                   required>

            <label>Address:</label>
            <input type="text"
                   name="customerAddress"
                   autocomplete="street-address"
                   required>

            <label>Mobile Number:</label>
            <input type="tel"
                   name="customerMobile"
                   autocomplete="tel"
                   required>

            

            <button type="submit">Register</button>

        </form>

       

    </div>

</body>
</html>