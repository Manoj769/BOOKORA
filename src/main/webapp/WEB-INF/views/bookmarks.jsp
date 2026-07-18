<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Bookmarks | BOOKORA</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/bookmark.css">

</head>

<body class="bookora-page">

<div class="section-shell">

    <div class="bookmark-header">

        <div>

            <span class="section-kicker">
                CONTINUE READING
            </span>

            <h1>🔖 My Bookmarks</h1>

            <p>
                Continue reading exactly where you left off.
            </p>

        </div>

        <a href="${pageContext.request.contextPath}/"
           class="bookmark-home-btn">

            🏠 Home

        </a>

    </div>

    <div class="book-grid">

        <c:choose>

            <c:when test="${empty bookmarks}">

                <div class="bookmark-empty">

                    <h2>No Bookmarks Yet 📚</h2>

                    <p>
                        Start reading a book and bookmark your progress.
                    </p>

                    <a href="${pageContext.request.contextPath}/"
                       class="bookmark-btn">

                        Browse Books

                    </a>

                </div>

            </c:when>

            <c:otherwise>

                <c:forEach var="bookmark"
                           items="${bookmarks}">

                    <article class="book-card bookmark-card liquid-card glass-reactive">

                        <div class="book-cover-shell">

                            <img src="${pageContext.request.contextPath}${bookmark.bookCover}"
                                 class="book-cover"
                                 alt="${bookmark.bookTitle}">

                        </div>

                        <div class="book-card-content">

                            <h3>

                                ${bookmark.bookTitle}

                            </h3>

                            <p>

                                📖 Reading Progress

                            </p>

                            <div class="progress-bar">

                                <div class="progress-fill"
                                     style="width:${bookmark.progress}%">

                                </div>

                            </div>

                            <div class="progress-text">

                                ${bookmark.progress}% Completed

                            </div>

                            <div class="bookmark-actions">

                                <a href="${pageContext.request.contextPath}/read/${bookmark.bookId}"
                                   class="bookmark-btn">

                                    ▶ Continue Reading

                                </a>

                                <a href="${pageContext.request.contextPath}/bookmarks/delete?id=${bookmark.id}"
                                   class="bookmark-btn remove-btn">

                                    🗑 Remove

                                </a>

                            </div>

                        </div>

                    </article>

                </c:forEach>

            </c:otherwise>

        </c:choose>

    </div>

</div>

<script src="${pageContext.request.contextPath}/js/bookmark.js"></script>

</body>

</html>