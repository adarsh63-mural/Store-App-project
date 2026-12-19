
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>ShopEase | Home</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            background: #f7f8fc;
            color: #202a44;
        }

        /* Navigation */

        nav {
            height: 80px;
            padding: 0 8%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: white;
            box-shadow: 0 3px 15px rgba(0,0,0,0.05);
        }

        .logo {
            font-size: 27px;
            font-weight: bold;
            color: #3157d5;
        }

        nav a {
            text-decoration: none;
            color: #333;
            font-weight: 600;
            margin-left: 30px;
        }

        nav a:hover {
            color: #3157d5;
        }

        /* Hero section */

        .hero {
            min-height: 560px;
            padding: 80px 10%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            background: linear-gradient(120deg, #172554, #3157d5);
            color: white;
        }

        .hero-content {
            max-width: 600px;
        }

        .hero h1 {
            font-size: 55px;
            line-height: 1.2;
            margin-bottom: 25px;
        }

        .hero p {
            font-size: 18px;
            line-height: 1.8;
            color: #dce5ff;
            margin-bottom: 35px;
        }

        .hero-image {
            font-size: 150px;
            background: rgba(255,255,255,0.12);
            width: 300px;
            height: 300px;
            border-radius: 50%;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .explore-btn {
            display: inline-block;
            background: white;
            color: #3157d5;
            text-decoration: none;
            padding: 16px 32px;
            border-radius: 9px;
            font-size: 17px;
            font-weight: bold;
            transition: 0.3s;
        }

        .explore-btn:hover {
            background: #e8edff;
            transform: translateY(-4px);
        }

        /* About section */

        .about {
            padding: 80px 10%;
            text-align: center;
        }

        .about h2 {
            font-size: 34px;
            margin-bottom: 20px;
        }

        .about > p {
            max-width: 750px;
            margin: auto;
            color: #727b90;
            line-height: 1.8;
            font-size: 17px;
        }

        /* Features */

        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 25px;
            margin-top: 50px;
        }

        .feature-card {
            background: white;
            padding: 35px 25px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
            transition: 0.3s;
        }

        .feature-card:hover {
            transform: translateY(-7px);
        }

        .feature-card .icon {
            font-size: 40px;
            margin-bottom: 18px;
        }

        .feature-card h3 {
            margin-bottom: 12px;
        }

        .feature-card p {
            color: #7a8294;
            line-height: 1.6;
        }

        /* Bottom CTA */

        .cta {
            text-align: center;
            padding: 65px 20px;
            background: #eef2ff;
        }

        .cta h2 {
            font-size: 32px;
            margin-bottom: 15px;
        }

        .cta p {
            color: #737d92;
            margin-bottom: 25px;
        }

        .cta a {
            display: inline-block;
            background: #3157d5;
            color: white;
            text-decoration: none;
            padding: 15px 30px;
            border-radius: 8px;
            font-weight: bold;
        }

        .cta a:hover {
            background: #203fa8;
        }

        footer {
            background: #172554;
            color: #cbd5e1;
            padding: 25px;
            text-align: center;
        }

        @media(max-width: 750px) {
            .hero {
                flex-direction: column;
                text-align: center;
                gap: 40px;
            }

            .hero h1 {
                font-size: 38px;
            }

            .hero-image {
                width: 200px;
                height: 200px;
                font-size: 100px;
            }

            nav {
                padding: 0 5%;
            }

            nav a {
                margin-left: 10px;
                font-size: 13px;
            }
        }

    </style>
</head>

<body>

<!-- Navigation -->

<nav>

    <div class="logo">ShopEase.</div>

    <div>
        <a href="/">Home</a>
        <a href="/products">Products</a>
		<a href="/cart">Cart</a>
	    <a href="/orders">Orders</a>
    </div>

</nav>


<!-- Hero Section -->

<section class="hero">

    <div class="hero-content">

        <h1>Discover Products That Make Life Better.</h1>

        <p>
            Welcome to ShopEase, your destination for exploring
            quality products at great prices. Discover our collection,
            compare product details and find exactly what you need.
        </p>

        <a href="${pageContext.request.contextPath}/products"
           class="explore-btn">
            Explore Products →
        </a>

    </div>

    <div class="hero-image">
        🛍️
    </div>

</section>


<!-- About Section -->

<section class="about">

    <h2>Why ShopEase?</h2>

    <p>
        We believe shopping should be simple, convenient and enjoyable.
        Our platform helps you explore available products, understand
        their features and make informed choices.
    </p>


    <div class="features">

        <div class="feature-card">
            <div class="icon">✨</div>
            <h3>Quality Products</h3>
            <p>Explore our collection of carefully listed products.</p>
        </div>

        <div class="feature-card">
            <div class="icon">💰</div>
            <h3>Clear Pricing</h3>
            <p>View product prices before exploring further details.</p>
        </div>

        <div class="feature-card">
            <div class="icon">📦</div>
            <h3>Product Details</h3>
            <p>Get detailed information about availability and stock.</p>
        </div>

    </div>

</section>


<!-- Call to Action -->

<section class="cta">

    <h2>Ready to Explore?</h2>

    <p>Discover our complete collection of products today.</p>

    <a href="${pageContext.request.contextPath}/products">
        Browse All Products →
    </a>

</section>


<!-- Footer -->

<footer>

    <p>© 2026 ShopEase. All Rights Reserved.</p>

</footer>

</body>
</html>
```