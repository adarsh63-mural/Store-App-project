```jsp
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>Customer Details - StoreApp</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        .container {
            max-width: 550px;
            margin: 40px auto;
            background: white;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        }

        h2 {
            text-align: center;
            color: #222;
            margin-bottom: 30px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
            margin-top: 20px;
            color: #333;
        }

        input, textarea {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-size: 15px;
        }

        textarea {
            height: 110px;
            resize: vertical;
        }

        input:focus, textarea:focus {
            outline: none;
            border-color: #198754;
        }

        button {
            width: 100%;
            padding: 14px;
            background: #198754;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            margin-top: 30px;
        }

        button:hover {
            background: #146c43;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
            color: #555;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Customer Details</h2>

    <form action="${pageContext.request.contextPath}/order/confirm"
          >

        <label>Customer Name</label>

        <input type="text"
               name="customerName"
               placeholder="Enter your full name"
               required>

        <label>Email Address</label>

        <input type="email"
               name="customerEmail"
               placeholder="Enter your email"
               required>

        <label>Shipping Address</label>

        <textarea name="shippingAddress"
                  placeholder="Enter your complete address"
                  required></textarea>

        <button type="submit">
            Confirm Order
        </button>

    </form>

    <a href="${pageContext.request.contextPath}/cart" class="back">
        Back to Cart
    </a>

</div>

</body>
</html>
```