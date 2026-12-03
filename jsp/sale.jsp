<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Flower Shop - New Sale</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #FFFBEA, #F8EFCB);
            color: #78643A;
            font-size: 14px;
        }

        .dashboard-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .sidebar {
            width: 230px;
            min-width: 230px;
            flex: 0 0 230px;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background: linear-gradient(180deg, #D9B548, #A67C16);
            color: white;
        }

        .logo {
            min-height: 75px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
            font-weight: bold;
            border-bottom: 1px solid rgba(255, 255, 255, 0.25);
        }

        .sidebar nav.menu {
            display: flex;
            flex-direction: column;
            gap: 8px;
            padding: 20px 15px;
        }

        .sidebar nav.menu a {
            display: flex;
            align-items: center;
            min-height: 45px;
            padding: 12px 15px;
            color: white;
            text-decoration: none;
            font-size: 15px;
            border-radius: 8px;
            transition: 0.3s;
        }

        .sidebar nav.menu a:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateX(3px);
        }

        .sidebar nav.menu a.active {
            background: #F5EBCB;
            color: #8A6816;
            font-weight: bold;
        }

        /* Main content */
        .main-content {
            flex: 1;
            min-width: 0;
            padding: 30px;
        }

        .container {
            max-width: 1200px;
            margin: auto;
        }

        h2, h3 {
            color: #A67C16;
            margin-bottom: 12px;
        }

        h2 {
            font-size: 25px;
        }

        h3 {
            font-size: 19px;
            margin-top: 20px;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 15px;
            border-bottom: 1px solid #E8DDBB;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #78643A;
            font-weight: bold;
        }

        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            border: 1px solid #E8DDBB;
            margin-top: 20px;
            box-shadow: 0 3px 10px rgba(166, 124, 22, 0.08);
        }

        label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #78643A;
        }

        input, select {
            width: 100%;
            padding: 10px;
            margin-bottom: 14px;
            border: 1px solid #E8DDBB;
            border-radius: 5px;
            background: #FFFDF5;
            color: #78643A;
            font-size: 14px;
        }

        input:focus, select:focus {
            border-color: #D9B548;
            box-shadow: 0 0 4px rgba(217, 181, 72, 0.25);
            outline: none;
        }

        input[readonly] {
            background: #F8F1DA;
            cursor: not-allowed;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 12px;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 3px 10px rgba(166, 124, 22, 0.08);
        }

        th, td {
            border: 1px solid #E8DDBB;
            padding: 10px;
            text-align: center;
        }

        th {
            background: linear-gradient(to right, #D9B548, #C9A238);
            color: white;
            font-weight: bold;
        }

        td {
            color: #78643A;
        }

        button {
            padding: 9px 16px;
            background: linear-gradient(to right, #D9B548, #C9A238);
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin: 4px;
            font-size: 14px;
            font-weight: bold;
            transition: 0.2s;
        }

        button:hover {
            background: #BE982D;
        }

        .remove-btn {
            background: #C97A65;
        }

        .remove-btn:hover {
            background: #B45F4A;
        }

        .total {
            text-align: right;
            font-size: 22px;
            font-weight: bold;
            color: #A67C16;
            margin-top: 20px;
        }

        .success {
            color: #4F8A45;
            font-weight: bold;
            margin-top: 12px;
        }

        .error {
            color: #C0392B;
            font-weight: bold;
            margin-top: 12px;
        }

        .back-link {
            display: inline-block;
            margin-top: 12px;
            color: #A67C16;
            text-decoration: none;
            font-weight: bold;
        }

        .back-link:hover {
            text-decoration: underline;
        }

        .previous-sales a {
            color: #A67C16;
            font-weight: bold;
        }

        @media (max-width: 700px) {
            .dashboard-container {
                flex-direction: column;
            }

            .sidebar {
                width: 100%;
                min-width: 100%;
                flex: none;
                min-height: auto;
            }

            .sidebar nav.menu {
                flex-direction: row;
                flex-wrap: wrap;
                gap: 5px;
                padding: 10px;
            }

            .sidebar nav.menu a {
                width: auto;
                min-height: 40px;
                padding: 10px;
            }

            .main-content {
                padding: 15px;
            }

            .card {
                padding: 12px;
                overflow-x: auto;
            }

            table {
                min-width: 650px;
            }

            .header {
                flex-wrap: wrap;
                gap: 10px;
            }
        }
    </style>
</head>

<body>

<div class="dashboard-container">

   
    <main class="main-content">

        <div class="container">

            <div class="header">
                <h2>Flower Shop - New Sale</h2>

                <div class="user-info">
                    <span>👤</span>
                    <span>${sessionScope.loggedInAdmin}</span>
                </div>
            </div>

            <c:if test="${param.success != null}">
                <p class="success">Sale saved successfully!</p>
            </c:if>

            <c:if test="${param.error != null}">
                <p class="error">
                    Unable to save sale. Check available stock.
                </p>
            </c:if>

            <div class="card">

                <form action="${pageContext.request.contextPath}/save-sale"
                      method="post">

                    <label>Bill Number</label>
                    <input type="number"
                           name="billNo"
                           min="1"
                           required>

                    <label>Select Customer</label>

                    <select name="customerId" required>
                        <option value="">-- Select Customer --</option>

                        <c:forEach var="customer" items="${customers}">
                            <option value="${customer.customerId}">
                                ${customer.customerName}
                            </option>
                        </c:forEach>
                    </select>

                    <label>Sale Date</label>
                    <input type="datetime-local"
                           name="saleDate"
                           required>

                    <h3>Sale Items</h3>

                    <table>
                        <thead>
                            <tr>
                                <th>Flower</th>
                                <th>Quantity (kg)</th>
                                <th>Rate per kg (₹)</th>
                                <th>Amount (₹)</th>
                                <th>Action</th>
                            </tr>
                        </thead>

                        <tbody id="saleItems">

                            <tr>
                                <td>
                                    <select name="flowerId[]"
                                            class="flower-select"
                                            required>

                                        <option value="">Select Flower</option>

                                        <c:forEach var="flower" items="${flowers}">
                                            <option value="${flower.flowerId}">
                                                ${flower.flowerName}
                                            </option>
                                        </c:forEach>

                                    </select>
                                </td>

                                <td>
                                    <input type="number"
                                           name="quantity[]"
                                           class="quantity"
                                           min="0.01"
                                           step="0.01"
                                           required>
                                </td>

                                <td>
                                    <input type="number"
                                           name="flowerRate[]"
                                           class="flower-rate"
                                           step="0.01"
                                           placeholder="Rate per kg"
                                           readonly
                                           required>
                                </td>

                                <td class="amount">0.00</td>

                                <td>
                                    <button type="button"
                                            class="remove-btn"
                                            onclick="removeRow(this)">
                                        Remove
                                    </button>
                                </td>
                            </tr>

                        </tbody>
                    </table>

                    <button type="button" onclick="addRow()">
                        Add Flower
                    </button>

                    <div class="total">
                        Total: ₹<span id="totalAmount">0.00</span>
                    </div>

                    <br>

                    <button type="submit">Save Sale</button>

                    <button type="reset" onclick="resetSale()">
                        Clear
                    </button>

                </form>

            </div>

            <div class="card previous-sales">
                <h3>Previous Sales</h3>

                <a href="${pageContext.request.contextPath}/sales">
                    View Sales Records
                </a>
            </div>

            <a class="back-link"
               href="${pageContext.request.contextPath}/admin/dashboard">
                ← Back to Dashboard
            </a>

        </div>

    </main>

</div>

<script>
    const contextPath = '${pageContext.request.contextPath}';

    // Fetch latest flower rate when a flower is selected
    document.addEventListener("change", function(event) {

        if (!event.target.classList.contains("flower-select")) {
            return;
        }

        const flowerSelect = event.target;
        const flowerId = flowerSelect.value;

        const row = flowerSelect.closest("tr");
        const rateInput = row.querySelector(".flower-rate");
        const quantityInput = row.querySelector(".quantity");
        const amountCell = row.querySelector(".amount");

        // Clear rate if no flower is selected
        if (flowerId === "") {
            rateInput.value = "";
            amountCell.textContent = "0.00";
            calculateTotal();
            return;
        }

        rateInput.value = "";
        amountCell.textContent = "0.00";

        fetch(contextPath + "/flower-rate/latest/" + flowerId)
            .then(function(response) {

                if (!response.ok) {
                    throw new Error("Rate not found");
                }

                return response.json();
            })
            .then(function(rate) {

                rateInput.value = rate;

                const quantity = parseFloat(quantityInput.value) || 0;
                const amount = quantity * rate;

                amountCell.textContent = amount.toFixed(2);

                calculateTotal();
            })
            .catch(function(error) {

                rateInput.value = "";
                amountCell.textContent = "0.00";

                alert("Rate not found for this flower. Please add a flower rate first.");

                calculateTotal();
            });
    });


    // Calculate total amount
    function calculateTotal() {

        let total = 0;

        document.querySelectorAll("#saleItems tr").forEach(function(row) {

            const quantity =
                parseFloat(row.querySelector(".quantity").value) || 0;

            const rate =
                parseFloat(row.querySelector(".flower-rate").value) || 0;

            const amount = quantity * rate;

            row.querySelector(".amount").textContent =
                amount.toFixed(2);

            total += amount;
        });

        document.getElementById("totalAmount").textContent =
            total.toFixed(2);
    }


    // Add a new flower row
    function addRow() {

        const tbody = document.getElementById("saleItems");
        const newRow = tbody.querySelector("tr").cloneNode(true);

        newRow.querySelectorAll("input").forEach(function(input) {
            input.value = "";
        });

        newRow.querySelectorAll("select").forEach(function(select) {
            select.selectedIndex = 0;
        });

        newRow.querySelector(".amount").textContent = "0.00";

        tbody.appendChild(newRow);
    }


    // Remove flower row
    function removeRow(button) {

        const rows = document.querySelectorAll("#saleItems tr");

        if (rows.length > 1) {
            button.closest("tr").remove();
            calculateTotal();
        } else {
            alert("At least one flower item is required.");
        }
    }


    // Recalculate amount when quantity changes
    document.addEventListener("input", function(event) {

        if (event.target.classList.contains("quantity")) {
            calculateTotal();
        }
    });


    // Clear sale form
    function resetSale() {

        setTimeout(function() {

            const rows = document.querySelectorAll("#saleItems tr");

            for (let i = 1; i < rows.length; i++) {
                rows[i].remove();
            }

            const firstRow = document.querySelector("#saleItems tr");

            firstRow.querySelector(".flower-select").selectedIndex = 0;
            firstRow.querySelector(".quantity").value = "";
            firstRow.querySelector(".flower-rate").value = "";
            firstRow.querySelector(".amount").textContent = "0.00";

            document.getElementById("totalAmount").textContent = "0.00";

        }, 10);
    }
</script>

</body>
</html>