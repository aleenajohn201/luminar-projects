<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Payment</title>

<style>
   body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #FFFBEA, #F8EFCB);
    margin: 0;
    color: #78643A;
}

.container {
    width: 500px;
    margin: 50px auto;
    background: white;
    padding: 30px;
    border-radius: 15px;
    border: 1px solid #E8DDBB;
    box-shadow: 0 5px 15px rgba(166, 124, 22, 0.12);
}

h2 {
    text-align: center;
    color: #A67C16;
    margin-bottom: 25px;
}

label {
    display: block;
    margin-top: 15px;
    font-weight: bold;
    color: #78643A;
}

input,
select {
    width: 100%;
    box-sizing: border-box;
    padding: 10px;
    margin-top: 8px;
    background: #FFFDF5;
    border: 1px solid #E8DDBB;
    border-radius: 6px;
    color: #78643A;
    outline: none;
}

input:focus,
select:focus {
    border-color: #D9B548;
    box-shadow: 0 0 5px rgba(217, 181, 72, 0.3);
}

button {
    width: 100%;
    margin-top: 25px;
    padding: 12px;
    background: linear-gradient(to right, #D9B548, #C9A238);
    color: white;
    border: none;
    border-radius: 6px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    background: #BE982D;
    transform: translateY(-1px);
}

.links {
    text-align: center;
    margin-top: 20px;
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

.success {
    color: #4F8A45;
    text-align: center;
    font-weight: bold;
}
</style>

</head>

<body>

<div class="container">

    <h2>Payment Interface</h2>

    <c:if test="${param.success != null}">
        <p class="success">Payment saved successfully!</p>
    </c:if>

    <form action="${pageContext.request.contextPath}/save-payment"
          method="post">

        <label>Select Sale / Bill</label>

        <select name="saleId" id="saleId" required>

            <option value="">-- Select Bill --</option>

            <c:forEach var="sale" items="${sales}">
                <option value="${sale.saleId}">
                    Bill No: ${sale.billNo}
                    - Sale ID: ${sale.saleId}
                    - Amount: ₹${sale.saleTotalAmt}
                </option>
            </c:forEach>

        </select>

        <label>Payment Date</label>

        <input type="datetime-local"
               name="paymentDate"
               required>

        <label>Payment Mode</label>

        <select name="paymentMode" required>

            <option value="">-- Select Payment Mode --</option>

            <option value="Cash">Cash</option>

            <option value="UPI">UPI</option>

            <option value="Card">Card</option>

            <option value="Bank Transfer">Bank Transfer</option>

        </select>

        <button type="submit">Save Payment</button>

    </form>

    <div class="links">
        <a href="${pageContext.request.contextPath}/payments">
            View Payment Records
        </a>
        <br><br>

        <a href="${pageContext.request.contextPath}/admin/dashboard">
            Back to Dashboard
        </a>
    </div>

</div>

</body>
</html>