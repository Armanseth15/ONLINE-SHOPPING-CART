<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String product = request.getParameter("product");
    String price = request.getParameter("price");

    ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

    if (cart == null) {
        cart = new ArrayList<>();
    }

    if (product != null && price != null) {
        cart.add(product + " - Rs. " + price);
    }

    session.setAttribute("cart", cart);

    response.sendRedirect("products.jsp");
%>