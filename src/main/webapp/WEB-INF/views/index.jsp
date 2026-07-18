<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>BOOKORA | Discover Your Next Great Read</title>

    <meta name="description"
          content="BOOKORA is a premium intelligent book discovery and recommendation platform.">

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
               class="nav-link active">
                Home
            </a>

            <a href="#discover"
               class="nav-link">
                Discover
            </a>

            <a href="#genres"
               class="nav-link">
                Genres
            </a>

<c:if test="${not empty sessionScope.loggedInUser}">

    <a href="${pageContext.request.contextPath}/profile"
       class="wishlist-pill glass-button magnetic">

        👤 Profile

    </a>

</c:if>

            <a href="${pageContext.request.contextPath}/recommendations"
               class="nav-link">
                Recommendations
            </a>

            <a href="#about"
               class="nav-link">
                About
            </a>

        </div>

        <div class="nav-account">

            <c:choose>

                <c:when test="${not empty sessionScope.loggedInUser}">

                    <a href="${pageContext.request.contextPath}/wishlist"
                       class="wishlist-pill glass-button magnetic">

                        <span>♡</span>

                        <span>
                            Wishlist
                        </span>

                        <span class="wishlist-count">
                            ${wishlistCount}
                        </span>

                    </a>

<a href="${pageContext.request.contextPath}/cart"
   class="wishlist-pill glass-button magnetic">

    <span>🛒</span>

    <span>
        Cart
    </span>

    <span class="wishlist-count">
        ${cartCount}
    </span>

