<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

    if (cart == null) {
        cart = new ArrayList<String>();
    }

    String[] selectedProducts = request.getParameterValues("product");

    if (selectedProducts != null) {
        for (String item : selectedProducts) {
            cart.add(item);
        }
        session.setAttribute("cart", cart);
    }

    int total = 0;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <meta charset="UTF-8">
    <style>
        *{
            margin:0;
            padding:0;
            box-sizing:border-box;
        }

        body{
            font-family:Arial, sans-serif;
            background:linear-gradient(135deg, #ecfeff, #eef2ff);
            padding:40px 20px;
            color:#222;
        }

        .box{
            max-width:900px;
            margin:auto;
            background:white;
            border-radius:24px;
            box-shadow:0 14px 35px rgba(0,0,0,0.08);
            padding:30px;
        }

        h1{
            text-align:center;
            margin-bottom:25px;
            color:#1e3a8a;
        }

        table{
            width:100%;
            border-collapse:collapse;
            overflow:hidden;
            border-radius:16px;
        }

        th{
            background:linear-gradient(135deg, #4f46e5, #7c3aed);
            color:white;
            padding:15px;
        }

        td{
            padding:15px;
            text-align:center;
            border-bottom:1px solid #eee;
        }

        tr:hover{
            background:#f8fafc;
        }

        .total-row{
            background:#eef2ff;
            font-weight:bold;
            color:#16a34a;
            font-size:18px;
        }

        .empty{
            text-align:center;
            font-size:20px;
            color:#666;
            padding:30px 0;
        }

        .actions{
            text-align:center;
            margin-top:25px;
        }

        .btn{
            display:inline-block;
            text-decoration:none;
            margin:8px;
            padding:12px 22px;
            border-radius:30px;
            color:white;
            font-weight:bold;
            transition:0.3s;
        }

        .btn1{
            background:linear-gradient(135deg, #2563eb, #4f46e5);
        }

        .btn2{
            background:linear-gradient(135deg, #059669, #16a34a);
        }

        .btn:hover{
            transform:translateY(-2px) scale(1.03);
        }
    </style>
</head>
<body>

<div class="box">
    <h1>🛒 Your Premium Cart</h1>

    <%
        if (cart == null || cart.size() == 0) {
    %>
    <div class="empty">Your cart is empty</div>
    <%
    } else {
    %>

    <table>
        <tr>
            <th>Product</th>
            <th>Price</th>
        </tr>

        <%
            for (String item : cart) {
                String[] parts = item.split(" - ");
                String productName = parts[0];
                int price = Integer.parseInt(parts[1]);
                total += price;
        %>
        <tr>
            <td><%= productName %></td>
            <td>Rs <%= price %></td>
        </tr>
        <%
            }
        %>

        <tr class="total-row">
            <td>Total Amount</td>
            <td>Rs <%= total %></td>
        </tr>
    </table>

    <%
        }
    %>

    <div class="actions">
        <a href="products.jsp" class="btn btn1">Continue Shopping</a>
        <a href="checkout.jsp" class="btn btn2">Proceed to Checkout</a>
    </div>
</div>

</body>
</html>