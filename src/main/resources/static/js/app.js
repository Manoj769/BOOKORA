"use strict";

document.addEventListener("DOMContentLoaded", () => {

    initPointerGlass();
    initParticles();
    initScrollReveal();
    initNavbar();
    initMobileMenu();
    initParallax();
    initTiltCards();
    initMagneticButtons();
    initBookModal();
    initPasswordToggle();
    initPasswordStrength();
    initAuthFields();
    initStatusMessages();

});

/* =========================================================
   LIQUID GLASS POINTER LIGHT
========================================================= */

function initPointerGlass() {

    const glassElements = document.querySelectorAll(
        ".glass-reactive, .liquid-card"
    );

    glassElements.forEach(element => {

        element.addEventListener("pointermove", event => {

            const rect = element.getBoundingClientRect();

            const x = event.clientX - rect.left;
            const y = event.clientY - rect.top;

            element.style.setProperty("--mx", `${x}px`);
            element.style.setProperty("--my", `${y}px`);

        });

        element.addEventListener("pointerleave", () => {

            element.style.setProperty("--mx", "50%");
            element.style.setProperty("--my", "50%");

        });

    });

}

/* =========================================================
   GOLD PARTICLE FIELD
========================================================= */

function initParticles() {

    const field = document.getElementById("particleField");

    if (!field) {
        return;
    }

    const reduceMotion = window.matchMedia(
        "(prefers-reduced-motion: reduce)"
    ).matches;

    if (reduceMotion) {
        return;
    }

    const particleCount =
        window.innerWidth < 650 ? 22 : 55;

    const fragment = document.createDocumentFragment();

    for (let index = 0; index < particleCount; index++) {

        const particle = document.createElement("span");

        particle.className = "gold-particle";

        const size = randomBetween(1, 4);
        const left = randomBetween(0, 100);
        const duration = randomBetween(8, 19);
        const delay = randomBetween(-18, 0);

        particle.style.left = `${left}%`;

        particle.style.setProperty(
            "--particle-size",
            `${size}px`
        );

        particle.style.setProperty(
            "--particle-duration",
            `${duration}s`
        );

        particle.style.setProperty(
            "--particle-delay",
            `${delay}s`
        );

        fragment.appendChild(particle);

    }

    field.appendChild(fragment);

}

/* =========================================================
   SCROLL REVEAL ENGINE
========================================================= */

function initScrollReveal() {

    const revealElements =
        document.querySelectorAll(".reveal-item");

    if (!revealElements.length) {
        return;
    }

    const observer = new IntersectionObserver(
        entries => {

            entries.forEach(entry => {

                if (!entry.isIntersecting) {
                    return;
                }

                const element = entry.target;

                let delay = 0;

                if (element.classList.contains("book-card")) {

                    const cardIndex = Number(
                        getComputedStyle(element)
                            .getPropertyValue("--card-index")
                    );

                    delay = Math.min(cardIndex * 70, 420);

                }

                window.setTimeout(() => {

                    element.classList.add("revealed");

                }, delay);

                observer.unobserve(element);

            });

        },
        {
            threshold: 0.12,
            rootMargin: "0px 0px -45px 0px"
        }
    );

    revealElements.forEach(element => {
        observer.observe(element);
    });

}

/* =========================================================
   LIQUID NAVBAR
========================================================= */

function initNavbar() {

    const header = document.getElementById("siteHeader");

    if (!header) {
        return;
    }

    let ticking = false;

    function updateHeader() {

        if (window.scrollY > 35) {
            header.classList.add("scrolled");
        } else {
            header.classList.remove("scrolled");
        }

        ticking = false;

    }

    window.addEventListener(
        "scroll",
        () => {

            if (!ticking) {

                window.requestAnimationFrame(updateHeader);

                ticking = true;

            }

        },
        {
            passive: true
        }
    );

    updateHeader();

}

/* =========================================================
   MOBILE MENU
========================================================= */

function initMobileMenu() {

    const button =
        document.getElementById("mobileMenuButton");

    const links =
        document.getElementById("navLinks");

    if (!button || !links) {
        return;
    }

    button.addEventListener("click", () => {

        const opened =
            links.classList.toggle("mobile-open");

        button.setAttribute(
            "aria-expanded",
            String(opened)
        );

        button.classList.toggle(
            "menu-active",
            opened
        );

    });

    links.querySelectorAll("a").forEach(link => {

        link.addEventListener("click", () => {

            links.classList.remove("mobile-open");

            button.classList.remove("menu-active");

            button.setAttribute(
                "aria-expanded",
                "false"
            );

        });

    });

}

/* =========================================================
   HERO DEPTH PARALLAX
========================================================= */

