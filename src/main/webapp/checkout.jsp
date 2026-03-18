<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
  ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");
  int total = 0;
%>

<!DOCTYPE html>
<html>
<head>
  <title>Checkout</title>
  <meta charset="UTF-8">
  <style>
    *{
      margin:0;
      padding:0;
      box-sizing:border-box;
    }

    body{
      font-family:Arial, sans-serif;
      background:linear-gradient(135deg, #fdf2f8, #eef2ff);
      padding:40px 20px;
    }

    .checkout-box{
      max-width:850px;
      margin:auto;
      background:white;
      border-radius:24px;
      padding:35px;
      box-shadow:0 15px 35px rgba(0,0,0,0.08);
    }

    h1{
      text-align:center;
      color:#7c3aed;
      margin-bottom:12px;
    }

    .subtitle{
      text-align:center;
      color:#666;
      margin-bottom:30px;
    }

    .item{
      display:flex;
      justify-content:space-between;
      align-items:center;
      padding:16px 18px;
      margin-bottom:12px;
      background:#f8fafc;
      border-radius:14px;
    }

    .item-name{
      font-weight:bold;
      color:#1f2937;
    }

    .item-price{
      color:#16a34a;
      font-weight:bold;
    }

    .summary{
      margin-top:25px;
      padding:22px;
      background:linear-gradient(135deg, #ede9fe, #dbeafe);
      border-radius:18px;
      text-align:center;
    }

    .summary h2{
      color:#1e3a8a;
      margin-bottom:10px;
    }

    .summary p{
      font-size:24px;
      font-weight:bold;
      color:#16a34a;
    }

    .actions{
      text-align:center;
      margin-top:30px;
    }

    .btn{
      display:inline-block;
      text-decoration:none;
      padding:12px 22px;
      margin:8px;
      border-radius:30px;
      color:white;
      font-weight:bold;
      transition:0.3s;
    }

    .btn1{
      background:linear-gradient(135deg, #2563eb, #4f46e5);
    }

    .btn2{
      background:linear-gradient(135deg, #16a34a, #059669);
    }

    .btn:hover{
      transform:scale(1.04);
    }

    .empty{
      text-align:center;
      font-size:20px;
      color:#666;
      padding:30px 0;
    }
  </style>
</head>
<body>

<div class="checkout-box">
  <h1>✨ Checkout Summary</h1>
  <p class="subtitle">Review your order before placing it</p>

  <%
    if (cart == null || cart.size() == 0) {
  %>
  <div class="empty">No items in cart</div>
  <%
  } else {
    for (String item : cart) {
      String[] parts = item.split(" - ");
      String productName = parts[0];
      int price = Integer.parseInt(parts[1]);
      total += price;
  %>
  <div class="item">
    <span class="item-name"><%= productName %></span>
    <span class="item-price">Rs <%= price %></span>
  </div>
  <%
      }
    }
  %>

  <div class="summary">
    <h2>Final Total</h2>
    <p>Rs <%= total %></p>
  </div>

  <div class="actions">
    <a href="products.jsp" class="btn btn1">Back to Products</a>
    <a href="#" class="btn btn2">Place Order</a>
  </div>
</div>

</body>
</html>