</a>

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

    <section class="hero-section">

        <div class="hero-content reveal-item">

            <div class="eyebrow glass-mini-pill">
                <span class="eyebrow-dot"></span>
                SMART BOOK DISCOVERY
            </div>

            <h1 class="hero-title">

                Find the Book

                <span class="hero-highlight">
                    You'll Love Reading Next.
                </span>

            </h1>

            <p class="hero-description">

                Explore books by genre, title, or author.
                Our intelligent recommendation system analyzes
                your interests and helps you discover highly rated
                books that match your reading preferences.

            </p>

            <form action="${pageContext.request.contextPath}/books/search"
                  method="get"
                  class="liquid-search glass-reactive"
                  id="searchForm">

                <div class="search-input-wrap">

                    <span class="search-icon">⌕</span>

                    <input type="text"
                           name="keyword"
                           value="${keyword}"
                           placeholder="Search books, authors, or genres..."
                           autocomplete="off">

                </div>

                <div class="search-divider"></div>

                <select name="genre"
                        aria-label="Select genre">

                    <option>All Genres</option>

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

                    <span>
                        SEARCH BOOKS
                    </span>

                    <span class="button-arrow">↗</span>

                </button>

            </form>

            <div class="hero-microcopy">

                <span>
                    ✦ 24 curated titles
                </span>

                <span>
                    ✦ 6 discovery genres
                </span>

                <span>
                    ✦ Rating-powered recommendations
                </span>

            </div>

        </div>

        <div class="hero-visual reveal-item"
             data-parallax-scene>

            <div class="visual-halo"></div>

            <div class="orbit orbit-one"></div>
            <div class="orbit orbit-two"></div>

            <div class="floating-book book-float-one"
                 data-depth="0.8">

                <div class="mini-book-cover">
                    <span>BOOKORA</span>
                    <strong>STORIES</strong>
                </div>

            </div>

            <div class="floating-book book-float-two"
                 data-depth="1.2">

                <div class="mini-book-cover emerald-book">
                    <span>THE ART OF</span>
                    <strong>READING</strong>
                </div>

            </div>

            <div class="open-book"
                 data-depth="0.45">

                <div class="book-shadow"></div>

                <div class="book-page left-page">

                    <span class="page-line line-long"></span>
                    <span class="page-line"></span>
                    <span class="page-line line-medium"></span>
                    <span class="page-line"></span>
                    <span class="page-line line-short"></span>

                </div>

                <div class="book-spine"></div>

                <div class="book-page right-page">

                    <span class="page-line line-medium"></span>
                    <span class="page-line"></span>
                    <span class="page-line line-short"></span>
                    <span class="page-line line-long"></span>
                    <span class="page-line"></span>

                </div>

            </div>

            <div class="shelf-shadow"></div>

            <span class="visual-star star-one">✦</span>
            <span class="visual-star star-two">✧</span>
            <span class="visual-star star-three">✦</span>

        </div>

    </section>

    <c:if test="${not empty message}">

        <div class="status-message glass-status error-status">
            ${message}
        </div>

    </c:if>

    <c:if test="${not empty success}">

        <div class="status-message glass-status success-status">
            ${success}
        </div>

    </c:if>

    <c:if test="${not empty error}">

        <div class="status-message glass-status error-status">
            ${error}
        </div>

    </c:if>

    <section class="section-shell"
             id="genres">

        <div class="section-heading reveal-item">

            <div>

                <span class="section-kicker">
                    CURATED PATHS
                </span>

                <h2>
                    Popular Genres
                </h2>

            </div>

            <p>
                Choose a reading world and let BOOKORA
                surface the highest-rated books first.
            </p>

        </div>

        <div class="genre-grid">

            <a href="${pageContext.request.contextPath}/books/genre?genre=Fantasy"
               class="genre-card liquid-card glass-reactive reveal-item">

                <span class="genre-number">01</span>
                <span class="genre-icon">✦</span>

                <h3>Fantasy</h3>

                <p>
                    Magic, mythical worlds and unforgettable quests.
                </p>

                <span class="genre-arrow">↗</span>

            </a>

            <a href="${pageContext.request.contextPath}/books/genre?genre=Fiction"
               class="genre-card liquid-card glass-reactive reveal-item">

                <span class="genre-number">02</span>
                <span class="genre-icon">📖</span>

                <h3>Fiction</h3>

                <p>
                    Powerful stories shaped by people and imagination.
                </p>

                <span class="genre-arrow">↗</span>

            </a>

            <a href="${pageContext.request.contextPath}/books/genre?genre=Technology"
               class="genre-card liquid-card glass-reactive reveal-item">

                <span class="genre-number">03</span>
                <span class="genre-icon">⌘</span>

                <h3>Technology</h3>

                <p>
                    Code, algorithms and the craft of modern software.
                </p>

                <span class="genre-arrow">↗</span>

            </a>

            <a href="${pageContext.request.contextPath}/books/genre?genre=Mystery"
               class="genre-card liquid-card glass-reactive reveal-item">

                <span class="genre-number">04</span>
                <span class="genre-icon">⌕</span>

                <h3>Mystery</h3>

                <p>
                    Secrets, clues and stories that keep you guessing.
                </p>

                <span class="genre-arrow">↗</span>

            </a>

            <a href="${pageContext.request.contextPath}/books/genre?genre=Romance"
               class="genre-card liquid-card glass-reactive reveal-item">

                <span class="genre-number">05</span>
                <span class="genre-icon">♡</span>

                <h3>Romance</h3>

                <p>
                    Timeless connections and unforgettable love stories.
                </p>

                <span class="genre-arrow">↗</span>

            </a>

            <a href="${pageContext.request.contextPath}/books/genre?genre=Self-Help"
               class="genre-card liquid-card glass-reactive reveal-item">

                <span class="genre-number">06</span>
                <span class="genre-icon">♧</span>

                <h3>Self-Help</h3>

                <p>
                    Better habits, personal growth and lasting change.
                </p>

                <span class="genre-arrow">↗</span>

            </a>

        </div>

    </section>

    <section class="section-shell books-section"
             id="discover">

        <div class="section-heading reveal-item">

            <div>

                <span class="section-kicker">
                    DISCOVER BOOKORA
                </span>

                <h2>
                    Explore Books
                </h2>

            </div>

            <a href="${pageContext.request.contextPath}/recommendations"
               class="section-action magnetic">

                View Recommendations
                <span>↗</span>

            </a>

        </div>

        <div class="book-grid">

            <c:forEach var="book"
                       items="${books}"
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

                        <button type="button"
                                class="details-button magnetic"
                                data-book-id="${book.id}"
                                data-book-title="${book.title}"
                                data-book-author="${book.author}"
                                data-book-genre="${book.genre}"
                                data-book-rating="${book.rating}"
                                data-book-description="${book.description}"
                                data-book-cover="${pageContext.request.contextPath}${book.coverImage}"
                                data-book-year="${book.publishedYear}">

                            VIEW DETAILS

                            <span>↗</span>

                        </button>

<a href="${pageContext.request.contextPath}/read/${book.id}"
   class="read-now-btn">

    READ NOW

</a>

<form action="${pageContext.request.contextPath}/cart/add/${book.id}"
      method="post">

    <button type="submit"
            class="read-now-btn"
            style="margin-top:10px;background:#16a34a;">

        🛒 ADD TO CART

    </button>

</form>

                    </div>

                </article>

            </c:forEach>

        </div>

    </section>

    <section class="section-shell recommendation-section">

        <div class="recommendation-panel liquid-card glass-reactive">

            <div class="recommendation-heading reveal-item">

                <span class="section-kicker">
                    PERSONAL DISCOVERY
                </span>

                <h2>
                    Recommended For You
                </h2>

                <p>
                    Highly rated books selected from the BOOKORA
                    recommendation engine.
                </p>

            </div>

            <div class="recommendation-strip">

              <c:forEach var="book"
           items="${recommendedBooks}">

    <div class="recommendation-book-wrap">

        <button type="button"
                class="recommendation-book details-button"
                data-book-id="${book.id}"
                data-book-title="${book.title}"
                data-book-author="${book.author}"
                data-book-genre="${book.genre}"
                data-book-rating="${book.rating}"
                data-book-description="${book.description}"
                data-book-cover="${pageContext.request.contextPath}${book.coverImage}"
                data-book-year="${book.publishedYear}">

            <img src="${pageContext.request.contextPath}${book.coverImage}"
                 alt="${book.title}"
                 loading="lazy">

            <span>
                ${book.title}
            </span>

        </button>

        <a href="${pageContext.request.contextPath}/read/${book.id}"
           class="read-now-btn recommendation-read-btn">

            READ NOW

        </a>

    </div>

