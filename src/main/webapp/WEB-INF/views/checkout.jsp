<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>BOOKORA | Checkout</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/checkout.css">

</head>

<body class="bookora-page">

<div class="checkout-container">

    <div class="checkout-header">

        <div>

            <span class="section-kicker">

                SECURE CHECKOUT

            </span>

            <h1>

                Complete Your Order

            </h1>

            <p>

                Fill in your details and confirm your purchase.

            </p>

        </div>

        <a href="${pageContext.request.contextPath}/cart"
           class="back-cart-btn">

            ← Back to Cart

        </a>

    </div>

    <div class="checkout-layout">

        <div class="checkout-left">

            <div class="checkout-card">

                <h2>

                    Shipping Details

                </h2>

                <form action="${pageContext.request.contextPath}/order/place"
                      method="post">

                    <div class="form-grid">

                        <div class="input-box">

                            <label>Full Name</label>

                            <input type="text"
                                   name="fullName"
                                   required>

                        </div>

                        <div class="input-box">

                            <label>Email</label>

                            <input type="email"
                                   name="email"
                                   required>

                        </div>

                        <div class="input-box">

                            <label>Phone Number</label>

                            <input type="text"
                                   name="phone"
                                   required>

                        </div>

                        <div class="input-box">

                            <label>City</label>

                            <input type="text"
                                   name="city"
                                   required>

                        </div>

                        <div class="input-box full-width">

                            <label>Address</label>

                            <textarea name="address"
                                      rows="4"
                                      required></textarea>

                        </div>

                        <div class="input-box">

                            <label>State</label>

                            <input type="text"
                                   name="state"
                                   required>

                        </div>

                        <div class="input-box">

                            <label>Pincode</label>

                            <input type="text"
                                   name="pincode"
                                   required>

                        </div>

                    </div>

                    <h2>

                        Payment Method

                    </h2>

                    <div class="payment-options">

                        <label class="payment-card">

                            <input type="radio"
                                   name="paymentMethod"
                                   value="UPI"
                                   checked>

                            <span>

                                📱 UPI

                            </span>

                        </label>

                        <label class="payment-card">

                            <input type="radio"
                                   name="paymentMethod"
                                   value="Credit Card">

                            <span>

                                💳 Credit Card

                            </span>

                        </label>

                        <label class="payment-card">

                            <input type="radio"
                                   name="paymentMethod"
                                   value="Debit Card">

                            <span>

                                💳 Debit Card

                            </span>

                        </label>

                        <label class="payment-card">

                            <input type="radio"
                                   name="paymentMethod"
                                   value="Cash On Delivery">

                            <span>

                                🚚 Cash On Delivery

                            </span>

                        </label>

                    </div>

        </div>

        <div class="checkout-right">

            <div class="order-summary">

                <h2>

                    Order Summary

                </h2>

                <div class="summary-row">

                    <span>

                        Items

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

                <button type="submit"
                        class="place-order-btn">

                    ✅ Place Order

                </button>

            </div>

            <div class="secure-box">

                <h3>

                    🔒 Secure Checkout

                </h3>

                <p>

                    Your payment information is encrypted and protected.

                </p>

            </div>

        </div>

    </div>

                </form>

            </div>

        </div>

    </div>

</div>

<script src="${pageContext.request.contextPath}/js/checkout.js"></script>

</body>

</html>