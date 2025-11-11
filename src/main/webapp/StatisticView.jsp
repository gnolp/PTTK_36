<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StatisticView</title>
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
        
        .client-list {
            background-color: #007bff;
            border-radius: 8px;
            padding: 20px;
            max-height: 500px;
            overflow-y: auto;
        }
        
        .client-item {
            background-color: white;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 15px;
            cursor: pointer;
            transition: transform 0.2s;
        }
        
        .client-item:hover {
            transform: translateY(-2px);
        }
        
        .client-icon {
            width: 40px;
            height: 40px;
            background-color: #e9ecef;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .client-info {
            flex-grow: 1;
        }
        
        .client-name {
            font-weight: bold;
            margin-bottom: 5px;
        }
        
        .client-description {
            color: #6c757d;
            font-size: 14px;
        }
        
        .client-revenue {
            font-weight: bold;
            color: #28a745;
        }
        
        .footer {
            background-color: #343a40;
            color: white;
            padding: 10px 20px;
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            height: 40px;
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
        <h4 class="mb-0">StatisticView</h4>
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
                    <input type="date" id="startDate" name="startDate" value="${startDate != null && !empty startDate ? startDate : '2025-08-17'}" 
                           onchange="updateDateDisplay()">
                    <i class="bi bi-calendar calendar-icon"></i>
                </div>
                <label style="font-size: 10px;">${clients != null ? 'Date selected' : 'Click to select date'}</label>
            </div>
            <div class="date-input">
                <label>End</label>
                <div class="date-input-wrapper">
                    <input type="date" id="endDate" name="endDate" value="${endDate != null && !empty endDate ? endDate : '2025-08-17'}" 
                           onchange="updateDateDisplay()">
                    <i class="bi bi-calendar calendar-icon"></i>
                </div>
                <label style="font-size: 10px;">${clients != null ? 'Date selected' : 'Click to select date'}</label>
            </div>
            <button class="view-btn" onclick="viewStatistics()">
                <i class="bi bi-eye"></i> View
            </button>
        </div>

        <!-- Client List -->
        <div class="client-list">
            <c:choose>
                <c:when test="${clients != null && !clients.isEmpty()}">
                    <c:forEach var="client" items="${clients}">
                        <div class="client-item" onclick="viewClientDetail('${client.id}')">
                            <div class="client-icon">
                                <i class="bi bi-person"></i>
                            </div>
                            <div class="client-info">
                                <div class="client-name">${client.name}</div>
                                <div class="client-description">${client.phone}</div>
                            </div>
                            <div class="client-revenue">
                                <fmt:formatNumber value="${client.totalRevenue}" pattern="#,###" /> VND
                            </div>
                        </div>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <div class="text-center text-white">
                        <p>No client data available. Please select date range and click View.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <!-- Footer -->
    <div class="footer">
        <div class="text-center">
            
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
        
        function viewStatistics() {
            const startDate = document.getElementById('startDate').value;
            const endDate = document.getElementById('endDate').value;
            
            if (!startDate || !endDate) {
                alert('Please select both start and end dates');
                return;
            }
            console.log("startDate: ",typeof startDate);
            console.log("EndDate: ", typeof endDate);
            // Convert from YYYY-MM-DD to MM/DD/YYYY format for backend
            const formattedStartDate = formatDateForBackend(startDate);
            const formattedEndDate = formatDateForBackend(endDate);
            console.log("startDate after format: ", formattedStartDate);
            console.log("endDate after format: ", formattedStartDate);
            window.location.href = '${pageContext.request.contextPath}/StatisticServlet?action=viewClientStatistics&startDate=' + 
                                 encodeURIComponent(formattedStartDate) + '&endDate=' + encodeURIComponent(formattedEndDate);
        }
        function formatDateForBackend(dateString) {
        	console.log(dateString);
            const [year, month, day] = dateString.split("-");
            console.log(year);
            console.log(month);
            console.log(day);
            const result = `\${month}/\${day}/\${year}`;;
            console.log(" v2: in func - result:", result); 
            return result;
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
        
        function viewClientDetail(clientId) {
            const startDate = document.getElementById('startDate').value;
            const endDate = document.getElementById('endDate').value;
            
            // Convert from YYYY-MM-DD to MM/DD/YYYY format for backend
            const formattedStartDate = formatDateForBackend(startDate);
            const formattedEndDate = formatDateForBackend(endDate);
            
            window.location.href = '${pageContext.request.contextPath}/StatisticServlet?action=viewClientDetail&clientId=' + 
                                  clientId + '&startDate=' + encodeURIComponent(formattedStartDate) + '&endDate=' + encodeURIComponent(formattedEndDate);
        }
        
        function updateDateDisplay() {
            // This function can be used to update any display elements when dates change
            console.log('Date updated');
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
</body>
</html>
