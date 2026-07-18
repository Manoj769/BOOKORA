const readingArea = document.getElementById("readingArea");
const readerPaper = document.getElementById("readerPaper");

const floatingBookmark =
document.getElementById("floatingBookmark");

let bookmarkTop = 0;

const progressBar = document.getElementById("readingProgress");
const progressValue = document.getElementById("progressValue");

const bookmarkBtn = document.getElementById("bookmarkBtn");
const favoriteBtn = document.getElementById("favoriteBtn");

const themeBtn = document.getElementById("themeBtn");
const fullscreenBtn = document.getElementById("fullscreenBtn");

const fontSlider = document.getElementById("fontSlider");
const lineHeight = document.getElementById("lineHeight");
const readerWidth = document.getElementById("readerWidth");
const themeSelect = document.getElementById("themeSelect");

const toast = document.getElementById("saveToast");
const favoriteToast = document.getElementById("favoriteToast");

const bookmarkExists =
document.getElementById("bookmarkExists").value==="true";

const wishlistState =
document.getElementById("wishlistState").value==="true";

let darkMode=false;

let autoSaveTimer=null;

if(wishlistState){

favoriteBtn.classList.add("active");

}

function showToast(message){

toast.innerHTML=
'<i class="fa-solid fa-circle-check"></i> '+message;

toast.classList.add("show");

setTimeout(()=>{

toast.classList.remove("show");

},2000);

}

function showFavourite(message){

favoriteToast.innerHTML=
'<i class="fa-solid fa-heart"></i> '+message;

favoriteToast.classList.add("show");

setTimeout(()=>{

favoriteToast.classList.remove("show");

},2000);

}

function updateProgress(){

const scroll=readingArea.scrollTop;

const height=
readingArea.scrollHeight-
readingArea.clientHeight;

let progress=Math.round((scroll/height)*100);

if(progress<0)progress=0;

if(progress>100)progress=100;

progressBar.style.width=progress+"%";

progressValue.innerHTML=progress+"%";

document.getElementById(
"progressInput"
).value=progress;

document.getElementById(
"scrollPositionInput"
).value=scroll;

}

readingArea.addEventListener(
"scroll",
updateProgress
);

// ===========================================
// DOUBLE CLICK BOOKMARK
// ===========================================
readerPaper.addEventListener("dblclick", (e) => {

    const rect = readerPaper.getBoundingClientRect();

    bookmarkTop =
        readingArea.scrollTop +
        (e.clientY - rect.top);

    floatingBookmark.style.display = "flex";

  floatingBookmark.style.left = "10px";

floatingBookmark.style.top =
bookmarkTop + "px";

    saveBookmark();

    showToast("Bookmark Added");

});

updateProgress();

// Restore floating bookmark

const savedTheme=
localStorage.getItem("reader-theme");

if(savedTheme){

themeSelect.value=savedTheme;

applyTheme(savedTheme);

}

themeSelect.addEventListener(
"change",
()=>{

localStorage.setItem(
"reader-theme",
themeSelect.value
);

applyTheme(themeSelect.value);

});

// ======================================
// THEME BUTTON
// ======================================

themeBtn?.addEventListener("click",()=>{

const themes=["light","sepia","dark"];

let current=
themes.indexOf(themeSelect.value);

current++;

if(current>=themes.length){

current=0;

}

themeSelect.value=
themes[current];

localStorage.setItem(
"reader-theme",
themeSelect.value
);

applyTheme(themeSelect.value);

});

function applyTheme(theme){

document.body.classList.remove("dark-mode");

readerPaper.classList.remove(
"light",
"dark",
"sepia"
);

readerPaper.classList.add(theme);

if(theme==="dark"){

document.body.classList.add("dark-mode");

}

}

// ===============================
// FONT BUTTONS
// ===============================

const increaseFont =
document.getElementById("increaseFont");

const decreaseFont =
document.getElementById("decreaseFont");

increaseFont?.addEventListener("click",()=>{

let size = Number(fontSlider.value);

if(size<34){

size++;

fontSlider.value=size;

readerPaper.style.fontSize=size+"px";

}

});

decreaseFont?.addEventListener("click",()=>{

let size = Number(fontSlider.value);

if(size>14){

size--;

fontSlider.value=size;

readerPaper.style.fontSize=size+"px";

}

});


// ===============================
// AJAX WISHLIST
// ===============================

