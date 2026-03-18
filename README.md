# 🛒 Online Shopping Cart System

> A full-featured, dynamic **E-Commerce Shopping Cart Web Application** built using **Java, JSP, Servlets, and MySQL**, designed to simulate real-world online shopping experiences.

---

## 🌟 Overview

This project replicates the core functionality of an online shopping platform where users can:

✔ Browse products  
✔ Add items to cart  
✔ Manage cart dynamically  
✔ Place orders  
✔ Experience session-based user flow  

It demonstrates a **real-world web application architecture** using Java backend technologies.

---

## 🚀 Key Features

✨ Interactive product listing  
✨ Add to Cart / Remove from Cart  
✨ Dynamic cart updates  
✨ Session-based user tracking  
✨ Order placement simulation  
✨ Clean and responsive UI  
✨ MVC-based architecture  

---

## 🧠 Tech Stack

| Layer        | Technology |
|-------------|-----------|
| 💻 Backend   | Java Servlets |
| 🌐 Frontend  | JSP, HTML, CSS |
| 🗄️ Database  | MySQL |
| 🔗 Connectivity | JDBC |
| ⚙️ Server    | Apache Tomcat |
| 🧩 Pattern   | MVC Architecture |

---

## 📂 Project Structure

```text
OnlineShoppingCart/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/cart/
│       │       ├── ProductServlet.java
│       │       ├── CartServlet.java
│       │       ├── AddToCartServlet.java
│       │       ├── RemoveFromCartServlet.java
│       │       └── CheckoutServlet.java
│       │
│       └── webapp/
│           ├── index.jsp
│           ├── products.jsp
│           ├── cart.jsp
│           ├── checkout.jsp
│           └── WEB-INF/
│               └── web.xml
│
├── pom.xml
└── README.md
