<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Payment Records</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #FFFBEA, #F8EFCB);
    padding: 30px;
    color: #78643A;
}

h2 {
    text-align: center;
    color: #A67C16;
    margin-bottom: 25px;
}

table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    margin-top: 25px;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: 0 5px 15px rgba(166, 124, 22, 0.12);
}

th {
    background: linear-gradient(to right, #D9B548, #C9A238);
    color: white;
}

th,
td {
    padding: 12px;
    border: 1px solid #E8DDBB;
    text-align: center;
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
}</style>

</head>

<body>

<h2>Payment Records</h2>

<table>

    <tr>
        <th>Payment ID</th>
        <th>Sale ID</th>
        <th>Payment Date</th>
        <th>Payment Mode</th>
    </tr>

    <c:forEach var="payment" items="${payments}">

        <tr>
            <td>${payment.paymentId}</td>
            <td>${payment.saleId}</td>
            <td>${payment.paymentDate}</td>
            <td>${payment.paymentMode}</td>
        </tr>

    </c:forEach>

</table>

<br>

<a href="${pageContext.request.contextPath}/payment">
    Add New Payment
</a>

<br><br>

<a href="${pageContext.request.contextPath}/admin/dashboard">
    Back to Dashboard
</a>

</body>
</html>