function initParallax() {

    const scenes =
        document.querySelectorAll("[data-parallax-scene]");

    if (!scenes.length) {
        return;
    }

    if (
        window.matchMedia(
            "(prefers-reduced-motion: reduce)"
        ).matches
    ) {
        return;
    }

    scenes.forEach(scene => {

        const depthElements =
            scene.querySelectorAll("[data-depth]");

        let targetX = 0;
        let targetY = 0;

        let currentX = 0;
        let currentY = 0;

        scene.addEventListener("pointermove", event => {

            const rect = scene.getBoundingClientRect();

            targetX =
                (event.clientX - rect.left)
                / rect.width
                - 0.5;

            targetY =
                (event.clientY - rect.top)
                / rect.height
                - 0.5;

        });

        scene.addEventListener("pointerleave", () => {

            targetX = 0;
            targetY = 0;

        });

        function animateParallax() {

            currentX += (targetX - currentX) * 0.07;
            currentY += (targetY - currentY) * 0.07;

            depthElements.forEach(element => {

                const depth =
                    Number(element.dataset.depth || 1);

                const moveX =
                    currentX * 38 * depth;

                const moveY =
                    currentY * 32 * depth;

                element.style.translate =
                    `${moveX}px ${moveY}px`;

            });

            window.requestAnimationFrame(
                animateParallax
            );

        }

        animateParallax();

    });

}

/* =========================================================
   3D BOOK CARD TILT
========================================================= */

function initTiltCards() {

    const cards =
        document.querySelectorAll(".tilt-card");

    if (!cards.length) {
        return;
    }

    const canHover = window.matchMedia(
        "(hover: hover) and (pointer: fine)"
    ).matches;

    if (!canHover) {
        return;
    }

    cards.forEach(card => {

        card.addEventListener("pointermove", event => {

            const rect = card.getBoundingClientRect();

            const x =
                (event.clientX - rect.left)
                / rect.width;

            const y =
                (event.clientY - rect.top)
                / rect.height;

            const rotateY =
                (x - 0.5) * 9;

            const rotateX =
                (0.5 - y) * 9;

            card.style.transform =
                `perspective(1000px)
                 rotateX(${rotateX}deg)
                 rotateY(${rotateY}deg)
                 translateY(-7px)`;

        });

        card.addEventListener("pointerleave", () => {

            card.style.transform =
                "perspective(1000px) rotateX(0) rotateY(0)";

        });

    });

}

/* =========================================================
   MAGNETIC BUTTONS
========================================================= */

function initMagneticButtons() {

    const magneticElements =
        document.querySelectorAll(".magnetic");

    const canHover = window.matchMedia(
        "(hover: hover) and (pointer: fine)"
    ).matches;

    if (!canHover) {
        return;
    }

    magneticElements.forEach(element => {

        element.addEventListener("pointermove", event => {

            const rect = element.getBoundingClientRect();

            const x =
                event.clientX
                - rect.left
                - rect.width / 2;

            const y =
                event.clientY
                - rect.top
                - rect.height / 2;

            element.style.translate =
                `${x * 0.13}px ${y * 0.16}px`;

        });

        element.addEventListener("pointerleave", () => {

            element.style.translate = "0 0";

        });

    });

}

/* =========================================================
   BOOK DETAILS LIQUID MODAL
========================================================= */

function initBookModal() {

    const modal =
        document.getElementById("bookModal");

    if (!modal) {
        return;
    }

    const modalBookId =
        document.getElementById("modalBookId");

    const modalCover =
        document.getElementById("modalCover");

    const modalGenre =
        document.getElementById("modalGenre");

    const modalTitle =
        document.getElementById("modalTitle");

    const modalAuthor =
        document.getElementById("modalAuthor");

    const modalRating =
        document.getElementById("modalRating");

    const modalYear =
        document.getElementById("modalYear");

    const modalDescription =
        document.getElementById("modalDescription");

    const detailButtons =
        document.querySelectorAll(".details-button");

    const closeElements =
        modal.querySelectorAll("[data-close-modal]");

    let lastFocusedElement = null;

    detailButtons.forEach(button => {

        button.addEventListener("click", event => {

            event.preventDefault();

            lastFocusedElement = button;

            if (modalBookId) {
                modalBookId.value =
                    button.dataset.bookId || "";
            }

            modalCover.src =
                button.dataset.bookCover || "";

            modalCover.alt =
                button.dataset.bookTitle
                    ? `${button.dataset.bookTitle} cover`
                    : "Book cover";

            modalGenre.textContent =
                button.dataset.bookGenre || "";

            modalTitle.textContent =
                button.dataset.bookTitle || "";

            modalAuthor.textContent =
                button.dataset.bookAuthor || "";

            modalRating.textContent =
                button.dataset.bookRating || "";

            modalYear.textContent =
                button.dataset.bookYear || "";

            modalDescription.textContent =
                button.dataset.bookDescription || "";

            modal.classList.add("active");

            modal.setAttribute(
                "aria-hidden",
                "false"
            );

            document.body.classList.add(
                "modal-open"
            );

            window.setTimeout(() => {

                const closeButton =
                    modal.querySelector(".modal-close");

                if (closeButton) {
                    closeButton.focus();
                }

            }, 250);

        });

    });

    closeElements.forEach(element => {

        element.addEventListener(
            "click",
            closeModal
        );

    });

    document.addEventListener("keydown", event => {

        if (
            event.key === "Escape"
            && modal.classList.contains("active")
        ) {

            closeModal();

        }

    });

    function closeModal() {

        modal.classList.remove("active");

        modal.setAttribute(
            "aria-hidden",
            "true"
        );

        document.body.classList.remove(
            "modal-open"
        );

        if (lastFocusedElement) {

            window.setTimeout(() => {

                lastFocusedElement.focus();

            }, 350);

        }

    }

}

