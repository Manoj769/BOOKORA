<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Create Account | BOOKORA</title>

    <link rel="preconnect"
          href="https://fonts.googleapis.com">

    <link rel="preconnect"
          href="https://fonts.gstatic.com"
          crossorigin>

    <link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700&family=Playfair+Display:wght@600;700;800&display=swap"
          rel="stylesheet">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

</head>

<body class="auth-page register-page">

<div class="auth-ambient">

    <div class="auth-orb auth-orb-one"></div>
    <div class="auth-orb auth-orb-two"></div>
    <div class="auth-orb auth-orb-three"></div>

    <div class="auth-light-ring ring-one"></div>
    <div class="auth-light-ring ring-two"></div>

    <div id="particleField"
         class="particle-field"></div>

</div>

<a href="${pageContext.request.contextPath}/"
   class="auth-brand">

    <span>📚</span>

    BOOKORA

</a>

<main class="auth-layout">

    <section class="auth-story">

        <span class="section-kicker">
            BEGIN YOUR LIBRARY
        </span>

        <h1>
            Discover books
            <span>made for you.</span>
        </h1>

        <p>
            Create your BOOKORA account, build a personal wishlist
            and explore books through intelligent genre and
            rating-based recommendations.
        </p>

        <div class="auth-feature-list">

            <span>
                <strong>01</strong>
                Intelligent discovery
            </span>

            <span>
                <strong>02</strong>
                Personal wishlist
            </span>

            <span>
                <strong>03</strong>
                Rating-powered recommendations
            </span>

        </div>

    </section>

    <section class="auth-glass register-glass glass-reactive">

        <div class="auth-glass-shine"></div>

        <div class="auth-heading">

            <span class="auth-mini-icon">✦</span>

            <h2>Create Account</h2>

            <p>
                Join BOOKORA and begin discovering.
            </p>

        </div>

        <c:if test="${not empty error}">

            <div class="glass-status error-status auth-status">
                ${error}
            </div>

        </c:if>

        <form action="${pageContext.request.contextPath}/register"
              method="post"
              class="auth-form">

            <div class="liquid-field">

                <input type="text"
                       id="name"
                       name="name"
                       value="${name}"
                       required
                       autocomplete="name"
                       placeholder=" ">

                <label for="name">
                    Full Name
                </label>

                <span class="field-light"></span>

            </div>

            <div class="liquid-field">

                <input type="email"
                       id="email"
                       name="email"
                       value="${email}"
                       required
                       autocomplete="email"
                       placeholder=" ">

                <label for="email">
                    Email Address
                </label>

                <span class="field-light"></span>

            </div>

            <div class="liquid-field password-field">

                <input type="password"
                       id="password"
                       name="password"
                       required
                       minlength="6"
                       autocomplete="new-password"
                       placeholder=" ">

                <label for="password">
                    Password
                </label>

                <span class="field-light"></span>

                <button type="button"
                        class="password-toggle"
                        data-password-toggle="password">

                    SHOW

                </button>

            </div>

            <div class="liquid-field password-field">

                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       required
                       minlength="6"
                       autocomplete="new-password"
                       placeholder=" ">

                <label for="confirmPassword">
                    Confirm Password
                </label>

                <span class="field-light"></span>

                <button type="button"
                        class="password-toggle"
                        data-password-toggle="confirmPassword">

                    SHOW

                </button>

            </div>

            <div class="password-strength">

                <div class="strength-track">

                    <span id="strengthBar"></span>

                </div>

                <span id="strengthText">
                    Password strength
                </span>

            </div>

            <button type="submit"
                    class="auth-submit magnetic">

                <span>CREATE ACCOUNT</span>

                <span>↗</span>

            </button>

        </form>

        <div class="auth-switch">

            <span>
                Already have an account?
            </span>

            <a href="${pageContext.request.contextPath}/login">
                Login
            </a>

        </div>

    </section>

</main>

<script src="${pageContext.request.contextPath}/js/app.js"></script>

</body>

</html>