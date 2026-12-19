```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Orders - StoreApp</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 1000px;
            margin: auto;
        }

        h2 {
            color: #222;
            margin-bottom: 25px;
        }

        .order-card {
            background: white;
            padding: 25px;
            margin-bottom: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        .order-details {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .order-details p {
            margin: 10px 0;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        th, td {
            padding: 13px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #222;
            color: white;
        }

        .total {
            text-align: right;
            font-size: 20px;
            font-weight: bold;
            margin-top: 20px;
            color: #198754;
        }

        .status {
            color: #198754;
            font-weight: bold;
        }

        .home-btn {
            display: inline-block;
            background: #222;
            color: white;
            padding: 12px 22px;
            text-decoration: none;
            border-radius: 6px;
            margin-top: 20px;
        }

        .empty {
            background: white;
            padding: 30px;
            text-align: center;
            border-radius: 10px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>My Orders</h2>

    <c:if test="${empty l}">
        <div class="empty">
            <h3>No Orders Found!</h3>
            <p>You haven't placed any orders yet.</p>
        </div>
    </c:if>

    <c:forEach var="order" items="${l}">

        <div class="order-card">

            <h3>Order #${order.orderId}</h3>

            <div class="order-details">

                <p><b>Customer Name:</b> ${order.customerName}</p>

                <p><b>Email:</b> ${order.customerEmail}</p>

                <p><b>Shipping Address:</b> ${order.shippingAddress}</p>

                <p><b>Order Date:</b> ${order.orderDate}</p>

                <p>
                    <b>Status:</b>
                    <span class="status">${order.status}</span>
                </p>

            </div>

            <h3>Products Ordered</h3>

            <table>

                <thead>
                    <tr>
                        <th>Product ID</th>
                        <th>Product Name</th>
                        <th>Quantity</th>
                        <th>Price</th>
                        <th>Subtotal</th>
                    </tr>
                </thead>

                <tbody>

                    <c:forEach var="item" items="${order.orderItems}">

                        <tr>
                            <td>${item.product.productId}</td>

                            <td>${item.product.productName}</td>

                            <td>${item.quantity}</td>

                            <td>₹${item.price}</td>

                            <td>₹${item.subtotal}</td>
                        </tr>

                    </c:forEach>

                </tbody>

            </table>

            <div class="total">
                Total Amount: ₹${order.totalAmount}
            </div>

        </div>

    </c:forEach>

    <a href="/" class="home-btn">Continue Shopping</a>

</div>

</body>
</html>
```