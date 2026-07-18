let fontSize = 18;

const reader = document.getElementById("readerContent");

document.getElementById("increaseFont")?.addEventListener("click", () => {
    fontSize += 2;
    reader.style.fontSize = fontSize + "px";
});

document.getElementById("decreaseFont")?.addEventListener("click", () => {
    if (fontSize > 12) {
        fontSize -= 2;
        reader.style.fontSize = fontSize + "px";
    }
});

document.getElementById("themeBtn")?.addEventListener("click", () => {
    document.body.classList.toggle("dark-mode");
});

document.getElementById("reviewToggle")?.addEventListener("click", () => {
    document.getElementById("reviewDrawer").classList.toggle("open");
});

document.getElementById("closeDrawer")?.addEventListener("click", () => {
    document.getElementById("reviewDrawer").classList.remove("open");
});

document.getElementById("fullscreenBtn")?.addEventListener("click", () => {
    if (!document.fullscreenElement) {
        document.documentElement.requestFullscreen();
    } else {
        document.exitFullscreen();
    }
});

document.getElementById("backBtn")?.addEventListener("click", () => {
    if (confirm("Leave the reader? Unsaved reading position may be lost.")) {
        history.back();
    }
});

document.getElementById("bookmarkBtn")?.addEventListener("click", () => {

    const scrollPosition = Math.round(window.scrollY);

    const progress = Math.round(
        (window.scrollY /
            (document.body.scrollHeight - window.innerHeight)) * 100
    );

    const form = document.createElement("form");
    form.method = "POST";
    form.action = CONTEXT_PATH + "/bookmarks/save";

    form.innerHTML = `
        <input type="hidden" name="bookId" value="${BOOK_ID}">
        <input type="hidden" name="scrollPosition" value="${scrollPosition}">
        <input type="hidden" name="progress" value="${progress}">
    `;

    document.body.appendChild(form);
    form.submit();
});