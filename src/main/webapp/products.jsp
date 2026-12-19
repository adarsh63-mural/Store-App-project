
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Product Store</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #f4f6fb;
            color: #222;
        }

        header {
            background: linear-gradient(135deg, #141e30, #243b55);
            color: white;
            padding: 35px;
            text-align: center;
        }

        header h1 {
            font-size: 35px;
            margin-bottom: 10px;
        }

        header p {
            color: #d5dce8;
        }

        .container {
            max-width: 1100px;
            margin: 45px auto;
            padding: 20px;
        }

        .section-title {
            font-size: 25px;
            margin-bottom: 25px;
        }

        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
            gap: 25px;
        }

        .product-card {
            background: white;
            padding: 30px;
            border-radius: 16px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
            transition: 0.3s;
            text-decoration: none;
            color: #222;
            border: 1px solid #edf0f5;
        }

        .product-card:hover {
            transform: translateY(-7px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.12);
        }

        .product-icon {
            font-size: 35px;
            margin-bottom: 20px;
        }

        .product-card h2 {
            font-size: 20px;
            margin-bottom: 15px;
        }

        .price {
            font-size: 23px;
            font-weight: bold;
            color: #1769aa;
            margin-bottom: 20px;
        }

        .view-btn {
            display: inline-block;
            background: #1769aa;
            color: white;
            padding: 10px 18px;
            border-radius: 7px;
            font-size: 14px;
        }

        .empty {
            text-align: center;
            padding: 50px;
            color: #777;
        }

        footer {
            text-align: center;
            padding: 25px;
            color: #888;
        }
		.home-btn{
			text-align: right;
			color:white;
		}
    </style>
</head>

<body>

<header>
    <h1>Welcome to Our Store</h1>
    <p>Explore our collection of quality products</p>
	<a href="/" class="home-btn" >Home</a>
</header>

<div class="container">

    <h2 class="section-title">Our Products</h2>

    <div class="product-grid">

        <c:forEach var="product" items="${list}">

            <a href="${pageContext.request.contextPath}/product/${product.productId}"
               class="product-card">

			   <img
			       src="${pageContext.request.contextPath}/product/image/${product.productId}"
			       alt="${product.productName}"
			       width="200"
			       height="150"
			   /> 
			   <div class="product-icon">🛍️</div>

                <h2>${product.productName}</h2>

                <div class="price">
                    ₹ ${product.price}
                </div>

                <span class="view-btn">View Details →</span>

            </a>

        </c:forEach>

    </div>

    <c:if test="${empty products}">
        <div class="empty">
            <h2>No Products Available</h2>
            <p>Check back later for new products.</p>
        </div>
    </c:if>

</div>

<footer>
    © 2026 Our Store | All Rights Reserved
</footer>

</body>
</html>
```