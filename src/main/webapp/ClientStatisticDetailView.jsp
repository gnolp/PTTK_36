<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ClientStatisticDetailView</title>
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
        
        .date-input-group {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .date-input {
            display: flex;
            flex-direction: column;
            gap: 5px;
        }
        
        .date-input input {
            padding: 8px 12px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            width: 150px;
            cursor: pointer;
        }
        
        .date-input input:disabled {
            background-color: #f8f9fa;
            cursor: not-allowed;
            opacity: 0.7;
        }
        
        .date-input-wrapper {
            position: relative;
            display: inline-block;
        }
        
        .calendar-icon {
            position: absolute;
            right: 8px;
            top: 50%;
            transform: translateY(-50%);
            pointer-events: none;
            color: #6c757d;
        }
        
        .date-input label {
            font-size: 12px;
            color: #6c757d;
        }
        
        .view-btn {
            background-color: #6f42c1;
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 4px;
            cursor: pointer;
            height: fit-content;
        }
        
        .view-btn:hover {
            background-color: #5a32a3;
        }
        
        .client-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
        }
        
        .back-btn {
            background: none;
            border: none;
            font-size: 20px;
            cursor: pointer;
            color: #6c757d;
        }
        
        .back-btn:hover {
            color: #dc3545;
        }
        
        .client-name {
            font-size: 24px;
            font-weight: bold;
            color: #343a40;
        }
        
        .order-list {
            background-color: #007bff;
            border-radius: 8px;
            padding: 20px;
            max-height: 500px;
            overflow-y: auto;
        }
        
        .order-item {
            background-color: white;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 15px;
            cursor: pointer;
            transition: transform 0.2s;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .order-item:hover {
            transform: translateY(-2px);
        }
        
        .order-date {
            font-weight: bold;
            color: #343a40;
            min-width: 200px;
        }
        
        .order-description {
            flex-grow: 1;
            color: #6c757d;
        }
        
        .order-amount {
            font-weight: bold;
            color: #28a745;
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
        <h4 class="mb-0">ClientStatisticDetailView</h4>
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
        <!-- Date Range Selection -->
        <div class="date-input-group">
            <div class="date-input">
                <label>Start</label>
                <div class="date-input-wrapper">
                    <input type="date" id="startDate" name="startDate" value="${tmpstartDate != null && !empty tmpstartDate ? tmpstartDate : '2025-08-17'}" 
                           onchange="updateDateDisplay()" disabled>
                    <i class="bi bi-calendar calendar-icon"></i>
                </div>
                <label style="font-size: 10px;">Date selected</label>
            </div>
            <div class="date-input">
                <label>End</label>
                <div class="date-input-wrapper">
                    <input type="date" id="endDate" name="endDate" value="${tmpendDate != null && !empty tmpendDate ? tmpendDate : '2025-08-17'}" 
                           onchange="updateDateDisplay()" disabled>
                    <i class="bi bi-calendar calendar-icon"></i>
                </div>
                <label style="font-size: 10px;">Date selected</label>
            </div>
        </div>

        <!-- Client Header -->
        <div class="client-header">
            <button class="back-btn" onclick="goBack()">
                <i class="bi bi-arrow-left"></i>
            </button>
            <div class="client-name">${client.name}</div>
        </div>

        <!-- Order List -->
        <div class="order-list">
            <c:choose>
                <c:when test="${orders != null && !orders.isEmpty()}">
                	<div class="order-item order-header">
		                <div class="order-date"><strong>Time</strong></div>
		                <div class="order-description"><strong>Payment Method</strong></div>
		                <div class="order-amount"><strong>Total</strong></div>
		            </div>
                    <c:forEach var="order" items="${orders}">
                        <div class="order-item" onclick="viewOrderDetail('${order.id}')">
                            <div class="order-date format-date">${order.time}</div>
                            <div class="order-description">${order.paymentMethod}</div>
                            <div class="order-amount">
                                <fmt:formatNumber value="${order.totalPay}" pattern="#,###" /> VND
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="text-center text-white">
                        <p>No orders found for this client in the selected date range.</p>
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
        
        function formatDateForDisplay(dateString) {
            // Convert from MM/DD/YYYY to YYYY-MM-DD for HTML date input
            if (!dateString) return '';
            const parts = dateString.split('/');
            if (parts.length === 3) {
                return `\${parts[2]}-\${parts[0].padStart(2, '0')}-\${parts[1].padStart(2, '0')}`;
            }
            return dateString;
        }
        
        function updateDateDisplay() {
            // This function can be used to update any display elements when dates change
            console.log('Date updated');
        }
        
        function viewOrderDetail(orderId) {
            window.location.href = '${pageContext.request.contextPath}/StatisticServlet?action=viewOrderDetail&orderId=' + orderId;
        }
        
        function goBack() {
            // Use browser history to go back and maintain state
            window.history.back();
        }
        
        // Initialize date inputs with proper format when page loads
        document.addEventListener('DOMContentLoaded', function() {
            const startDateInput = document.getElementById('startDate');
            const endDateInput = document.getElementById('endDate');
            
            // Convert server date format (MM/DD/YYYY) to HTML date format (YYYY-MM-DD)
            if (startDateInput.value && startDateInput.value.includes('/')) {
                startDateInput.value = formatDateForDisplay(startDateInput.value);
            }
            if (endDateInput.value && endDateInput.value.includes('/')) {
                endDateInput.value = formatDateForDisplay(endDateInput.value);
            }
        });
        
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
    <script>
	// Đoạn mã này sẽ chạy sau khi trang đã tải xong
	document.addEventListener('DOMContentLoaded', function() {
	    // Tìm tất cả các phần tử có class là "format-date"
	    const dateElements = document.querySelectorAll('.format-date');
	
	    dateElements.forEach(function(element) {
	        // Lấy chuỗi ngày tháng ISO từ nội dung của thẻ, .trim() để xóa khoảng trắng thừa
	        const isoDateString = element.textContent.trim();
	        
	        // Nếu chuỗi rỗng thì bỏ qua để tránh lỗi
	        if (!isoDateString) return;
	
	        // Chuyển chuỗi thành đối tượng Date của JavaScript
	        const date = new Date(isoDateString);
	
	        // Lấy ngày, tháng, năm
	        const day = String(date.getDate()).padStart(2, '0');
	        const month = String(date.getMonth() + 1).padStart(2, '0'); // Tháng trong JS bắt đầu từ 0
	        const year = date.getFullYear();
	
	        // Lấy giờ, phút, giây
	        const hours = String(date.getHours()).padStart(2, '0');
	        const minutes = String(date.getMinutes()).padStart(2, '0');
	        const seconds = String(date.getSeconds()).padStart(2, '0');
	
	        // Tạo chuỗi đã định dạng theo ý muốn (ví dụ: 15:30:55 29-10-2025)
	        const formattedDateTime = `\${hours}:\${minutes}:\${seconds} \${day}-\${month}-\${year}`;
	
	        // Cập nhật lại nội dung của thẻ
	        element.textContent = formattedDateTime;
	    });
	});
	</script>
</body>
</html>
</body>
</html>
