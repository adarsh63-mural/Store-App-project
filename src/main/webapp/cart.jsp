
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Shopping Cart</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 30px;
        }

        h1 {
            text-align: center;
        }

        .cart-container {
            max-width: 900px;
            margin: auto;
        }

        .cart-item {
            display: flex;
            align-items: center;
            background: white;
            padding: 20px;
            margin-bottom: 15px;
            border-radius: 10px;
            gap: 25px;
        }

        .cart-item img {
            width: 130px;
            height: 110px;
            object-fit: contain;
        }

        .details {
            flex: 1;
        }

        .price {
            font-size: 18px;
            font-weight: bold;
        }

        .remove {
            background: #e53935;
            color: white;
            padding: 10px 15px;
            text-decoration: none;
            border-radius: 5px;
        }

        .total {
            text-align: right;
            background: white;
            padding: 20px;
            border-radius: 10px;
            font-size: 22px;
            font-weight: bold;
        }

        .shop {
            display: inline-block;
            margin-top: 20px;
            background: #1976d2;
            color: white;
            padding: 12px 20px;
            text-decoration: none;
            border-radius: 5px;
        }

        .empty {
            text-align: center;
            padding: 50px;
            background: white;
            border-radius: 10px;
        }
    </style>
</head>

<body>

<h1>My Shopping Cart</h1>

<div class="cart-container">

    <c:choose>

        <c:when test="${not empty list}">

            <c:set var="total" value="0"/>

            <c:forEach var="item" items="${list}">

                <div class="cart-item">

                    <img src="${pageContext.request.contextPath}/product/image/${item.p.productId}"
                         alt="${item.p.productName}">

                    <div class="details">

                        <h2>${item.p.productName}</h2>

                        <p>${item.p.description}</p>

                        <p class="price">Price: ₹ ${item.p.price}</p>

                        <p>Selected Quantity: ${item.selectedQuantity}</p>

                        <p>
                            Subtotal: ₹ ${item.p.price * item.selectedQuantity}
                        </p>

                    </div>

                    <a class="remove"
                       href="${pageContext.request.contextPath}/cart/remove/${item.cartid}">
                        Remove
                    </a>

                </div>

                <c:set var="total"
                       value="${total + (item.p.price * item.selectedQuantity)}"/>

            </c:forEach>

            <div class="total">
                Total Amount: ₹ ${total}
            </div>

        </c:when>

        <c:otherwise>

            <div class="empty">
                <h2>Your cart is empty!</h2>
                <p>Add some products to your cart.</p>
            </div>

        </c:otherwise>

    </c:choose>

    <a class="shop" href="${pageContext.request.contextPath}/products">
        Continue Shopping
    </a>
	
	<form action="checkout" method="get">
	    <button type="submit" class="place-btn">
	        Place Order
	    </button>
	</form>

</div>

</body>
</html>