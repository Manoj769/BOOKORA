<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Login | BOOKORA</title>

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

<body class="auth-page">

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
            WELCOME BACK
        </span>

        <h1>
            Your next story
            <span>is waiting.</span>
        </h1>

        <p>
            Return to your personal discovery space and continue
            exploring highly rated books selected around your
            reading interests.
        </p>

        <div class="auth-floating-books">

            <div class="auth-book auth-book-one">
                <span>READ</span>
            </div>

            <div class="auth-book auth-book-two">
                <span>DISCOVER</span>
            </div>

            <div class="auth-book auth-book-three">
                <span>IMAGINE</span>
            </div>

        </div>

    </section>

    <section class="auth-glass glass-reactive">

        <div class="auth-glass-shine"></div>

        <div class="auth-heading">

            <span class="auth-mini-icon">✦</span>

            <h2>Welcome Back</h2>

            <p>
                Login to continue your BOOKORA journey.
            </p>

        </div>

        <c:if test="${not empty success}">

            <div class="glass-status success-status auth-status">
                ${success}
            </div>

        </c:if>

        <c:if test="${not empty error}">

            <div class="glass-status error-status auth-status">
                ${error}
            </div>

        </c:if>

        <form action="${pageContext.request.contextPath}/login"
              method="post"
              class="auth-form">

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
                       autocomplete="current-password"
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

            <button type="submit"
                    class="auth-submit magnetic">

                <span>LOGIN</span>

                <span>↗</span>

            </button>

        </form>

        <div class="auth-switch">

            <span>
                Don't have an account?
            </span>

            <a href="${pageContext.request.contextPath}/register">
                Create Account
            </a>

        </div>

    </section>

</main>

<script src="${pageContext.request.contextPath}/js/app.js"></script>

</body>

</html>