<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flower Stock Management</title>

<style>
  /* Body */
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #FFFBEA, #F8EFCB);
    margin: 0;
    padding: 20px;
    color: #78643A;
    font-size: 14px;
}

/* Main container */
.container {
    max-width: 1000px;
    margin: auto;
}

/* Heading */
h2 {
    color: #A67C16;
    margin-bottom: 15px;
    font-size: 22px;
}

/* Card */
.card {
    background: white;
    padding: 18px;
    border-radius: 10px;
    border: 1px solid #E8DDBB;
    margin-bottom: 20px;
    box-shadow: 0 3px 10px rgba(166, 124, 22, 0.10);
}

/* Labels */
label {
    display: block;
    margin-bottom: 6px;
    font-weight: bold;
    color: #78643A;
    font-size: 13px;
}

/* Input fields */
select,
input {
    width: 100%;
    padding: 8px;
    margin-bottom: 12px;
    border: 1px solid #E8DDBB;
    border-radius: 5px;
    box-sizing: border-box;
    background: #FFFDF5;
    color: #78643A;
    font-size: 13px;
    outline: none;
}

/* Input focus */
select:focus,
input:focus {
    border-color: #D9B548;
    box-shadow: 0 0 4px rgba(217, 181, 72, 0.25);
}

/* Buttons */
button {
    background: linear-gradient(to right, #D9B548, #C9A238);
    color: white;
    border: none;
    padding: 9px 18px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 13px;
    font-weight: bold;
    transition: 0.3s;
}

button:hover {
    background: #BE982D;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 3px 10px rgba(166, 124, 22, 0.10);
    font-size: 13px;
}

/* Table cells */
th,
td {
    padding: 9px;
    border: 1px solid #E8DDBB;
    text-align: center;
}

/* Table heading */
th {
    background: linear-gradient(to right, #D9B548, #C9A238);
    color: white;
}

/* Table data */
td {
    color: #78643A;
}

/* Alternate rows */
tr:nth-child(even) {
    background-color: #FFFDF5;
}

/* Table hover */
tr:hover {
    background-color: #FFF5D6;
}

/* Success message */
.success {
    color: #4F8A45;
    margin-bottom: 12px;
    font-weight: bold;
    font-size: 13px;
}

/* Error message */
.error {
    color: #C0392B;
    margin-bottom: 12px;
    font-weight: bold;
    font-size: 13px;
}

/* Back link */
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
</style>
</head>

<body>

<div class="container">

    

    <h2>Harvest & Stock Management</h2>

    <!-- Success and error messages -->
    <c:if test="${param.success != null}">
        <p class="success">Harvest details saved successfully!</p>
    </c:if>

    <c:if test="${param.error != null}">
        <p class="error">Unable to save harvest. Please check the details.</p>
    </c:if>


    <!-- Add Harvest Form -->
    <div class="card">

        <h3>Add Harvest Details</h3>

        <form action="${pageContext.request.contextPath}/save-harvest"
              method="post">

            <label>Select Flower</label>

            <select name="flowerId" required>
                <option value="">-- Select Flower --</option>

                <c:forEach var="flower" items="${flowers}">
                    <option value="${flower.flowerId}">
                        ${flower.flowerName}
                    </option>
                </c:forEach>

            </select>


            <label>Harvest Date and Time</label>

            <input type="datetime-local"
                   name="stockDate"
                   required>


            <label>Harvest Quantity (kg)</label>

            <input type="number"
                   name="quantity"
                   step="0.01"
                   min="0.01"
                   placeholder="Enter quantity in kg"
                   required>


            <button type="submit">Add Harvest</button>

        </form>

    </div>


    <!-- Current Stock Table -->
    <div class="card">

        <h3>Current Flower Stock</h3>

        <table>
            <thead>
                <tr>
                    <th>Stock ID</th>
                    <th>Flower ID</th>
                    <th>Available Quantity (kg)</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach var="stock" items="${stockList}">
                    <tr>
                        <td>${stock.stockId}</td>
                        <td>${stock.flowerId}</td>
                        <td>${stock.flowerQty}</td>
                    </tr>
                </c:forEach>

                <c:if test="${empty stockList}">
                    <tr>
                        <td colspan="3">No stock available.</td>
                    </tr>
                </c:if>

            </tbody>
        </table>

    </div>


    <!-- Harvest History Table -->
    <div class="card">

        <h3>Harvest History</h3>

        <table>
            <thead>
                <tr>
                    <th>History ID</th>
                    <th>Flower ID</th>
                    <th>Harvest Date</th>
                    <th>Harvest Quantity (kg)</th>
                </tr>
            </thead>

            <tbody>

                <c:forEach var="history" items="${historyList}">
                    <tr>
                        <td>${history.stockHistoryId}</td>
                        <td>${history.flowerId}</td>
                        <td>${history.stockDate}</td>
                        <td>${history.stockPerDate}</td>
                    </tr>
                </c:forEach>

                <c:if test="${empty historyList}">
                    <tr>
                        <td colspan="4">No harvest history found.</td>
                    </tr>
                </c:if>

            </tbody>
        </table>
        
        <a class="back-link"
       href="${pageContext.request.contextPath}/admin/dashboard">
        ← Back to Dashboard
    </a>

    </div>

</div>

</body>
</html>