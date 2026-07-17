<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta
        name="viewport"
        content="width=device-width, initial-scale=1.0">

    <title>
        ${book.title} | BOOKORA Reader
    </title>

    <link
        rel="stylesheet"
        href="${pageContext.request.contextPath}/css/style.css">

</head>

<body class="bookora-reader">

<div class="reader-ambient reader-ambient-one"></div>
<div class="reader-ambient reader-ambient-two"></div>
<div class="reader-ambient reader-ambient-three"></div>

<div
    id="readerProgress"
    class="reader-progress">
</div>

<header class="reader-toolbar liquid-glass">

    <div class="reader-toolbar-left">

        <a
            href="${pageContext.request.contextPath}/"
            class="reader-back">

            ←

        </a>

        <div class="reader-book-mini">

            <img
                src="${pageContext.request.contextPath}${book.coverImage}"
                alt="${book.title}">

            <div>

                <span class="reader-mini-label">
                    NOW READING
                </span>

                <h1>
                    ${book.title}
                </h1>

                <p>
                    ${book.author}
                </p>

            </div>

        </div>

    </div>


    <div class="reader-controls">

        <button
            type="button"
            class="reader-control"
            id="fontDecrease"
            title="Decrease font size">

            A−

        </button>

        <button
            type="button"
            class="reader-control"
            id="fontIncrease"
            title="Increase font size">

            A+

        </button>

        <button
            type="button"
            class="reader-control"
            id="themeToggle"
            title="Change reading theme">

            ◐

        </button>

        <button
            type="button"
            class="reader-control"
            id="fullscreenToggle"
            title="Fullscreen">

            ⛶

        </button>

    </div>

</header>


<main class="reader-stage">

    <aside class="reader-info liquid-glass">

        <div class="reader-cover-shell">

            <img
                src="${pageContext.request.contextPath}${book.coverImage}"
                alt="${book.title}"
                class="reader-cover">

            <div class="reader-cover-shine"></div>

        </div>

        <span class="reader-genre">
            ${book.genre}
        </span>

        <h2>
            ${book.title}
        </h2>

        <p class="reader-author">
            ${book.author}
        </p>

        <div class="reader-meta">

            <span>
                ★ ${book.rating}
            </span>

            <span>
                ${book.publishedYear}
            </span>

        </div>

        <div class="reader-position-card">

            <span>
                READING PROGRESS
            </span>

            <strong id="readerPercent">
                0%
            </strong>

        </div>

        <button
            type="button"
            id="continueReading"
            class="reader-continue">

            CONTINUE READING

        </button>

    </aside>


    <section
        class="reader-paper liquid-glass"
        id="readerPaper">

        <c:choose>

            <c:when test="${not empty readerError}">

                <div class="reader-error">

                    <span>
                        !
                    </span>

                    <h2>
                        Unable to open book
                    </h2>

                    <p>
                        ${readerError}
                    </p>

                </div>

            </c:when>

            <c:otherwise>

                <article
                    id="bookContent"
                    class="reader-content">

                    <c:out
                        value="${bookText}"
                        escapeXml="true"/>

                </article>

            </c:otherwise>

        </c:choose>

    </section>

</main>


<div
    id="readerToast"
    class="reader-toast liquid-glass">

    Reading position saved

</div>


<script>

document.addEventListener(
    "DOMContentLoaded",
    function () {

        const paper =
            document.getElementById(
                "readerPaper"
            );

        const content =
            document.getElementById(
                "bookContent"
            );

        const progress =
            document.getElementById(
                "readerProgress"
            );

        const percent =
            document.getElementById(
                "readerPercent"
            );

        const fontIncrease =
            document.getElementById(
                "fontIncrease"
            );

        const fontDecrease =
            document.getElementById(
                "fontDecrease"
            );

        const themeToggle =
            document.getElementById(
                "themeToggle"
            );

        const fullscreenToggle =
            document.getElementById(
                "fullscreenToggle"
            );

        const continueReading =
            document.getElementById(
                "continueReading"
            );

        const toast =
            document.getElementById(
                "readerToast"
            );


        if (!paper || !content) {
            return;
        }


        const bookId = "${book.id}";

        const positionKey =
            "bookora-reader-position-"
            + bookId;

        const fontKey =
            "bookora-reader-font";

        const themeKey =
            "bookora-reader-theme";


        let fontSize =
            Number(
                localStorage.getItem(
                    fontKey
                )
            ) || 20;


        function applyFont() {

            content.style.fontSize =
                fontSize + "px";

            localStorage.setItem(
                fontKey,
                fontSize
            );

        }


        function updateProgress() {

            const scrollable =
                paper.scrollHeight
                - paper.clientHeight;

            const current =
                paper.scrollTop;

            let value = 0;

            if (scrollable > 0) {

                value =
                    (
                        current
                        / scrollable
                    ) * 100;

            }

            value = Math.min(
                100,
                Math.max(
                    0,
                    value
                )
            );

            progress.style.width =
                value + "%";

            percent.textContent =
                Math.round(value)
                + "%";

            localStorage.setItem(
                positionKey,
                current
            );

        }


        function showToast() {

            toast.classList.add(
                "reader-toast-show"
            );

            setTimeout(
                function () {

                    toast.classList.remove(
                        "reader-toast-show"
                    );

                },
                1600
            );

        }


        fontIncrease.addEventListener(
            "click",
            function () {

                if (fontSize < 34) {

                    fontSize += 2;

                    applyFont();

                }

            }
        );


        fontDecrease.addEventListener(
            "click",
            function () {

                if (fontSize > 14) {

                    fontSize -= 2;

                    applyFont();

                }

            }
        );


        themeToggle.addEventListener(
            "click",
            function () {

                document.body.classList.toggle(
                    "reader-light"
                );

                const active =
                    document.body.classList.contains(
                        "reader-light"
                    );

                localStorage.setItem(
                    themeKey,
                    active
                        ? "light"
                        : "dark"
                );

            }
        );


        fullscreenToggle.addEventListener(
            "click",
            function () {

                if (!document.fullscreenElement) {

                    document.documentElement
                        .requestFullscreen();

                } else {

                    document.exitFullscreen();

                }

            }
        );


        continueReading.addEventListener(
            "click",
            function () {

                const saved =
                    Number(
                        localStorage.getItem(
                            positionKey
                        )
                    ) || 0;

                paper.scrollTo({
                    top: saved,
                    behavior: "smooth"
                });

            }
        );


        let saveTimer;


        paper.addEventListener(
            "scroll",
            function () {

                updateProgress();

                clearTimeout(
                    saveTimer
                );

                saveTimer =
                    setTimeout(
                        showToast,
                        800
                    );

            }
        );


        const savedTheme =
            localStorage.getItem(
                themeKey
            );


        if (savedTheme === "light") {

            document.body.classList.add(
                "reader-light"
            );

        }


        applyFont();


        const savedPosition =
            Number(
                localStorage.getItem(
                    positionKey
                )
            ) || 0;


        setTimeout(
            function () {

                paper.scrollTop =
                    savedPosition;

                updateProgress();

            },
            200
        );

    }
);

</script>

</body>

</html>