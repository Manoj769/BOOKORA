document.addEventListener("DOMContentLoaded", () => {

    const form = document.querySelector("form");
    const placeOrderBtn = document.querySelector(".place-order-btn");

    if (!form || !placeOrderBtn) return;

    placeOrderBtn.addEventListener("mouseenter", () => {

        placeOrderBtn.style.transform = "translateY(-3px)";

    });

    placeOrderBtn.addEventListener("mouseleave", () => {

        placeOrderBtn.style.transform = "translateY(0px)";

    });

    form.addEventListener("submit", function (e) {

        const requiredFields = form.querySelectorAll("input[required], textarea[required]");

        let valid = true;

        requiredFields.forEach(field => {

            if (field.value.trim() === "") {

                valid = false;
                field.style.border = "2px solid #ef4444";

            } else {

                field.style.border = "2px solid #22c55e";

            }

        });

        if (!valid) {

            e.preventDefault();

            alert("Please fill all required fields.");

            return;

        }

        const payment = document.querySelector("input[name='paymentMethod']:checked");

        if (!payment) {

            e.preventDefault();

            alert("Please select a payment method.");

            return;

        }

        placeOrderBtn.disabled = true;

        placeOrderBtn.innerHTML = "⏳ Processing Order...";

    });

    document.querySelectorAll("input, textarea").forEach(field => {

        field.addEventListener("input", () => {

            field.style.border = "";

        });

    });

});