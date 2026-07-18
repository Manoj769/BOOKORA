<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>BOOKORA | Shopping Cart</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/cart.css">

</head>

<body class="bookora-page">

<div class="section-shell">

    <div class="cart-header">

        <div>

            <span class="section-kicker">

                SHOPPING CART

            </span>

            <h1>

                🛒 My Shopping Cart

            </h1>

            <p>

                Review your selected books before checkout.

            </p>

        </div>

        <a href="${pageContext.request.contextPath}/"
           class="cart-home-btn">

            🏠 Continue Shopping

        </a>

    </div>

    <c:choose>

        <c:when test="${empty cartItems}">

            <div class="empty-cart">

                <img src="${pageContext.request.contextPath}/images/empty-cart.png"
                     class="empty-cart-image">

                <h2>

                    Your Cart is Empty

                </h2>

                <p>

                    Looks like you haven't added any books yet.

                </p>

                <a href="${pageContext.request.contextPath}/"
                   class="browse-books-btn">

                    Browse Books

                </a>

            </div>

        </c:when>

        <c:otherwise>

            <div class="cart-layout">

                <div class="cart-left">

                    <c:forEach items="${cartItems}" var="item">

                        <div class="cart-card">

                            <div class="cart-cover">

                                <img src="${item.coverImage}"
                                     alt="${item.title}">

                            </div>

                            <div class="cart-info">

                                <h2>

                                    ${item.title}

                                </h2>

                                <p class="author">

                                    ${item.author}

                                </p>

                                <div class="price-row">

                                    <span class="price">

                                        ₹ ${item.totalPrice}

                                    </span>

                                </div>

                                <div class="quantity-box">

                                    <form action="/cart/decrease/${item.id}"
                                          method="post">

                                        <button class="qty-btn minus">

                                            −

                                        </button>

                                    </form>

                                    <span class="qty">

                                        ${item.quantity}

                                    </span>

                                    <form action="/cart/increase/${item.id}"
                                          method="post">

                                        <button class="qty-btn plus">

                                            +

                                        </button>

                                    </form>

                                </div>

                                <div class="cart-buttons">

                                    <form action="/cart/remove/${item.id}"
                                          method="post">

                                        <button class="remove-btn">

                                            🗑 Remove

                                        </button>

                                    </form>

                                    <a href="${pageContext.request.contextPath}/read/${item.bookId}"
                                       class="read-btn">

                                        📖 Read Now

                                    </a>

                                </div>

                            </div>

                        </div>

                    </c:forEach>

                </div>

                <div class="cart-right">

                    <div class="cart-summary">

                        <h2>

                            Order Summary

                        </h2>

                        <div class="summary-row">

                            <span>

                                Total Books

                            </span>

                            <span>

                                ${cartItems.size()}

                            </span>

                        </div>

                        <div class="summary-row">

                            <span>

                                Delivery

                            </span>

                            <span>

                                FREE

                            </span>

                        </div>

                        <div class="summary-row">

                            <span>

                                Platform Fee

                            </span>

                            <span>

                                ₹ 0

                            </span>

                        </div>

                        <hr>

                        <div class="summary-total">

                            <span>

                                Grand Total

                            </span>

                            <span>

                                ₹ ${cartTotal}

                            </span>

                        </div>

                        <a href="${pageContext.request.contextPath}/checkout"
                           class="checkout-btn">

                            Proceed To Checkout →

                        </a>

                        <form action="/cart/clear"
                              method="post">

                            <button
                                    class="clear-cart-btn">

                                Clear Cart

                            </button>

                        </form>

                    </div>

                    <div class="delivery-card">

                        <h3>

                            🚚 Delivery Information

                        </h3>

                        <ul>

                            <li>

                                Instant confirmation

                            </li>

                            <li>

                                Secure payment

                            </li>

                            <li>

                                24×7 Support

                            </li>

                            <li>

                                Digital invoice

                            </li>

                        </ul>

                    </div>

                    <div class="coupon-card">

                        <h3>

                            🎁 Coupon

                        </h3>

                        <input type="text"
                               placeholder="Enter Coupon Code"
                               class="coupon-input">

                        <button
                                class="apply-btn">

                            Apply

                        </button>

                    </div>

                </div>

            </div>

        </c:otherwise>

    </c:choose>

</div>

<script src="${pageContext.request.contextPath}/js/cart.js"></script>

</body>

</html>