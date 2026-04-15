const categoryCountElements = Array.from(document.querySelectorAll("[data-category-count]"));

function formatWinkelCount(count) {
    return `${count} ${count === 1 ? "winkel" : "winkels"}`;
}

async function laadCategorieTellingen() {
    if (!categoryCountElements.length) {
        return;
    }

    try {
        const response = await fetch("/api/get_winkels");
        const result = await response.json();

        if (result.status !== "success" || !Array.isArray(result.data)) {
            return;
        }

        const countByCategory = result.data.reduce((acc, winkel) => {
            const categoryId = String(winkel.category_id);
            acc[categoryId] = (acc[categoryId] || 0) + 1;
            return acc;
        }, {});

        categoryCountElements.forEach(element => {
            const categoryId = element.dataset.categoryCount;
            const count = countByCategory[categoryId] || 0;
            element.textContent = formatWinkelCount(count);
        });
    } catch (error) {
        console.error("Kon winkelaantallen niet laden:", error);
    }
}

laadCategorieTellingen();

