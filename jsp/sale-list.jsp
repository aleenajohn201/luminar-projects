<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sales Records</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #FFFBEA, #F8EFCB);
    padding: 30px;
    color: #78643A;
}

.container {
    max-width: 1000px;
    margin: auto;
}

h2 {
    color: #A67C16;
    text-align: center;
    margin-bottom: 25px;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    margin-top: 20px;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(166, 124, 22, 0.12);
}

th,
td {
    border: 1px solid #E8DDBB;
    padding: 12px;
    text-align: center;
}

th {
    background: linear-gradient(to right, #D9B548, #C9A238);
    color: white;
}

td {
    color: #78643A;
}

tr:nth-child(even) {
    background: #FFFDF5;
}

tr:hover {
    background: #FFF5D6;
}

a {
    color: #A67C16;
    text-decoration: none;
    font-weight: bold;
}

a:hover {
    color: #BE982D;
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="container">

    <h2>Sales Records</h2>

    <a href="${pageContext.request.contextPath}/sale">
        + Create New Sale
    </a>

    <br><br>


    <table>

        <thead>
            <tr>
                <th>Sale ID</th>
                <th>Bill Number</th>
                <th>Customer ID</th>
                <th>Sale Date</th>
                <th>Total Amount</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach var="sale" items="${sales}">
                <tr>
                    <td>${sale.saleId}</td>
                    <td>${sale.billNo}</td>
                    <td>${sale.customerId}</td>
                    <td>${sale.saleDate}</td>
                    <td>₹${sale.saleTotalAmt}</td>
                </tr>
            </c:forEach>

            <c:if test="${empty sales}">
                <tr>
                    <td colspan="5">No sales records found.</td>
                </tr>
            </c:if>

        </tbody>

    </table>
    
    <a href="${pageContext.request.contextPath}/admin/dashboard">
        Back to Dashboard
    </a>

</div>

</body>
</html>