<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Result Search View</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background-color: #f9f9fb;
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
        .search-bar {
            background-color: #f4f0f9;
            border-radius: 30px;
            padding: 10px 20px;
            width: 400px;
        }
        .search-bar input {
            border: none;
            outline: none;
            background: transparent;
            width: 100%;
        }
        .card {
            border-radius: 12px;
            transition: 0.2s;
        }
        .card:hover {
            transform: translateY(-3px);
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }
        .product-img {
            width: 100px;
            height: 100px;
            object-fit: contain;
            border-radius: 10px;
        }
    </style>
</head>
<body>

<div class="container-fluid p-0">
    <div class="row g-0">
        <!-- Sidebar -->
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

        <!-- Main content -->
        <div class="col main-content px-5 py-4">
            <!-- Search bar -->
            <div class="d-flex align-items-center mb-4">
                <form class="d-flex align-items-center" action="${pageContext.request.contextPath}/SearchServlet" method="get" onsubmit="return validateSearch(event)">
                    <div class="search-bar d-flex align-items-center">
                        <i class="bi bi-list fs-5 me-2"></i>
                        <input type="hidden" name="action" value="search">
                        <input id ="keyword" type="text" name="keyword" required placeholder="Enter something here!" />
                        <button type="submit" class="btn p-0"><i class="bi bi-search"></i></button>
                    </div>
                </form>
            </div>

            <h5 class="fw-bold mb-1" id = "tilResults" style ="display: none">Kết quả</h5>
            <p class="text-muted mb-4" id = "results" style="display: none"></p>

            <!-- Danh sách sản phẩm -->
            <div class="d-flex flex-column gap-3">
                <c:forEach var="product" items="${results}">
                    <div class="card p-3">
                        <div class="d-flex align-items-center gap-3">
                            <img src="${product.image}" class="product-img" alt="${product.name}">
                            <div class="flex-grow-1">
                                <h5 class="fw-bold mb-1">${product.name}</h5>
                                <p class="text-muted" id="descText"></p>
                                <script>
                                	document.addEventListener("DOMContentLoaded", function() {
                                		const desc = '${fn:replace(product.description, "'", "\\'")}';
                                		try {
                                	        const data = JSON.parse(desc);
                                	        console.log("data =", data);

                                	        const textEl = document.getElementById("descText");
                                	        const attrsEl = document.getElementById("descAttrs");

                                	        if (data.text) textEl.textContent = data.text;
                                		} catch (e) {
                                	        console.error("Lỗi parse JSON description:", e, desc);
                                	        document.getElementById("descText").textContent = "Không thể hiển thị mô tả sản phẩm.";
                                	    }
                                	});
                                </script>
                                <a href="${pageContext.request.contextPath}/SearchServlet?action=details&&id=${product.id}" class="btn btn-outline-dark">View Detail</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                
            </div>
        </div>
    </div>
</div>
<c:set var="resultSize" value="${fn:length(results)}" />
<script>
	document.addEventListener("DOMContentLoaded", function(){
		var resultSize = ${resultSize != null ? resultSize : 0};
		var key = "${key}";
		if(resultSize > 0){
			document.getElementById("tilResults").style.display = "block";
			document.getElementById("results").textContent = resultSize + " kết quả";
			document.getElementById("results").style.display = "block";
			document.getElementById("keyword").value = key;
		}
		else if(key.length>0){
			document.getElementById("tilResults").style.display = "block";
			document.getElementById("results").textContent = "Không có kết quả phù hợp!";
			document.getElementById("results").style.display = "block";
			document.getElementById("keyword").value = key;
		}
	});
	function validateSearch(event) {
	    const input = document.getElementById('keyword');
	    const trimmed = input.value.trim();
	    if (trimmed === "") {

	        alert("Please enter a keyword!");
	        event.preventDefault();
	        return false;
	    }
	    input.value = trimmed;
	    return true;
	};
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
