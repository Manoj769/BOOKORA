document.addEventListener("DOMContentLoaded", () => {

    const qtyButtons = document.querySelectorAll(".qty-btn");

    qtyButtons.forEach(btn => {

        btn.addEventListener("click", () => {

            btn.style.transform = "scale(0.9)";

            setTimeout(() => {

                btn.style.transform = "scale(1)";

            },150);

        });

    });

    const removeButtons = document.querySelectorAll(".remove-btn");

    removeButtons.forEach(btn => {

        btn.addEventListener("click",(e)=>{

            if(!confirm("Remove this book from your cart?")){

                e.preventDefault();

            }

        });

    });

    const clearCart = document.querySelector(".clear-cart-btn");

    if(clearCart){

        clearCart.addEventListener("click",(e)=>{

            if(!confirm("Are you sure you want to clear the entire cart?")){

                e.preventDefault();

            }

        });

    }

    const couponBtn = document.querySelector(".apply-btn");

    const couponInput = document.querySelector(".coupon-input");

    if(couponBtn){

        couponBtn.addEventListener("click",()=>{

            const code = couponInput.value.trim();

            if(code===""){

                alert("Please enter a coupon code.");

                return;

            }

            alert("Coupon feature will be available soon.");

        });

    }

    const checkoutBtn = document.querySelector(".checkout-btn");

    if(checkoutBtn){

        checkoutBtn.addEventListener("mouseenter",()=>{

            checkoutBtn.style.transform="translateY(-3px)";

        });

        checkoutBtn.addEventListener("mouseleave",()=>{

            checkoutBtn.style.transform="translateY(0px)";

        });

    }

});