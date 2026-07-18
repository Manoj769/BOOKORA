<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width,initial-scale=1.0">

<title>${book.title} | BOOKORA Reader</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/style.css">

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/reader.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

</head>

<body>

<c:if test="${not empty sessionScope.success}">
    <div class="success-toast">
        ${sessionScope.success}
    </div>
</c:if>

<c:if test="${not empty sessionScope.error}">
    <div class="error-toast">
        ${sessionScope.error}
    </div>
</c:if>

<div class="reader-app">

<header class="reader-header">

<div class="header-left">

<button id="backBtn"
class="circle-btn">

<i class="fa-solid fa-arrow-left"></i>

</button>

<img src="${book.coverImage}"
class="book-cover">

<div class="book-details">

<span class="reading-tag">

NOW READING

</span>

<h2>

${book.title}

</h2>

<p>

${book.author}

</p>

<div class="book-meta">

<span>

⭐ ${averageRating}

</span>

<span>

${totalReviews} Reviews

</span>

</div>

</div>

</div>

<div class="header-right">

<button id="decreaseFont"
class="circle-btn"
title="Decrease Font">

<i class="fa-solid fa-minus"></i>

</button>

<button id="increaseFont"
class="circle-btn"
title="Increase Font">

<i class="fa-solid fa-plus"></i>

</button>

<button id="themeBtn"
class="circle-btn"
title="Theme">

<i class="fa-solid fa-moon"></i>

</button>

<button id="fullscreenBtn"
class="circle-btn"
title="Fullscreen">

<i class="fa-solid fa-expand"></i>

</button>

<button id="bookmarkBtn"
class="circle-btn"
title="Bookmark">

<i class="fa-solid fa-bookmark"></i>

</button>

<button id="favoriteBtn"
class="circle-btn ${not empty wishlistBooks ? 'active' : ''}"
title="Favourite">

<i class="fa-solid fa-heart"></i>

</button>

<button id="reviewToggle"
class="premium-btn">

<i class="fa-solid fa-star"></i>

Reviews

</button>

</div>

</header>

<div class="progress-container">

<div id="readingProgress"></div>

</div>

<section class="reader-body">

<aside class="reader-sidebar">

<div class="sidebar-card">

<h3>

Reading Tools

</h3>

<div class="tool-group">

<label>

Font Size

</label>

<input type="range"
id="fontSlider"
min="14"
max="34"
value="20">

</div>

<div class="tool-group">

<label>

Line Spacing

</label>

<select id="lineHeight">

<option value="1.6">

Compact

</option>

<option value="1.9"
selected>

Comfort

</option>

<option value="2.3">

Relaxed

</option>

</select>

</div>

<div class="tool-group">

<label>

Reading Width

</label>

<select id="readerWidth">

<option value="720">

Narrow

</option>

<option value="900"
selected>

Medium

</option>

<option value="1100">

Wide

</option>

</select>

</div>

<div class="tool-group">

<label>

Theme

</label>

<select id="themeSelect">

<option value="light">

Light

</option>

<option value="sepia">

Sepia

</option>

<option value="dark">

Dark

</option>

</select>

</div>

</div>

<div class="sidebar-card">

<h3>

Reading Progress

</h3>

<h1 id="progressValue">

0%

</h1>

<p>

Scroll to continue reading

</p>

</div>

</aside>
<main id="readingArea">

    <div id="readerPaper">

        <c:choose>

            <c:when test="${not empty readerError}">

                <div class="reader-error">
                    <h2>Unable to load this book</h2>
                    <p>${readerError}</p>
                </div>

            </c:when>

            <c:otherwise>

                <pre id="readerContent"
                     class="book-text">${bookText}</pre>

            </c:otherwise>

        </c:choose>

        <div id="floatingBookmark" class="floating-bookmark">
            <i class="fa-solid fa-bookmark"></i>
        </div>

    </div>

</main>


<aside id="reviewDrawer">

<div class="drawer-header">

<h2>

⭐ Reader Community

</h2>

<button id="closeDrawer"
class="circle-btn">

<i class="fa-solid fa-xmark"></i>

</button>

</div>

<div class="drawer-content">

<div class="rating-box">

<div class="average-rating">

<h1>

⭐ ${averageRating}

</h1>

<p>

Based on ${totalReviews} Reviews

</p>

</div>

<div class="rate-book">

<h3>

Rate this Book

</h3>

<div class="star-rating">

