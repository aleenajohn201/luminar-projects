<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Flora Shop Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #FFFBEA;
        }

        .dashboard-container {
            display: flex;
            width: 100%;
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

        /* Logo */
        .logo {
            width: 100%;
            min-height: 75px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 23px;
            font-weight: bold;
            color: white;
            border-bottom: 1px solid rgba(255, 255, 255, 0.25);
        }

        /* Sidebar menu */
        .sidebar nav.menu {
            display: flex;
            flex-direction: column;
            gap: 8px;
            width: 100%;
            padding: 20px 15px;
        }

        .sidebar nav.menu a {
            display: flex;
            align-items: center;
            justify-content: flex-start;
            width: 100%;
            min-height: 45px;
            padding: 12px 15px;
            color: white;
            text-decoration: none;
            text-align: left;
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
            background: #FFFBEA;
        }

        /* Header */
        .header {
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-bottom: 20px;
            border-bottom: 1px solid #E8DDBB;
        }

        .header h2 {
            color: #A67C16;
            font-size: 25px;
            margin: 0;
        }

        /* Logged-in admin */
        .user-info {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #78643A;
            font-size: 15px;
            font-weight: bold;
        }

        /* Mobile responsive design */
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
                padding: 10px 12px;
            }

            .main-content {
                padding: 20px;
            }

            .header {
                flex-wrap: wrap;
                gap: 15px;
            }
        }
    </style>
</head>

<body>

    <div class="dashboard-container">

        <!-- Sidebar -->
        <aside class="sidebar">

            <div class="logo">
                Flora Shop
            </div>

            <nav class="menu">

                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="active">
                    Dashboard
                </a>

                <a href="${pageContext.request.contextPath}/flowers">
                    Add Flower
                </a>

                <a href="${pageContext.request.contextPath}/flower-rate">
                    Flower Rate
                </a>

                <a href="${pageContext.request.contextPath}/stock">
                    Harvest / Stock
                </a>

                <a href="${pageContext.request.contextPath}/register">
                    Customers
                </a>

                <a href="${pageContext.request.contextPath}/sale">
                    Sale
                </a>

                <a href="${pageContext.request.contextPath}/payment">
                    Payment
                </a>

            </nav>

        </aside>

        <!-- Main content -->
        <main class="main-content">

            <div class="header">

                <h2>Dashboard</h2>

                <div class="user-info">
                    <span>👤</span>
                    <span>${sessionScope.loggedInAdmin}</span>
                </div>

            </div>

        </main>

    </div>

</body>
</html>