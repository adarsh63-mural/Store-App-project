```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Product Details - StoreApp</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #f4f6fb;
            padding: 50px 20px;
        }

        .container {
            max-width: 650px;
            margin: auto;
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }

        h1 {
            color: #243b55;
            margin-bottom: 20px;
        }

        .icon {
            font-size: 50px;
            margin-bottom: 15px;
        }

        .description {
            color: #777;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .price {
            font-size: 30px;
            color: #1769aa;
            font-weight: bold;
            margin-bottom: 25px;
        }

        .info {
            display: flex;
            justify-content: space-between;
            padding: 15px 0;
            border-bottom: 1px solid #eee;
        }

        .info span:first-child {
            color: #777;
        }

        .info span:last-child {
            font-weight: 600;
        }

        .available {
            color: green;
        }

        .unavailable {
            color: red;
        }

        .back-btn {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 22px;
            background: #243b55;
            color: white;
            text-decoration: none;
            border-radius: 8px;
        }
		.cart-btn {
		    display: inline-block;
		    margin-top: 30px;
		    padding: 12px 22px;
		    background: #243b55;
		    color: white;
		    text-decoration: none;
		    border-radius: 8px;
		}
		.home-btn {
		    display: inline-block;
		    margin-top: 30px;
		    padding: 12px 22px;
		    background: #243b55;
		    color: white;
		    text-decoration: none;
		    border-radius: 8px;
		}
		.quantity-section {
		    display: flex;
		    align-items: center;
		    justify-content: space-between;
		    margin-top: 25px;
		    padding: 15px 18px;
		    background: #f4f6fb;
		    border-radius: 10px;
		}

		.quantity-section label {
		    font-size: 16px;
		    font-weight: 600;
		    color: #243b55;
		}

		.quantity-section input {
		    width: 110px;
		    height: 42px;
		    padding: 8px 12px;
		    border: 1px solid #d1d9e6;
		    border-radius: 8px;
		    background: white;
		    color: #243b55;
		    font-size: 16px;
		    font-weight: 600;
		    text-align: center;
		    outline: none;
		    transition: 0.3s ease;
		}

		.quantity-section input:focus {
		    border-color: #1769aa;
		    box-shadow: 0 0 0 3px rgba(23, 105, 170, 0.12);
		}

		.quantity-section input:hover {
		    border-color: #1769aa;
		}
    </style>
	
</head>

<body>

<div class="container">

    <c:choose>

        <c:when test="${not empty product}">

            <div class="icon">🛍️</div>
			<img
			    src="${pageContext.request.contextPath}/product/image/${product.productId}"
			    alt="${product.productName}"
			    width="300"
			    height="250"
			/>

            <h1>${product.productName}</h1>

            <p class="description">
                ${product.description}
            </p>

            <div class="price">
                ₹ ${product.price}
            </div>

            <div class="info">
                <span>Product ID</span>
                <span>${product.productId}</span>
            </div>

            <div class="info">
                <span>Availability</span>

                <c:choose>
                    <c:when test="${product.availability}">
                        <span class="available">Available</span>
                    </c:when>

                    <c:otherwise>
                        <span class="unavailable">Unavailable</span>
                    </c:otherwise>
                </c:choose>
            </div>

            <div class="info">
                <span>Quantity</span>
                <span>${product.quantity}</span>
            </div>

            <div class="info">
                <span>Stock</span>
                <span>${product.stock}</span>
            </div>

        </c:when>

        <c:otherwise>

            <h1>Product Not Found</h1>
            <p>Sorry, this product does not exist.</p>

        </c:otherwise>

    </c:choose>

    <a href="${pageContext.request.contextPath}/products"
       class="back-btn">
        ← Back to Products
    </a>
	<form id="addToCartForm"
	      action="${pageContext.request.contextPath}/cart/add"
	      >

	    <input type="hidden"
	           name="productId"
	           value="${product.productId}">

	    <div class="quantity-section">
	        <label for="quantity">Select Quantity:</label>

	        <input type="number"
	               id="quantity"
	               name="quantity"
	               value="1"
	               min="1"
	               max="${product.stock}"
	               required>
	    </div>

	    <button type="submit" class="cart-btn">
	        🛒 Add to Cart
	    </button>
		<a href="/" class="home-btn">Home</a>

	</form>
</div>
<script>
document.getElementById("addToCartForm")
    .addEventListener("submit", async function(event) {

        event.preventDefault();

        const form = this;
        const formData = new FormData(form);
        const params = new URLSearchParams(formData);

        try {

            const response = await fetch(
                form.action + "?" + params.toString(),
                {
                    method: "GET"
                }
            );

            const message = await response.text();

            if (!response.ok) {
                throw new Error(message);
            }

            alert(message);

        }
        catch (error) {

            alert("Failed to add product: " + error.message);

        }

    })
	</script>


</body>
</html>
```