/* =========================================================
   PASSWORD SHOW / HIDE
========================================================= */

function initPasswordToggle() {

    const toggles =
        document.querySelectorAll(
            "[data-password-toggle]"
        );

    toggles.forEach(toggle => {

        toggle.addEventListener("click", () => {

            const inputId =
                toggle.dataset.passwordToggle;

            const input =
                document.getElementById(inputId);

            if (!input) {
                return;
            }

            const isPassword =
                input.type === "password";

            input.type =
                isPassword ? "text" : "password";

            toggle.textContent =
                isPassword ? "HIDE" : "SHOW";

        });

    });

}

/* =========================================================
   PASSWORD STRENGTH
========================================================= */

function initPasswordStrength() {

    const password =
        document.getElementById("password");

    const bar =
        document.getElementById("strengthBar");

    const text =
        document.getElementById("strengthText");

    if (!password || !bar || !text) {
        return;
    }

    const isRegisterPage =
        document.body.classList.contains(
            "register-page"
        );

    if (!isRegisterPage) {
        return;
    }

    password.addEventListener("input", () => {

        const value = password.value;

        let score = 0;

        if (value.length >= 6) {
            score++;
        }

        if (value.length >= 10) {
            score++;
        }

        if (/[A-Z]/.test(value)) {
            score++;
        }

        if (/[0-9]/.test(value)) {
            score++;
        }

        if (/[^A-Za-z0-9]/.test(value)) {
            score++;
        }

        const states = [
            {
                width: "0%",
                text: "Password strength"
            },
            {
                width: "20%",
                text: "Very weak"
            },
            {
                width: "40%",
                text: "Weak"
            },
            {
                width: "60%",
                text: "Good"
            },
            {
                width: "80%",
                text: "Strong"
            },
            {
                width: "100%",
                text: "Excellent"
            }
        ];

        const state = states[score];

        bar.style.width = state.width;
        text.textContent = state.text;

    });

}

/* =========================================================
   AUTH INPUT LIQUID MOTION
========================================================= */

function initAuthFields() {

    const fields =
        document.querySelectorAll(".liquid-field");

    fields.forEach((field, index) => {

        field.style.opacity = "0";
        field.style.transform =
            "translateY(25px) scale(.97)";

        window.setTimeout(() => {

            field.style.transition =
                "opacity .7s cubic-bezier(.16,1,.3,1), "
                + "transform .7s cubic-bezier(.16,1,.3,1), "
                + "border-color .4s ease, "
                + "box-shadow .4s ease";

            field.style.opacity = "1";
            field.style.transform =
                "translateY(0) scale(1)";

        }, 430 + index * 110);

    });

}

/* =========================================================
   AUTO HIDE STATUS GLASS
========================================================= */

function initStatusMessages() {

    const statuses =
        document.querySelectorAll(
            ".status-message"
        );

    statuses.forEach(status => {

        window.setTimeout(() => {

            status.style.transition =
                "opacity .6s ease, "
                + "transform .6s cubic-bezier(.16,1,.3,1)";

            status.style.opacity = "0";

            status.style.transform =
                "translateY(-15px) scale(.96)";

            window.setTimeout(() => {

                status.remove();

            }, 650);

        }, 5000);

    });

}

/* =========================================================
   UTILITIES
========================================================= */

function randomBetween(minimum, maximum) {

    return (
        Math.random()
        * (maximum - minimum)
        + minimum
    );

}

/* =========================================================
   BOOKORA READER LINK
========================================================= */

document.addEventListener("DOMContentLoaded", function () {

    const modalReadButton =
        document.getElementById("modalReadButton");

    const detailButtons =
        document.querySelectorAll(".details-button");

    if (!modalReadButton) {
        return;
    }

    detailButtons.forEach(function (button) {

        button.addEventListener("click", function () {

            const bookId =
                button.dataset.bookId;

            if (!bookId) {
                return;
            }

            modalReadButton.href =
                "/read/" + bookId;

        });

    });

});