<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết sản phẩm</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f8f9fa;
        }
		.attr-card {
		  border: 1px solid #dee2e6;
		  border-radius: 10px;
		  padding: 12px 16px;
		  background-color: #ffffff;
		  transition: all 0.2s ease-in-out;
		}
		
		.attr-card:hover {
		  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
		  transform: translateY(-2px);
		}
		
		.attr-label {
		  font-weight: 600;
		  color: #495057;
		  font-size: 0.95rem;
		  margin-bottom: 4px;
		}
		
		.attr-value {
		  color: #212529;
		  font-size: 1rem;
		  margin: 0;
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

    <div class="container-fluid">
        <div class="row">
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

            <!-- Nội dung chính -->
            <div class="col main-content py-5">
                <div class="container">
                    <!-- Nút trở về -->
                    <div class="mb-3">
                        <a href="javascript:history.back()" class="text-dark text-decoration-none">
                            <i class="bi bi-arrow-left"></i> Quay lại
                        </a>
                    </div>

                    <!-- Hàng chính: ảnh + thông tin -->
                    <div class="row g-5">
                        <!-- Ảnh sản phẩm -->
                        <div class="col-md-5 text-center">
                            <img src="${pageContext.request.contextPath}/${product.image}"
                                 class="img-fluid rounded shadow-sm" alt="${product.name}">
                        </div>

                        <!-- Thông tin sản phẩm -->
                        <div class="col-md-7">
						    <h3 class="fw-bold">${product.name}</h3>
						
						    <span class="badge bg-success mb-2">Tag</span>
						
						    <h2 class="text-dark fw-bold">
						        <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="" groupingUsed="true" minFractionDigits="2" />đ
						    </h2>
						
						    <!-- Thẻ chứa mô tả -->
						    <p class="text-muted" id="descText"></p>
						
						    <!-- Thẻ chứa các thuộc tính -->
						    <div class="row mt-4" id="descAttrs"></div>
						    <button class="btn btn-dark w-100 py-2">Mua ngay</button>
						
						    <div class="accordion mt-4" id="accordionDetail">
						        <div class="accordion-item">
						            <h2 class="accordion-header">
						                <button class="accordion-button collapsed fw-semibold" type="button"
						                        data-bs-toggle="collapse" data-bs-target="#collapseInfo">
						                    Thông tin thêm
						                </button>
						            </h2>
						            <div id="collapseInfo" class="accordion-collapse collapse" data-bs-parent="#accordionDetail">
						                <div class="accordion-body">
						                    Chưa có thông tin chi tiết.
						                </div>
						            </div>
						        </div>
						    </div>
						</div>
                    </div> <!-- end row -->
                </div>
            </div>
        </div>
    </div>
<script>
document.addEventListener("DOMContentLoaded", function() {
    const desc = '${fn:replace(product.description, "'", "\\'")}';
    console.log("desc raw =", desc);

    try {
        const data = JSON.parse(desc);
        console.log("data =", data);

        const textEl = document.getElementById("descText");
        const attrsEl = document.getElementById("descAttrs");

        if (data.text) textEl.textContent = data.text;
		
        Object.entries(data).forEach(([key, value]) => {
            if (key !== "text") {
                console.log("key:", key);
                console.log("value: ",value);
                const col = document.createElement("div");
                col.className = "col-md-6 mb-3";
                col.innerHTML = `
                	  <div class="attr-card">
                	    <label class="attr-label text-capitalize">\${key}</label>
                	    <p class="attr-value mb-0">\${value}</p>
                	  </div>
                	`;
                attrsEl.appendChild(col);
            }
        });

    } catch (e) {
        console.error("Lỗi parse JSON description:", e, desc);
        document.getElementById("descText").textContent = "Không thể hiển thị mô tả sản phẩm.";
    }
});
</script>


    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
