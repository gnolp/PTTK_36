<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>ManagerHomeView</title>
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
            display: none;
            background-color: white;
            border-left: 3px solid #dc3545;
            margin-left: 20px;
        }
        
        .dropdown-menu.show {
            display: block;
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
        
        .code-icon {
            color: white;
            font-size: 18px;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <h4 class="mb-0">ManagerHomeView</h4>
        <i class="code-icon">&lt;/&gt;</i>
    </div>

    <!-- Sidebar -->
    <div class="sidebar">
        <!-- Admin Section -->
        <div class="admin-section">
            <i class="bi bi-house"></i>
            <strong>Admin</strong>
        </div>
        
        <!-- Statistics Dropdown -->
        <div class="nav-item">
            <button class="dropdown-toggle" onclick="toggleDropdown()">
                <span>Statistics</span>
                <i class="bi bi-chevron-down" id="dropdown-icon"></i>
            </button>
            <div class="dropdown-menu" id="dropdown-menu">
                <a href="${pageContext.request.contextPath}/StatisticServlet?action=goToStatisticView" 
                   class="dropdown-item">Statistics Client By Revenue</a>
                <a href="#" class="dropdown-item">Statistics ...</a>
            </div>
        </div>
    </div>

    <!-- Main Content -->
    <div class="main-content">
        <div class="container-fluid">
            <div class="row">
                <div class="col-12">
                    <div class="text-center mt-5">
                        <h2>Welcome to Manager Dashboard</h2>
                        <p class="text-muted">Select a statistics option from the sidebar to get started.</p>
                    </div>
                </div>
            </div>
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
