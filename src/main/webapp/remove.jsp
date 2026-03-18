<%@ page import="java.util.ArrayList" %>
<%
  ArrayList<String> cart = (ArrayList<String>) session.getAttribute("cart");

  String indexStr = request.getParameter("index");

  if (cart != null && indexStr != null) {
    int index = Integer.parseInt(indexStr);

    if (index >= 0 && index < cart.size()) {
      cart.remove(index);
    }

    session.setAttribute("cart", cart);
  }

  response.sendRedirect("cart.jsp");
%>