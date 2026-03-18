<!DOCTYPE html>
<html>
<head>
  <title>Online Shopping Store</title>
  <meta charset="UTF-8">
  <style>
    *{
      margin:0;
      padding:0;
      box-sizing:border-box;
    }

    body{
      font-family:Arial, sans-serif;
      background:linear-gradient(135deg, #eef2ff, #fdf2f8);
      color:#222;
    }

    .navbar{
      background:rgba(255,255,255,0.85);
      backdrop-filter:blur(10px);
      padding:18px 40px;
      display:flex;
      justify-content:space-between;
      align-items:center;
      box-shadow:0 4px 20px rgba(0,0,0,0.08);
      position:sticky;
      top:0;
    }

    .logo{
      font-size:28px;
      font-weight:bold;
      color:#4f46e5;
    }

    .nav-links a{
      text-decoration:none;
      margin-left:20px;
      color:#333;
      font-weight:bold;
    }

    .hero{
      text-align:center;
      padding:50px 20px 20px;
    }

    .hero h1{
      font-size:42px;
      margin-bottom:10px;
      color:#1e1b4b;
    }

    .hero p{
      color:#555;
      font-size:18px;
    }

    .section-title{
      margin:35px 50px 10px;
      font-size:28px;
      color:#312e81;
    }

    .container{
      display:flex;
      flex-wrap:wrap;
      justify-content:center;
      padding:10px 20px 30px;
      gap:25px;
    }

    .product{
      width:260px;
      background:rgba(255,255,255,0.95);
      border-radius:20px;
      padding:20px;
      text-align:center;
      box-shadow:0 10px 25px rgba(0,0,0,0.08);
      transition:0.3s;
    }

    .product:hover{
      transform:translateY(-8px) scale(1.02);
      box-shadow:0 14px 30px rgba(79,70,229,0.18);
    }

    .product h3{
      margin-bottom:10px;
      color:#111827;
    }

    .brand{
      color:#6b7280;
      margin-bottom:12px;
    }

    .price{
      font-size:22px;
      color:#16a34a;
      font-weight:bold;
      margin-bottom:15px;
    }

    .check-area{
      background:#f9fafb;
      padding:10px;
      border-radius:12px;
      font-weight:bold;
    }

    .submit{
      display:block;
      margin:10px auto 40px;
      background:linear-gradient(135deg, #4f46e5, #9333ea);
      color:white;
      border:none;
      padding:14px 28px;
      border-radius:30px;
      font-size:16px;
      cursor:pointer;
      box-shadow:0 8px 18px rgba(79,70,229,0.25);
      transition:0.3s;
    }

    .submit:hover{
      transform:scale(1.05);
    }
  </style>
</head>
<body>

<div class="navbar">
  <div class="logo">LuxCart</div>
  <div class="nav-links">
    <a href="products.jsp">Products</a>
    <a href="cart.jsp">Cart</a>
  </div>
</div>

<div class="hero">
  <h1>Premium Online Shopping Store</h1>
  <p>Discover stylish gadgets, laptops and accessories with a modern shopping experience</p>
</div>

<form action="cart.jsp" method="post">

  <h2 class="section-title"> Mobile Phones</h2>
  <div class="container">
    <div class="product">
      <h3>Samsung Galaxy S23</h3>
      <p class="brand">Brand: Samsung</p>
      <p class="price">Rs 70000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="Samsung Galaxy S23 - 70000"> Add to Cart
      </div>
    </div>

    <div class="product">
      <h3>Apple iPhone 15</h3>
      <p class="brand">Brand: Apple</p>
      <p class="price">Rs 80000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="Apple iPhone 15 - 80000"> Add to Cart
      </div>
    </div>

    <div class="product">
      <h3>OnePlus 11</h3>
      <p class="brand">Brand: OnePlus</p>
      <p class="price">Rs 60000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="OnePlus 11 - 60000"> Add to Cart
      </div>
    </div>
  </div>

  <h2 class="section-title"> Laptops</h2>
  <div class="container">
    <div class="product">
      <h3>HP Pavilion Laptop</h3>
      <p class="brand">Brand: HP</p>
      <p class="price">Rs 65000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="HP Pavilion - 65000"> Add to Cart
      </div>
    </div>

    <div class="product">
      <h3>Dell Inspiron</h3>
      <p class="brand">Brand: Dell</p>
      <p class="price">Rs 62000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="Dell Inspiron - 62000"> Add to Cart
      </div>
    </div>

    <div class="product">
      <h3>MacBook Air</h3>
      <p class="brand">Brand: Apple</p>
      <p class="price">Rs 95000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="MacBook Air - 95000"> Add to Cart
      </div>
    </div>
  </div>

  <h2 class="section-title"> Accessories</h2>
  <div class="container">
    <div class="product">
      <h3>Sony WH1000XM5</h3>
      <p class="brand">Brand: Sony</p>
      <p class="price">Rs 25000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="Sony WH1000XM5 - 25000"> Add to Cart
      </div>
    </div>

    <div class="product">
      <h3>JBL Tune 760</h3>
      <p class="brand">Brand: JBL</p>
      <p class="price">Rs 7000</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="JBL Tune 760 - 7000"> Add to Cart
      </div>
    </div>

    <div class="product">
      <h3>Boat Rockerz</h3>
      <p class="brand">Brand: Boat</p>
      <p class="price">Rs 2500</p>
      <div class="check-area">
        <input type="checkbox" name="product" value="Boat Rockerz - 2500"> Add to Cart
      </div>
    </div>
  </div>

  <input type="submit" value="Add Selected Items to Cart" class="submit">
</form>

</body>
</html>