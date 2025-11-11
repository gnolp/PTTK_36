<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ClientOrderDetailView</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #f9f9fb;
            margin: 0;
            padding: 0;
        }
        
        .header {
            background-color: #343a40;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .sidebar {
            background-color: #e9ecef;
            height: calc(100vh - 60px);
            width: 250px;
            position: fixed;
            top: 60px;
            left: 0;
            padding: 20px 0;
            overflow-y: auto;
        }
        
        .main-content {
            margin-left: 250px;
            margin-top: 60px;
            padding: 20px;
            min-height: calc(100vh - 100px);
            background-color: white;
        }
        
        .admin-section {
            padding: 15px 20px;
            border-bottom: 1px solid #dee2e6;
            margin-bottom: 10px;
        }
        
        .admin-section i {
            margin-right: 10px;
            color: #6c757d;
        }
        
        .nav-item {
            padding: 10px 20px;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        
        .nav-item:hover {
            background-color: #f8f9fa;
        }
        
        .nav-item.active {
            background-color: #dc3545;
            color: white;
        }
        
        .dropdown-toggle {
            display: flex;
            justify-content: space-between;
            align-items: center;
            width: 100%;
            background: none;
            border: none;
            padding: 10px 20px;
            text-align: left;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        
        .dropdown-toggle:hover {
            background-color: #f8f9fa;
        }
        
        .dropdown-menu {
            display: block;
            background-color: white;
            border-left: 3px solid #dc3545;
            margin-left: 20px;
        }
        
        .dropdown-item {
            padding: 8px 20px;
            color: #6c757d;
            text-decoration: none;
            display: block;
            transition: all 0.2s;
        }
        
        .dropdown-item:hover {
            background-color: #dc3545;
            color: white;
            text-decoration: none;
        }
        
        .dropdown-item.active {
            background-color: #dc3545;
            color: white;
        }
        
        .back-btn {
            background: none;
            border: none;
            font-size: 20px;
            cursor: pointer;
            color: #6c757d;
            margin-bottom: 20px;
        }
        
        .back-btn:hover {
            color: #dc3545;
        }
        
        .order-details-container {
            background-color: #007bff;
            border-radius: 8px;
            padding: 20px;
            min-height: 400px;
        }
        
        .product-item {
            background-color: white;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 15px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .product-icon {
            width: 40px;
            height: 40px;
            background-color: #e9ecef;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .product-info {
            flex-grow: 1;
        }
        
        .product-name {
            font-weight: bold;
            margin-bottom: 5px;
            color: #343a40;
        }
        
        .product-description {
            color: #6c757d;
            font-size: 14px;
        }
        
        .product-price {
            font-weight: bold;
            color: #28a745;
        }
        
        .total-section {
            background-color: white;
            border-radius: 8px;
            padding: 15px;
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .total-label {
            font-weight: bold;
            color: #343a40;
        }
        
        .total-amount {
            font-weight: bold;
            color: #28a745;
            font-size: 18px;
        }
        .admin-section a {
		    text-decoration: none;
		    color: black;
		}
		
		.admin-section a:hover {
		    text-decoration: none;
		    color: black;
		}
        
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <h4 class="mb-0">ClientOrderDetailView</h4>
    </div>

    <!-- Sidebar -->
    <div class="sidebar">
        <!-- Admin Section -->
        <div class="admin-section">
            <a href="${pageContext.request.contextPath}/StatisticServlet" class="admin-section">
			    <i class="bi bi-house"></i>
			    <strong>Admin</strong>
			</a> 
        </div>
        
        <!-- Statistics Dropdown -->
        <div class="nav-item">
            <button class="dropdown-toggle" onclick="toggleDropdown()">
                <span>Statistics</span>
                <i class="bi bi-chevron-down" id="dropdown-icon"></i>
            </button>
            <div class="dropdown-menu" id="dropdown-menu">
                <a href="${pageContext.request.contextPath}/StatisticServlet?action=goToStatisticView" 
                   class="dropdown-item active">Statistics Client By Revenue</a>
                <a href="#" class="dropdown-item">Statistics ...</a>
            </div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <!-- Back Button -->
        <button class="back-btn" onclick="goBack()">
            <i class="bi bi-arrow-left"></i>
        </button>

        <!-- Order Details -->
        <div class="order-details-container">
            <c:choose>
                <c:when test="${orderDetails != null && !orderDetails.isEmpty()}">
                    <c:forEach var="detail" items="${orderDetails}">
                        <div class="product-item">
                            <div class="product-icon">
                                <i class="bi bi-box"></i>
                            </div>
                            <div class="product-info">
                                <div class="product-name">${detail.goods.name}</div>
                                <div class="ml-5">                  x 
                                	<fmt:formatNumber value="${detail.quantity}"/> </div>
                            </div>	
                            
                            <div class="product-price">
                                <fmt:formatNumber value="${detail.priceOfOne}" pattern="#,###" /> VND
                            </div>
                        </div>
                    </c:forEach>
                    
                    <!-- Total Section -->
                    <div class="total-section">
                        <div class="total-label">total:</div>
                        <div class="total-amount">
                            <fmt:formatNumber value="${order.totalPay}" pattern="#,###" /> VND
                        </div>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="text-center text-white">
                        <p>No order details found.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function toggleDropdown() {
            const dropdown = document.getElementById('dropdown-menu');
            const icon = document.getElementById('dropdown-icon');
            
            if (dropdown.classList.contains('show')) {
                dropdown.classList.remove('show');
                icon.classList.remove('bi-chevron-up');
                icon.classList.add('bi-chevron-down');
            } else {
                dropdown.classList.add('show');
                icon.classList.remove('bi-chevron-down');
                icon.classList.add('bi-chevron-up');
            }
        }
        
        function goBack() {
            // Use browser history to go back and maintain state
            window.history.back();
        }
        
        // Close dropdown when clicking outside
        document.addEventListener('click', function(event) {
            const dropdown = document.getElementById('dropdown-menu');
            const toggle = document.querySelector('.dropdown-toggle');
            
            if (!toggle.contains(event.target) && !dropdown.contains(event.target)) {
                dropdown.classList.remove('show');
                document.getElementById('dropdown-icon').classList.remove('bi-chevron-up');
                document.getElementById('dropdown-icon').classList.add('bi-chevron-down');
            }
        });
    </script>
</body>
</html>
