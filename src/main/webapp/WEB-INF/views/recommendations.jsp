<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Recommendations | BOOKORA</title>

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

<div class="page-noise"
     aria-hidden="true"></div>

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

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/"
               class="nav-link">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/#discover"
               class="nav-link">
                Discover
            </a>

            <a href="${pageContext.request.contextPath}/#genres"
               class="nav-link">
                Genres
            </a>

            <a href="${pageContext.request.contextPath}/recommendations"
               class="nav-link active">
                Recommendations
            </a>

        </div>

        <div class="nav-account">

            <c:choose>

                <c:when test="${not empty sessionScope.loggedInUser}">

                    <a href="${pageContext.request.contextPath}/wishlist"
                       class="wishlist-pill glass-button magnetic">

                        <span>♡</span>

                        <span>Wishlist</span>

                    </a>

                    <div class="user-chip">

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

                </c:when>

                <c:otherwise>

                    <a href="${pageContext.request.contextPath}/login"
                       class="login-link">
                        Login
                    </a>

                    <a href="${pageContext.request.contextPath}/register"
                       class="register-button glass-button magnetic">
                        Register
                    </a>

                </c:otherwise>

            </c:choose>

        </div>

    </nav>

</header>

<main>

    <section class="section-shell"
             style="padding-top: 180px;">

        <div class="section-heading reveal-item">

            <div>

                <span class="section-kicker">
                    BOOKORA DISCOVERY ENGINE
                </span>

                <h2>
                    Recommendations
                </h2>

            </div>

            <p>
                Select a genre and BOOKORA will surface
                highly rated books matching your reading interest.
            </p>

        </div>

        <form action="${pageContext.request.contextPath}/recommendations"
              method="get"
              class="liquid-search glass-reactive reveal-item">

            <div class="search-input-wrap">

                <span class="search-icon">✦</span>

                <span style="color:var(--muted);">
                    Choose your preferred reading genre
                </span>

            </div>

            <div class="search-divider"></div>

            <select name="genre"
                    aria-label="Select preferred genre">

                <option value="All Genres">
                    All Genres
                </option>

                <option value="Fantasy"
                    ${selectedGenre == 'Fantasy' ? 'selected' : ''}>
                    Fantasy
                </option>

                <option value="Fiction"
                    ${selectedGenre == 'Fiction' ? 'selected' : ''}>
                    Fiction
                </option>

                <option value="Technology"
                    ${selectedGenre == 'Technology' ? 'selected' : ''}>
                    Technology
                </option>

                <option value="Mystery"
                    ${selectedGenre == 'Mystery' ? 'selected' : ''}>
                    Mystery
                </option>

                <option value="Romance"
                    ${selectedGenre == 'Romance' ? 'selected' : ''}>
                    Romance
                </option>

                <option value="Self-Help"
                    ${selectedGenre == 'Self-Help' ? 'selected' : ''}>
                    Self-Help
                </option>

            </select>

            <button type="submit"
                    class="search-button magnetic">

                <span>RECOMMEND</span>

                <span>↗</span>

            </button>

        </form>

    </section>

    <section class="section-shell books-section">

        <div class="section-heading reveal-item">

            <div>

                <span class="section-kicker">
                    SELECTED FOR YOU
                </span>

                <h2>
                    Recommended Books
                </h2>

            </div>

        </div>

        <div class="book-grid">

            <c:forEach var="book"
                       items="${recommendedBooks}"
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

                            <span class="rating-star">★</span>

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

                    </div>

                </article>

            </c:forEach>

        </div>

    </section>

    <section class="section-shell">

        <div class="recommendation-panel liquid-card glass-reactive">

            <div class="recommendation-heading reveal-item">

                <span class="section-kicker">
                    TOP RATED
                </span>

                <h2>
                    BOOKORA Top Picks
                </h2>

                <p>
                    The highest-rated titles available in
                    the BOOKORA library.
                </p>

            </div>

            <div class="recommendation-strip">

                <c:forEach var="book"
                           items="${topPicks}">

                    <div class="recommendation-book">

                        <img src="${book.coverImage}"
                             alt="${book.title}"
                             loading="lazy">

                        <span>
                            ${book.title}
                        </span>

                    </div>

                </c:forEach>

            </div>

        </div>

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
            Discover Your Next Great Read
        </p>

        <span>
            Intelligent Book Recommendation System
        </span>

    </div>

</footer>

<script src="${pageContext.request.contextPath}/js/app.js"></script>

</body>

</html>