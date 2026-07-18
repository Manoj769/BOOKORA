document.addEventListener("DOMContentLoaded", () => {

    const cards = document.querySelectorAll(".glass-card");

    cards.forEach((card, index) => {

        card.style.opacity = "0";
        card.style.transform = "translateY(30px)";

        setTimeout(() => {

            card.style.transition = "0.6s ease";

            card.style.opacity = "1";

            card.style.transform = "translateY(0px)";

        }, index * 200);

    });

    const buttons = document.querySelectorAll(".reader-continue");

    buttons.forEach(button => {

        button.addEventListener("mouseenter", () => {

            button.style.transform = "scale(1.05)";

        });

        button.addEventListener("mouseleave", () => {

            button.style.transform = "scale(1)";

        });

    });

    const email = document.querySelector("input[type='email']");

    if (email) {

        email.addEventListener("focus", () => {

            email.style.boxShadow = "0 0 15px rgba(0,198,255,.6)";

        });

        email.addEventListener("blur", () => {

            email.style.boxShadow = "none";

        });

    }

});
