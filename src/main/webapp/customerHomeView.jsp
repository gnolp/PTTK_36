<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

   
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>CustomerHomeViews</title>
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
	<style>
        body {
            background-color: #f8f9fa;
        }
        .sidebar {
            background-color: #ffffff;
            height: 100vh;
            border-right: 1px solid #dee2e6;
            position: fixed;
            top: 0;
            left: 0;
        }
        .sidebar img {
            cursor: pointer;
            transition: 0.2s;
        }
        .sidebar img:hover {
            transform: scale(1.1);
        }
        .main-content {
            margin-left: 90px; /* chừa chỗ cho sidebar */
        }
    </style>
</head>
<body>
	<div class = "container-fluid">
		<div class = "row">
			<div class="col-2 col-md-1 sidebar d-flex flex-column align-items-center py-4">
                <a href="${pageContext.request.contextPath}/" class="mb-4">
                    <img alt="home" height="40" width="40"
                         src="${pageContext.request.contextPath}/assets/svg/home-svgrepo-com.svg">
                </a>
                <a href="SearchServlet?action=goToResultSearchView">
                    <img alt="search" height="40" width="40"
                         src="${pageContext.request.contextPath}/assets/svg/search-square-svgrepo-com.svg">
                </a>
            </div>
			<div class="col-10 col-md-4 d-flex flex-column align-items-center py-4">
                <div class ="row">
                	<h1>
                		36: Shopman
                	</h1>
                </div>
            </div>
		</div>
	</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>