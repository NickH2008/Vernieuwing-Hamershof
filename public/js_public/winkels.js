const categoryMap = {};
let alleWinkels = [];
let selectedCategory = new URLSearchParams(window.location.search).get("category") || "all";
let searchQuery = "";

const searchInput = document.getElementById("searchInput");
const winkelList = document.getElementById("winkelList");
const foundElement = document.getElementById("found");
const categoryButtons = Array.from(document.querySelectorAll("#zoek-wrapper button"));

function toonWinkels(winkels) {
    if (!winkelList) {
        return;
    }

    winkelList.innerHTML = "";

    winkels.forEach(w => {
        const li = document.createElement("li");
        li.className = "card";

        const coverSrc = w.cover_image ? "/" + w.cover_image : null;
        const logoSrc = w.logo ? "/" + w.logo : null;
        const coverHTML = coverSrc
            ? `<img class="card-cover" src="${coverSrc}" alt="${w.winkel_name}">`
            : `<div class="card-cover-placeholder">Geen afbeelding</div>`;

        const catName = categoryMap[w.category_id] || "Onbekend";
        const desc = w.description || "";

        li.innerHTML = `
    ${coverHTML}
    <div class="card-body">
        ${logoSrc ? `<img src="${logoSrc}" class="logo-img" alt="logo van ${w.winkel_name}">` : ""}
        <p class="card-name">${w.winkel_name}</p>
        <span class="card-category">${catName}</span>
        ${desc ? `<p class="card-desc">${desc}</p>` : ""}
        <a href="/winkel/${w.winkel_id}" class="btn-bezoek">Bekijk winkel →</a>
    </div>
`;

        winkelList.appendChild(li);
    });
}

function setActiveCategory(category) {
    categoryButtons.forEach(btn => {
        btn.classList.toggle("active", btn.dataset.category === category);
    });
}

function updateFoundCount(count) {
    if (!foundElement) {
        return;
    }

    const winkelLabel = count === 1 ? "winkel" : "winkels";
    foundElement.textContent = `${count} ${winkelLabel} gevonden`;
}

function renderFilteredWinkels() {
    const zoekTerm = searchQuery.trim().toLowerCase();

    const gefilterd = alleWinkels.filter(w => {
        const categoryMatch = selectedCategory === "all" || String(w.category_id) === selectedCategory;
        const searchMatch = !zoekTerm || String(w.winkel_name || "").toLowerCase().includes(zoekTerm);
        return categoryMatch && searchMatch;
    });

    toonWinkels(gefilterd);
    updateFoundCount(gefilterd.length);
}

async function laadWinkels() {
    try {
        const categoriesResponse = await fetch("/api/get_categories");
        const categoriesData = await categoriesResponse.json();

        if (categoriesData.status === "success" && categoriesData.data) {
            categoriesData.data.forEach(c => {
                categoryMap[c.category_id] = c.category_name;
            });
        }

        const winkelsResponse = await fetch("/api/get_winkels");
        const winkelsData = await winkelsResponse.json();

        if (winkelsData.status === "success" && winkelsData.data) {
            alleWinkels = winkelsData.data;

            if (selectedCategory !== "all" && !categoryButtons.some(btn => btn.dataset.category === selectedCategory)) {
                selectedCategory = "all";
            }

            setActiveCategory(selectedCategory);
            renderFilteredWinkels();
        }
    } catch (err) {
        console.error("Fout:", err);
    }
}

if (searchInput) {
    searchInput.addEventListener("input", function () {
        searchQuery = this.value;
        renderFilteredWinkels();
    });
}

categoryButtons.forEach(btn => {
    btn.addEventListener("click", function () {
        selectedCategory = this.dataset.category || "all";
        setActiveCategory(selectedCategory);
        renderFilteredWinkels();
    });
});

setActiveCategory(selectedCategory);
laadWinkels();
