```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Order Successful</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7f6;
            margin: 0;
            padding: 40px 15px;
        }

        .container {
            background: white;
            max-width: 550px;
            margin: 30px auto;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        .success {
            text-align: center;
        }

        .checkmark {
            width: 75px;
            height: 75px;
            background: #28a745;
            color: white;
            border-radius: 50%;
            font-size: 45px;
            line-height: 75px;
            margin: auto;
        }

        h1 {
            color: #28a745;
        }

        .details {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-top: 25px;
        }

        .details h3 {
            color: #333;
            border-bottom: 1px solid #ddd;
            padding-bottom: 12px;
        }

        .detail-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin: 15px 0;
        }

        .detail-row span:first-child {
            color: #666;
            font-weight: bold;
        }

        .detail-row span:last-child {
            color: #222;
            text-align: right;
        }

        .address {
            margin-top: 15px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .btn {
            display: block;
            text-align: center;
            margin-top: 25px;
            padding: 13px;
            background: #28a745;
            color: white;
            text-decoration: none;
            border-radius: 7px;
        }

        .btn:hover {
            background: #218838;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="success">
        <div class="checkmark">✓</div>

        <h1>Order Placed Successfully!</h1>

        <p>Thank you for shopping with us.</p>
        <p>Your order has been confirmed.</p>
    </div>

    <div class="details">

        <h3>Order Details</h3>

        <div class="detail-row">
            <span>Order ID</span>
            <span>${order.orderId}</span>
        </div>

        <div class="detail-row">
            <span>Customer Name</span>
            <span>${order.customerName}</span>
        </div>

        <div class="detail-row">
            <span>Email</span>
            <span>${order.customerEmail}</span>
        </div>

        <div class="detail-row">
            <span>Order Date</span>
            <span>${order.orderDate}</span>
        </div>

        <div class="address">
            <strong>Shipping Address:</strong>
            <p>${order.shippingAddress}</p>
        </div>

    </div>

    <a href="${pageContext.request.contextPath}/products" class="btn">
        Continue Shopping
    </a>

</div>

</body>
</html>
```