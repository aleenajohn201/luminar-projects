<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Flower Rate Management</title>

<style>
/* Body */
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #FFFBEA;
    color: #78643A;
    font-size: 14px;
}

/* Main container */
.container {
    width: 85%;
    max-width: 1000px;
    margin: 25px auto;
}

/* Heading */
h2 {
    color: #A67C16;
    font-size: 22px;
    margin-bottom: 15px;
}

/* Card */
.card {
    background: white;
    padding: 18px;
    border-radius: 10px;
    border: 1px solid #F5EBCB;
    box-shadow: 0 3px 10px rgba(166, 124, 22, 0.10);
    margin-bottom: 20px;
}

/* Labels */
label {
    display: block;
    margin-top: 10px;
    font-weight: bold;
    color: #78643A;
    font-size: 13px;
}

/* Input fields */
input,
select {
    width: 100%;
    padding: 8px;
    margin-top: 6px;
    border: 1px solid #E8DDBB;
    border-radius: 5px;
    box-sizing: border-box;
    background: #FFFEFA;
    color: #5F5133;
    font-size: 13px;
    outline: none;
}

/* Input focus */
input:focus,
select:focus {
    border-color: #D9B548;
    box-shadow: 0 0 4px rgba(217, 181, 72, 0.25);
}

/* Buttons */
button {
    margin-top: 15px;
    padding: 8px 18px;
    background: linear-gradient(135deg, #D9B548, #BE982D);
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 13px;
    font-weight: bold;
    transition: 0.3s;
}

button:hover {
    background: #A67C16;
}

/* Table */
table {
    width: 100%;
    border-collapse: collapse;
    background: white;
    margin-top: 15px;
    border-radius: 8px;
    overflow: hidden;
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
    background: #F5EBCB;
    color: #8A6816;
}

/* Table row hover */
tr:hover {
    background: #FFFEFA;
}

/* Delete button */
.delete {
    color: white;
    background: #C98A45;
    padding: 5px 10px;
    text-decoration: none;
    border-radius: 5px;
    font-size: 12px;
    transition: 0.3s;
}

.delete:hover {
    background: #A66A2C;
}

/* Success message */
.success {
    color: #558B2F;
    font-weight: bold;
    font-size: 13px;
}

/* Error message */
.error {
    color: #B94A48;
    font-weight: bold;
    font-size: 13px;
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
</style>

</head>

<body>

<div class="container">

    <h2>Flower Rate Management</h2>

    <!-- Success Message -->
    <c:if test="${param.success != null}">
        <p class="success">Flower rate saved successfully!</p>
    </c:if>

    <!-- Error Message -->
    <c:if test="${param.error != null}">
        <p class="error">Please enter a valid flower rate.</p>
    </c:if>

    <!-- Add Flower Rate Form -->
    <div class="card">

        <h3>Add Flower Rate</h3>

        <form action="${pageContext.request.contextPath}/save-flower-rate"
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

            <label>Rate per Kg (₹)</label>

            <input type="number"
                   name="flowerRate"
                   step="0.01"
                   min="0.01"
                   placeholder="Enter rate per kg"
                   required>

            <label>Date and Time</label>

            <input type="datetime-local"
                   name="dateFlowerRate"
                   required>

            <button type="submit">Save Rate</button>

        </form>

    </div>

    <!-- Flower Rate History -->
    <h3>Flower Rate History</h3>

    <table>

        <thead>
            <tr>
                <th>Rate ID</th>
                <th>Flower ID</th>
                <th>Rate per Kg (₹)</th>
                <th>Date and Time</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach var="rate" items="${rates}">

                <tr>

                    <td>${rate.flowerRateId}</td>

                    <td>${rate.flowerId}</td>

                    <td>₹ ${rate.flowerRate}</td>

                    <td>${rate.dateFlowerRate}</td>

                    <td>
                        <a class="delete"
                           href="${pageContext.request.contextPath}/delete-flower-rate/${rate.flowerRateId}"
                           onclick="return confirm('Are you sure you want to delete this rate?')">
                            Delete
                        </a>
                    </td>

                </tr>

            </c:forEach>

        </tbody>

    </table>

    <a class="back"
       href="${pageContext.request.contextPath}/admin/dashboard">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>