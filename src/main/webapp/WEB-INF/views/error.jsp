<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Something Went Wrong | BOOKORA</title>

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

<div class="auth-ambient" aria-hidden="true">

    <div class="auth-orb auth-orb-one"></div>
    <div class="auth-orb auth-orb-two"></div>
    <div class="auth-orb auth-orb-three"></div>

    <div class="auth-light-ring ring-one"></div>
    <div class="auth-light-ring ring-two"></div>

    <div id="particleField"
         class="particle-field"></div>

</div>

<div class="page-noise" aria-hidden="true"></div>

<a href="${pageContext.request.contextPath}/"
   class="auth-brand">

    <span>📚</span>

    BOOKORA

</a>

<main style="
    width:min(850px,90%);
    padding:120px 0 60px;
    text-align:center;
">

    <section class="auth-glass glass-reactive">

        <div class="auth-glass-shine"></div>

        <span class="auth-mini-icon"
              style="margin:auto;">

            ✦

        </span>

        <span class="section-kicker"
              style="margin-top:28px;">

            BOOKORA SYSTEM

        </span>

        <h1 style="
            margin-top:18px;
            font-family:var(--serif);
            font-size:clamp(3rem,8vw,7rem);
            line-height:.93;
            letter-spacing:-.05em;
        ">

            A page slipped

            <span style="
                display:block;
                color:transparent;
                background:
                    linear-gradient(
                        100deg,
                        var(--gold),
                        var(--cream),
                        #65cdbf
                    );
                background-size:200%;
                -webkit-background-clip:text;
                background-clip:text;
                animation:textLiquid 7s linear infinite;
            ">

                between the chapters.

            </span>

        </h1>

        <p style="
            max-width:570px;
            margin:28px auto 38px;
            color:var(--muted);
            line-height:1.85;
        ">

            BOOKORA could not complete this request.
            The page may have moved, the request may be invalid,
            or an unexpected error may have interrupted your journey.

        </p>

        <div style="
            display:flex;
            justify-content:center;
            gap:14px;
            flex-wrap:wrap;
        ">

            <a href="${pageContext.request.contextPath}/"
               class="register-button glass-button magnetic"
               style="
                   display:inline-block;
                   padding:16px 24px;
               ">

                RETURN TO BOOKORA

            </a>

            <a href="${pageContext.request.contextPath}/recommendations"
               class="register-button glass-button magnetic"
               style="
                   display:inline-block;
                   padding:16px 24px;
               ">

                VIEW RECOMMENDATIONS

            </a>

        </div>

    </section>

</main>

<script src="${pageContext.request.contextPath}/js/app.js"></script>

</body>

</html>