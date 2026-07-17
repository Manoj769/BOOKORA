<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Wishlist | BOOKORA</title>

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

<body class="bookora-page">

<div class="ambient-world" aria-hidden="true">

    <div class="ambient-orb orb-one"></div>
    <div class="ambient-orb orb-two"></div>
    <div class="ambient-orb orb-three"></div>

    <div class="light-beam beam-one"></div>
    <div class="light-beam beam-two"></div>

    <div id="particleField"
         class="particle-field"></div>

</div>

<div class="page-noise" aria-hidden="true"></div>

<header class="site-header"
        id="siteHeader">

    <nav class="liquid-nav glass-reactive">

        <a href="${pageContext.request.contextPath}/"
           class="brand">

            <span class="brand-icon">📚</span>

            <span class="brand-name">
                BOOKORA
            </span>

        </a>

        <button class="mobile-menu-button"
                id="mobileMenuButton"
                type="button"
                aria-label="Open navigation"
                aria-expanded="false">

            <span></span>
            <span></span>
            <span></span>

        </button>

        <div class="nav-links"
             id="navLinks">

            <a href="${pageContext.request.contextPath}/"
               class="nav-link">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/#discover"
               class="nav-link">
                Discover
            </a>

            <a href="${pageContext.request.contextPath}/recommendations"
               class="nav-link">
                Recommendations
            </a>

            <a href="${pageContext.request.contextPath}/wishlist"
               class="nav-link active">
                Wishlist
            </a>

        </div>

        <div class="nav-account">

            <div class="user-chip glass-reactive">

                <span class="user-avatar">
                    ${sessionScope.loggedInUser.name.substring(0,1)}
                </span>

                <span class="user-name">
                    ${sessionScope.loggedInUser.name}
                </span>

            </div>

            <a href="${pageContext.request.contextPath}/logout"
               class="logout-link">
                Logout
            </a>

        </div>

    </nav>

</header>

<main>

    <section class="section-shell"
             style="padding-top:180px;">

        <div class="section-heading reveal-item">

            <div>

                <span class="section-kicker">
                    YOUR PERSONAL LIBRARY
                </span>

                <h2>
                    My Wishlist
                </h2>

            </div>

            <p>
                Books you saved while exploring BOOKORA.
                Keep your next reads together in one beautiful place.
            </p>

        </div>

        <c:if test="${not empty success}">

            <div class="glass-status success-status status-message">
                ${success}
            </div>

        </c:if>

        <c:if test="${not empty error}">

            <div class="glass-status error-status status-message">
                ${error}
            </div>

        </c:if>

        <c:choose>

            <c:when test="${empty wishlistBooks}">

                <div class="recommendation-panel liquid-card glass-reactive reveal-item"
                     style="text-align:center;">

                    <span class="section-kicker">
                        YOUR SHELF IS WAITING
                    </span>

                    <h2 style="
                        font-family:var(--serif);
                        font-size:clamp(2.5rem,5vw,5rem);
                        line-height:1;
                    ">

                        No books saved yet.

                    </h2>

                    <p style="
                        max-width:560px;
                        margin:22px auto 35px;
                        color:var(--muted);
                        line-height:1.8;
                    ">

                        Explore BOOKORA and add books that capture
                        your interest to your personal wishlist.

                    </p>

                    <a href="${pageContext.request.contextPath}/#discover"
                       class="register-button glass-button magnetic"
                       style="display:inline-block;">

                        DISCOVER BOOKS

                    </a>

                </div>

            </c:when>

            <c:otherwise>

                <div class="book-grid">

                    <c:forEach var="book"
                               items="${wishlistBooks}"
                               varStatus="status">

                        <article class="book-card liquid-card glass-reactive reveal-item tilt-card"
                                 style="--card-index:${status.index};">

                            <div class="book-cover-shell">

                                <img src="${pageContext.request.contextPath}${book.coverImage}"
                                     alt="${book.title}"
                                     class="book-cover"
                                     loading="lazy">

                                <span class="genre-badge">
                                    ${book.genre}
                                </span>

                                <div class="cover-reflection"></div>

                            </div>

                            <div class="book-card-content">

                                <div class="rating-row">

                                    <span class="rating-star">
                                        ★
                                    </span>

                                    <strong>
                                        ${book.rating}
                                    </strong>

                                    <span class="published-year">
                                        ${book.publishedYear}
                                    </span>

                                </div>

                                <h3 class="book-title">
                                    ${book.title}
                                </h3>

                                <p class="book-author">
                                    ${book.author}
                                </p>

                                <p class="book-description">
                                    ${book.description}
                                </p>

                                <form action="${pageContext.request.contextPath}/wishlist/remove"
                                      method="post">

                                    <input type="hidden"
                                           name="bookId"
                                           value="${book.id}">

                                    <button type="submit"
                                            class="details-button magnetic">

                                        REMOVE FROM WISHLIST

                                        <span>×</span>

                                    </button>

                                </form>

                            </div>

                        </article>

                    </c:forEach>

                </div>

            </c:otherwise>

        </c:choose>

    </section>

</main>

<footer class="site-footer">

    <div class="footer-glass liquid-card">

        <a href="${pageContext.request.contextPath}/"
           class="brand">

            <span class="brand-icon">📚</span>

            <span class="brand-name">
                BOOKORA
            </span>

        </a>

        <p>
            Your BOOKORA Wishlist
        </p>

        <span>
            ${sessionScope.loggedInUser.email}
        </span>

    </div>

</footer>

<script src="${pageContext.request.contextPath}/js/app.js"></script>

</body>

</html>