favoriteBtn?.addEventListener("click", async () => {

    if (USER_ID === "") {

        showFavourite("Please login first");
        return;

    }

    try {

        const response = await fetch(
            CONTEXT_PATH + "/wishlist/toggle-ajax",
            {
                method: "POST",
                headers: {
                    "Content-Type":
                    "application/x-www-form-urlencoded"
                },
                body:
                "bookId=" + BOOK_ID
            }
        );

        const data = await response.json();

        if (!data.success) {

            showFavourite(data.message);
            return;

        }

        if (data.added) {

            favoriteBtn.classList.add("active");

        } else {

            favoriteBtn.classList.remove("active");

        }

        showFavourite(data.message);

    }

    catch (e) {

        showFavourite("Network Error");

    }

});


// ===============================
// AJAX BOOKMARK SAVE
// ===============================

async function saveBookmark(){

    if(USER_ID==="") return;

    const scroll=
    readingArea.scrollTop;

    const height=
    readingArea.scrollHeight-
    readingArea.clientHeight;

    let progress=
    Math.round((scroll/height)*100);

    if(progress<0) progress=0;

    if(progress>100) progress=100;

    try{

        const response=
        await fetch(

            CONTEXT_PATH+
            "/bookmarks/save-ajax",

            {

                method:"POST",

                headers:{

                    "Content-Type":
                    "application/x-www-form-urlencoded"

                },

               body:

"bookId="+BOOK_ID+

"&scrollPosition="+scroll+

"&progress="+progress+

"&bookmarkTop="+bookmarkTop

            }

        );

        const data=
        await response.json();

        if(data.success){

            showToast(data.message);

        }

    }

    catch(e){

        console.log(e);

    }

}


// ===============================
// AUTO SAVE
// ===============================

clearInterval(autoSaveTimer);

autoSaveTimer=

setInterval(

()=>{

saveBookmark();

},

5000

);


// ===============================
// MANUAL BOOKMARK
// ===============================

bookmarkBtn?.addEventListener(

"click",

()=>{

saveBookmark();

}

);


// ===============================
// RESTORE POSITION
// ===============================

window.addEventListener(

"load",

()=>{

const position=

Number(

document
.getElementById(
"savedScrollPosition"
)?.value

);

if(position>0){

setTimeout(()=>{

readingArea.scrollTop=
position;

updateProgress();

},500);

}

}

);

// ===============================
// REVIEW DRAWER
// ===============================

const reviewToggle =
document.getElementById("reviewToggle");

const reviewDrawer =
document.getElementById("reviewDrawer");

const closeDrawer =
document.getElementById("closeDrawer");

reviewToggle?.addEventListener("click",()=>{

reviewDrawer.classList.add("open");

});

closeDrawer?.addEventListener("click",()=>{

reviewDrawer.classList.remove("open");

});

// ===============================
// STAR RATING
// ===============================

let selectedRating=0;

const stars=
document.querySelectorAll(".rating-star");

stars.forEach(star=>{

star.addEventListener("mouseover",()=>{

const rating=
Number(star.dataset.rating);

stars.forEach(s=>{

if(Number(s.dataset.rating)<=rating){

s.classList.remove("fa-regular");

s.classList.add("fa-solid");

}else{

s.classList.remove("fa-solid");

s.classList.add("fa-regular");

}

});

});

star.addEventListener("click",()=>{

selectedRating=
Number(star.dataset.rating);

});

});

document.querySelector(".star-rating")
?.addEventListener("mouseleave",()=>{

stars.forEach(s=>{

if(Number(s.dataset.rating)<=selectedRating){

s.classList.remove("fa-regular");
s.classList.add("fa-solid");

}else{

s.classList.remove("fa-solid");
s.classList.add("fa-regular");

}

});

});

// ===============================
// REVIEW SUBMIT
// ===============================

document
.getElementById("submitReview")
?.addEventListener("click",()=>{

if(USER_ID===""){

alert("Please login first.");

return;

}

const review=
document
.getElementById("reviewText")
.value.trim();

if(selectedRating===0){

alert("Please select a rating.");

return;

}

if(review===""){

alert("Please write your review.");

return;

}

const form=
document.createElement("form");

form.method="POST";

form.action=
CONTEXT_PATH+"/reviews/add";

form.innerHTML=`

<input type="hidden"
name="bookId"
value="${BOOK_ID}">

<input type="hidden"
name="rating"
value="${selectedRating}">

<input type="hidden"
name="review"
value="${review.replace(/"/g,"&quot;")}">

`;

document.body.appendChild(form);

form.submit();

});

// ===============================
// NOTES
// ===============================

