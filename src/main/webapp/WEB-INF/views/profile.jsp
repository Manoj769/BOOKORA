<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>BOOKORA | My Profile</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/style.css">

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/css/profile.css">

</head>

<body>

<div class="profile-container">

    <div class="profile-header">

        <h1>👤 My Profile</h1>

        <a href="${pageContext.request.contextPath}/"
           class="home-btn">

            🏠 Home

        </a>

    </div>

    <div class="glass-card" style="padding:25px;border-radius:20px;">

<div class="profile-info">

    <div class="profile-avatar">

        ${sessionScope.loggedInUser.name.substring(0,1)}

    </div>

    <div class="profile-details">

        <h2>${sessionScope.loggedInUser.name}</h2>

        <p>${sessionScope.loggedInUser.email}</p>

        <span class="profile-badge">
            BOOKORA Reader
        </span>

    </div>

</div>

<hr>

<div class="profile-grid">

    <div class="profile-box">

        <h3>❤️ Wishlist</h3>

        <p>${wishlistCount}</p>

    </div>

    <div class="profile-box">

        <h3>🔖 Bookmarks</h3>

        <p>${bookmarkCount}</p>

    </div>

    <div class="profile-box">

        <h3>🛒 Cart</h3>

        <p>${cartCount}</p>

    </div>

    <div class="profile-box">

        <h3>📦 Orders</h3>

        <p>${orderCount}</p>

    </div>

</div>

        <div style="display:flex;align-items:center;gap:20px;flex-wrap:wrap;">

            <div style="
                    width:90px;
                    height:90px;
                    border-radius:50%;
                    background:linear-gradient(135deg,#6c63ff,#00d4ff);
                    display:flex;
                    align-items:center;
                    justify-content:center;
                    font-size:40px;
                    color:#fff;
                    font-weight:bold;">

                ${sessionScope.loggedInUser.name.substring(0,1)}

            </div>

            <div>

                <h2 style="margin:0;">
                    ${sessionScope.loggedInUser.name}
                </h2>

                <p style="margin-top:8px;opacity:.8;">
                    ${sessionScope.loggedInUser.email}
                </p>

            </div>

        </div>

    </div>

    <br>

    <div class="glass-card" style="padding:25px;border-radius:20px;">

        <h3>Email Notification</h3>

        <form action="${pageContext.request.contextPath}/email/save"
              method="post">

            <input
                    type="email"
                    name="email"
                    value="${notification.email}"
                    required>

            <br><br>

            <label>

                <input
                        type="checkbox"
                        name="enabled"
                        value="true"

                        <c:if test="${notification.enabled}">
                            checked
                        </c:if>
                >

                Enable Email Notifications

            </label>

            <br><br>

            <button
                    class="reader-continue"
                    type="submit">

                Save Settings

            </button>

        </form>

        <br>

        <a href="${pageContext.request.contextPath}/email/test"
           class="reader-continue"
           style="display:inline-block;text-decoration:none;padding:12px 24px;">

            📧 Send Test Email

        </a>

        <br><br>

        <a href="${pageContext.request.contextPath}/email/disable"
           class="logout-link">

            Disable Email Notifications

        </a>

    </div>

    <br>

    <div class="glass-card" style="padding:25px;border-radius:20px;">

        <h3>Quick Actions</h3>

        <br>

        <a href="${pageContext.request.contextPath}/wishlist"
           class="reader-continue"
           style="text-decoration:none;padding:10px 20px;display:inline-block;margin-right:10px;">

            ❤️ Wishlist

        </a>

        <a href="${pageContext.request.contextPath}/bookmarks"
           class="reader-continue"
           style="text-decoration:none;padding:10px 20px;display:inline-block;margin-right:10px;">

            🔖 Bookmarks

        </a>

        <a href="${pageContext.request.contextPath}/cart"
           class="reader-continue"
           style="text-decoration:none;padding:10px 20px;display:inline-block;">

            🛒 Cart

        </a>

    </div>

</div>

</div>

<script src="${pageContext.request.contextPath}/js/profile.js"></script>

</body>

</body>
</html>