<i class="fa-regular fa-star rating-star" data-rating="1"></i>
<i class="fa-regular fa-star rating-star" data-rating="2"></i>
<i class="fa-regular fa-star rating-star" data-rating="3"></i>
<i class="fa-regular fa-star rating-star" data-rating="4"></i>
<i class="fa-regular fa-star rating-star" data-rating="5"></i>

</div>

<textarea id="reviewText"
placeholder="Write your feedback..."></textarea>

<button id="submitReview"
class="premium-btn">

<i class="fa-solid fa-paper-plane"></i>

Submit Review

</button>

</div>

</div>

<div class="review-list">

<c:choose>

<c:when test="${empty reviews}">

<div class="empty-review">

<i class="fa-regular fa-comments"></i>

<h3>

No Reviews Yet

</h3>

<p>

Be the first reader to review this book.

</p>

</div>

</c:when>

<c:otherwise>

<c:forEach items="${reviews}" var="review">

<div class="review-card">

<div class="review-top">

<div>

<h4>

${review.userName}

</h4>

<div class="review-stars">

⭐ ${review.rating}/5

</div>

</div>

<span>

Reader

</span>

</div>

<p>

${review.review}

</p>

</div>

</c:forEach>

</c:otherwise>

</c:choose>

</div>

</div>

</aside>

<div class="floating-tools">

<button id="highlightBtn"
class="tool-btn"
title="Highlight">

<i class="fa-solid fa-highlighter"></i>

</button>

<button id="copyBtn"
class="tool-btn"
title="Copy Selected">

<i class="fa-solid fa-copy"></i>

</button>

<button id="noteBtn"
class="tool-btn"
title="Notes">

<i class="fa-solid fa-note-sticky"></i>

</button>

<button id="scrollTopBtn"
class="tool-btn"
title="Top">

<i class="fa-solid fa-arrow-up"></i>

</button>

</div>

<div id="saveToast"
class="save-toast">

<i class="fa-solid fa-circle-check"></i>

Bookmark Saved Successfully

</div>

<div id="favoriteToast"
class="save-toast">

<i class="fa-solid fa-heart"></i>

Added to Favourite

</div>

<div id="reviewToast"
class="save-toast">

<i class="fa-solid fa-star"></i>

Review Submitted

</div>

<div id="exitModal"
class="modal">

<div class="modal-content">

<h2>

Leave Reader?

</h2>

<p>

Would you like to save your current reading position before leaving?

</p>

<div class="modal-buttons">

<button id="saveExit"
class="premium-btn">

Save Bookmark

</button>

<button id="leaveExit"
class="danger-btn">

Leave

</button>

<button id="cancelExit"
class="secondary-btn">

Cancel

</button>

</div>

</div>

</div>
</section>

<form id="bookmarkForm"
      method="post"
      action="${pageContext.request.contextPath}/bookmarks/save">

    <input type="hidden"
           name="bookId"
           value="${book.id}">

    <input type="hidden"
           id="scrollPositionInput"
           name="scrollPosition">

    <input type="hidden"
           id="progressInput"
           name="progress">

</form>

<input type="hidden"
       id="bookId"
       value="${book.id}">

<input type="hidden"
       id="readerProgress"
       value="${empty bookmark ? 0 : bookmark.progress}">

<input
type="hidden"
id="savedScrollPosition"
value="${empty bookmark ? 0 : bookmark.scrollPosition}">

<input
type="hidden"
id="savedBookmarkTop"
value="${empty bookmark ? 0 : bookmark.bookmarkTop}">

<input type="hidden"
       id="currentUser"
       value="${empty sessionScope.loggedInUser ? '' : sessionScope.loggedInUser.id}">

<input type="hidden"
       id="bookmarkExists"
       value="${not empty bookmark}">

<input type="hidden"
       id="wishlistState"
       value="${not empty wishlistBooks}">

<input type="hidden"
       id="averageRating"
       value="${averageRating}">

<input type="hidden"
       id="totalReviews"
       value="${totalReviews}">

</div>

<script>

const BOOK_ID="${book.id}";
const USER_ID="${empty sessionScope.loggedInUser ? '' : sessionScope.loggedInUser.id}";
const CONTEXT_PATH="${pageContext.request.contextPath}";
const HAS_BOOKMARK="${not empty bookmark}";

</script>

<script src="${pageContext.request.contextPath}/js/reader.js"></script>

</body>

</html>