</c:forEach>

            </div>

        </div>

    </section>

    <section class="section-shell how-section"
             id="about">

<section class="section-shell">

    <div class="section-heading reveal-item">

        <div>

            <span class="section-kicker">
                COMMUNITY
            </span>

            <h2>
                Recent Reader Reviews
            </h2>

        </div>

    </div>

    <div class="book-grid">

        <c:forEach var="review"
                   items="${recentReviews}">

            <article class="book-card liquid-card glass-reactive reveal-item">

                <div class="book-card-content">

                    <h3>
                        ${review.userName}
                    </h3>

                    <div class="review-stars-display">

                        <c:forEach begin="1" end="5" var="i">

                            <span class="${i<=review.rating?'active':''}">
                                ★
                            </span>

                        </c:forEach>

                    </div>

                    <p>

                        <c:out value="${review.review}"/>

                    </p>

                    <small>

                        Book ID :
                        ${review.bookId}

                    </small>

                </div>

            </article>

        </c:forEach>

    </div>

</section>


        <div class="section-heading reveal-item">

            <div>

                <span class="section-kicker">
                    THE DISCOVERY FLOW
                </span>

                <h2>
                    How BOOKORA Works
                </h2>

            </div>

        </div>

        <div class="steps-grid">

            <article class="step-card liquid-card glass-reactive reveal-item">

                <span class="step-number">01</span>

                <div class="step-line"></div>

                <h3>
                    Choose Your Interests
                </h3>

                <p>
                    Select a genre or search for books you enjoy.
                </p>

            </article>

            <article class="step-card liquid-card glass-reactive reveal-item">

                <span class="step-number">02</span>

                <div class="step-line"></div>

                <h3>
                    Smart Processing
                </h3>

                <p>
                    Spring Boot processes your preference and
                    searches the book database.
                </p>

            </article>

            <article class="step-card liquid-card glass-reactive reveal-item">

                <span class="step-number">03</span>

                <div class="step-line"></div>

                <h3>
                    Discover Books
                </h3>

                <p>
                    Receive highly rated books that match your
                    reading interests.
                </p>

            </article>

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
            B.Tech CSE Book Recommendation System
        </span>

    </div>

</footer>

<div class="book-modal"
     id="bookModal"
     aria-hidden="true">

    <div class="modal-backdrop"
         data-close-modal></div>

    <div class="modal-glass glass-reactive"
         role="dialog"
         aria-modal="true"
         aria-labelledby="modalTitle">

        <button class="modal-close"
                type="button"
                data-close-modal
                aria-label="Close book details">

            ×

        </button>

        <div class="modal-cover-area">

            <div class="modal-cover-glow"></div>

            <img id="modalCover"
                 src=""
                 alt="Book cover">

        </div>

        <div class="modal-content">

            <span class="modal-genre"
                  id="modalGenre">
            </span>

            <h2 id="modalTitle"></h2>

            <p class="modal-author"
               id="modalAuthor">
            </p>

            <div class="modal-meta">

                <span>
                    <strong>★</strong>
                    <span id="modalRating"></span>
                </span>

                <span>
                    Published
                    <strong id="modalYear"></strong>
                </span>

            </div>

            <p class="modal-description"
               id="modalDescription">
            </p>

           <div class="modal-actions">

    <a href="#"
       id="modalReadButton"
       class="read-now-btn modal-read-button">

        READ NOW

    </a>

    <form action="${pageContext.request.contextPath}/wishlist/add"
          method="post">

        <input type="hidden"
               name="bookId"
               id="modalBookId">

        <button type="submit"
                class="modal-wishlist-button magnetic">

            ♡ ADD TO WISHLIST

        </button>

    </form>

    <button type="button"
            class="modal-close-button"
            data-close-modal>

        CLOSE

    </button>

</div>

        </div>

    </div>

</div>

<script src="${pageContext.request.contextPath}/js/app.js"></script>

<c:if test="${scrollToDiscover}">

    <script>
        window.addEventListener("load", function () {

            const discoverSection =
                    document.getElementById("discover");

            if (!discoverSection) {
                return;
            }

            setTimeout(function () {

                discoverSection.scrollIntoView({
                    behavior: "smooth",
                    block: "start"
                });

            }, 350);

        });
    </script>

</c:if>

</body>

</html>