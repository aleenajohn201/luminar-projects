<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Flower Management - Flora Shop</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #FFFBEA;
            min-height: 100vh;
            padding: 40px;
            color: #78643A;
        }

        
        .container {
            max-width: 1100px;
            margin: auto;
            background: #ffffff;
            padding: 35px;
            border-radius: 15px;
            border: 1px solid #F5EBCB;
            box-shadow: 0 8px 25px rgba(166, 124, 22, 0.12);
        }

        /* Heading */
        h2 {
            color: #A67C16;
            font-size: 28px;
            margin-bottom: 25px;
            text-align: center;
        }

        /* Top section */
        .top-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        /* Add flower button */
        .add-btn {
            display: inline-block;
            padding: 12px 22px;
            background: linear-gradient(135deg, #D9B548, #BE982D);
            color: white;
            text-decoration: none;
            font-size: 14px;
            font-weight: bold;
            border-radius: 8px;
            transition: 0.3s;
        }

        .add-btn:hover {
            background: #A67C16;
            transform: translateY(-2px);
        }

        /* Flower table */
        table {
            width: 100%;
            border-collapse: collapse;
            background: #ffffff;
            border-radius: 10px;
            overflow: hidden;
        }

        th {
            background: #F5EBCB;
            color: #8A6816;
            padding: 15px;
            text-align: left;
            font-size: 15px;
        }

        td {
            padding: 15px;
            border-bottom: 1px solid #F1E7C9;
            font-size: 14px;
            color: #78643A;
        }

        tr:hover {
            background: #FFFEFA;
        }

        /* Action links */
        .action-link {
            display: inline-block;
            padding: 7px 13px;
            margin-right: 8px;
            border-radius: 6px;
            text-decoration: none;
            font-size: 13px;
            font-weight: bold;
            transition: 0.3s;
        }

        .edit-btn {
            background: #F5EBCB;
            color: #8A6816;
        }

        .edit-btn:hover {
            background: #E8DDBB;
        }

        .delete-btn {
            background: #FCE8D5;
            color: #A65A20;
        }

        .delete-btn:hover {
            background: #F5D5B8;
        }

        /* Responsive */
        @media (max-width: 700px) {
            body {
                padding: 15px;
            }

            .container {
                padding: 20px;
            }

            .top-section {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            table {
                font-size: 12px;
            }

            th, td {
                padding: 10px;
            }

            .action-link {
                margin-bottom: 5px;
            }
          
.back-link {
    display: inline-block;
    margin-bottom: 15px;
    color: #A67C16;
    text-decoration: none;
    font-weight: bold;
    font-size: 13px;
}

.back-link:hover {
    color: #BE982D;
    text-decoration: underline;
}
        }
    </style>
</head>

<body>

    <div class="container">

        <h2>Flower Management</h2>

        <div class="top-section">
            <h3>Flower List</h3>

            <a class="add-btn"
               href="${pageContext.request.contextPath}/add-flower">
                + Add Flower
            </a>
        </div>

        <table>
            <tr>
                <th>Flower ID</th>
                <th>Flower Name</th>
                <th>Action</th>
            </tr>

            <c:forEach var="flower" items="${flowers}">
                <tr>
                    <td>${flower.flowerId}</td>
                    <td>${flower.flowerName}</td>

                    <td>
                        <a class="action-link edit-btn"
                           href="${pageContext.request.contextPath}/flower-update/${flower.flowerId}">
                            Edit
                        </a>

                        <a class="action-link delete-btn"
                           href="${pageContext.request.contextPath}/flower-delete/${flower.flowerId}"
                           onclick="return confirm('Are you sure you want to delete this flower?');">
                            Delete
                        </a>
                    </td>
                </tr>
            </c:forEach>

        </table>
        
         <a class="back"
       href="${pageContext.request.contextPath}/admin/dashboard">
        ← Back to Dashboard
    </a>

    </div>

</body>
</html>