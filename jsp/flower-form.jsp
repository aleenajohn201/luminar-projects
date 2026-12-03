<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Flower - Flora Shop</title>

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
            padding: 20px;
        }

        /* Main container */
        .container {
            width: 100%;
            max-width: 450px;
            background: #ffffff;
            padding: 35px 40px;
            border-radius: 18px;
            border: 1px solid #F5EBCB;
            box-shadow: 0 8px 25px rgba(166, 124, 22, 0.15);
        }

        /* Heading */
        h2 {
            text-align: center;
            color: #A67C16;
            font-size: 28px;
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
            margin-bottom: 10px;
        }

        /* Flower name input */
        input[type="text"] {
            width: 100%;
            padding: 13px;
            border: 1px solid #E8DDBB;
            border-radius: 8px;
            margin-bottom: 25px;
            font-size: 15px;
            outline: none;
            background: #FFFEFA;
            transition: 0.3s;
        }

        input[type="text"]:focus {
            border-color: #D9B548;
            box-shadow: 0 0 5px rgba(217, 181, 72, 0.3);
        }

        /* Save button */
        button[type="submit"] {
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
        }

        button[type="submit"]:hover {
            background: #A67C16;
            transform: translateY(-2px);
        }

        /* Back link */
        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            color: #A67C16;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
        }

        .back-link:hover {
            color: #78643A;
            text-decoration: underline;
        }

        /* Responsive */
        @media (max-width: 480px) {
            .container {
                padding: 30px 25px;
            }

            h2 {
                font-size: 24px;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <h2>Add New Flower</h2>

        <form action="${pageContext.request.contextPath}/save-flower"
              method="post">

            <label for="flowerName">Flower Name:</label>

            <input type="text"
                   id="flowerName"
                   name="flowerName"
                   placeholder="Enter flower name"
                   required>

            <button type="submit">Save Flower</button>

        </form>

        <a class="back-link"
           href="${pageContext.request.contextPath}/flowers">
            ← Back to Flower List
        </a>

    </div>

</body>
</html>