document
.getElementById("noteBtn")
?.addEventListener("click",()=>{

const note=

prompt(

"Write your note"

);

if(note){

localStorage.setItem(

"BOOK_NOTE_"+BOOK_ID,

note

);

showToast("Note Saved");

}

});

// ===============================
// COPY
// ===============================

document
.getElementById("copyBtn")
?.addEventListener("click",()=>{

const text=
window.getSelection().toString();

if(text.length===0)return;

navigator.clipboard
.writeText(text);

showToast("Copied");

});

// ===============================
// HIGHLIGHT
// ===============================

document
.getElementById("highlightBtn")
?.addEventListener("click",()=>{

document.execCommand(

"backColor",

false,

"#ffe066"

);

showToast("Highlighted");

});

// ===============================
// SCROLL TOP
// ===============================

document
.getElementById("scrollTopBtn")
?.addEventListener("click",()=>{

readingArea.scrollTo({

top:0,

behavior:"smooth"

});

});

// ===============================
// FULLSCREEN
// ===============================

fullscreenBtn
?.addEventListener("click",()=>{

if(!document.fullscreenElement){

document.documentElement
.requestFullscreen();

}else{

document.exitFullscreen();

}

});

// ===========================================
// EXIT MODAL
// ===========================================

const exitModal =
document.getElementById("exitModal");

document
.getElementById("backBtn")
?.addEventListener("click",()=>{

exitModal.classList.add("show");

});

document
.getElementById("cancelExit")
?.addEventListener("click",()=>{

exitModal.classList.remove("show");

});

document
.getElementById("leaveExit")
?.addEventListener("click",()=>{

window.history.back();

});

document
.getElementById("saveExit")
?.addEventListener("click",async()=>{

await saveBookmark();

window.history.back();

});

// ===========================================
// RESTORE LAST POSITION
// ===========================================

window.addEventListener("load", () => {

    const scrollPosition = Number(
        document.getElementById("savedScrollPosition")?.value || 0
    );

    const savedTop = Number(
        document.getElementById("savedBookmarkTop")?.value || 0
    );

    setTimeout(() => {

        if (scrollPosition > 0) {

            readingArea.scrollTop = scrollPosition;

            floatingBookmark.style.display = "flex";
            floatingBookmark.style.left = "10px";
            floatingBookmark.style.top = savedTop + "px";
        }

        updateProgress();

    }, 600);

});

// ===========================================
// KEYBOARD SHORTCUTS
// ===========================================

document.addEventListener("keydown",(e)=>{

// Ctrl + B

if(e.ctrlKey && e.key==="b"){

e.preventDefault();

saveBookmark();

}

// Ctrl + D

if(e.ctrlKey && e.key==="d"){

e.preventDefault();

themeBtn.click();

}

// Ctrl + ↑

if(e.ctrlKey && e.key==="ArrowUp"){

e.preventDefault();

fontSlider.value=

Number(fontSlider.value)+1;

fontSlider.dispatchEvent(

new Event("input")

);

}

// Ctrl + ↓

if(e.ctrlKey && e.key==="ArrowDown"){

e.preventDefault();

fontSlider.value=

Number(fontSlider.value)-1;

fontSlider.dispatchEvent(

new Event("input")

);

}

// Escape

if(e.key==="Escape"){

reviewDrawer.classList.remove("open");

exitModal.classList.remove("show");

}

});

// ===========================================
// SMOOTH READER FADE
// ===========================================

window.addEventListener("load",()=>{

document.body.classList.add("loaded");

});

// ===========================================
// BEFORE LEAVING PAGE
// ===========================================

window.addEventListener(

"beforeunload",

()=>{

saveBookmark();

}

);

// ===========================================
// PREMIUM LOADING EFFECT
// ===========================================

readerPaper.animate(

[

{

opacity:0,

transform:"translateY(30px)"

},

{

opacity:1,

transform:"translateY(0)"

}

],

{

duration:800,

fill:"forwards",

easing:"ease"

}

);

// ===========================================
// READING TIMER
// ===========================================

let readingSeconds=0;

setInterval(()=>{

readingSeconds++;

},1000);

// ===========================================
// ESTIMATED READING TIME
// ===========================================

function estimateReadingTime(){

const words=

readerPaper.innerText

.trim()

.split(/\s+/)

.length;

const minutes=

Math.ceil(words/220);

console.log(

"Estimated Reading Time:",

minutes,

"minutes"

);

}

estimateReadingTime();

// ===========================================
// END
// ===========================================