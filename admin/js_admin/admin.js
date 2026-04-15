// Load categories on page load
document.addEventListener("DOMContentLoaded", function() {
    const selectElement = document.getElementById("category_id");

    if (selectElement) { // ← alleen uitvoeren als het element bestaat
        fetch("../api/get_categories")
            .then(res => res.json())
            .then(data => {
                if (data.status === "success" && data.data) {
                    selectElement.innerHTML = '';
                    data.data.forEach(category => {
                        const option = document.createElement("option");
                        option.value = category.category_id;
                        option.textContent = category.category_name;
                        selectElement.appendChild(option);
                    });
                } else {
                    selectElement.innerHTML = '<option value="">Geen categorieen gevonden</option>';
                }
            })
            .catch(err => {
                console.error("Error loading categories:", err);
                selectElement.innerHTML = '<option value="">Kon categorieen niet laden</option>';
            });
    }
});

const dagen = ['Maandag', 'Dinsdag', 'Woensdag', 'Donderdag', 'Vrijdag', 'Zaterdag', 'Zondag'];

function buildOpeningstijdenUI(bestaande = []) {
    const wrapper = document.getElementById('openingstijden-wrapper');
    if (!wrapper) return;
    wrapper.innerHTML = '';

    dagen.forEach(dag => {
        const bestaand = bestaande.find(t => t.dag === dag);
        const gesloten = bestaand ? parseInt(bestaand.gesloten) === 1 : (dag === 'Zondag');

        const row = document.createElement('div');
        row.className = 'tijd-row';
        row.dataset.dag = dag;
        row.innerHTML = `
            <span class="tijd-dag">${dag}</span>
            <div class="tijd-inputs" style="${gesloten ? 'opacity:0.35;pointer-events:none;' : ''}">
                <input type="time" class="open-tijd" value="${bestaand && !gesloten ? bestaand.open_tijd?.slice(0,5) : '09:00'}">
                <span class="tijd-sep">–</span>
                <input type="time" class="sluit-tijd" value="${bestaand && !gesloten ? bestaand.sluit_tijd?.slice(0,5) : '18:00'}">
            </div>
            <label class="gesloten-label">
                <input type="checkbox" class="gesloten-check" ${gesloten ? 'checked' : ''}> Gesloten
            </label>
        `;

        row.querySelector('.gesloten-check').addEventListener('change', function () {
            const inputs = row.querySelector('.tijd-inputs');
            inputs.style.opacity = this.checked ? '0.35' : '1';
            inputs.style.pointerEvents = this.checked ? 'none' : '';
        });

        wrapper.appendChild(row);
    });
}

function getOpeningstijdenData() {
    const rows = document.querySelectorAll('.tijd-row');
    return Array.from(rows).map(row => ({
        dag: row.dataset.dag,
        open: row.querySelector('.open-tijd').value,
        sluit: row.querySelector('.sluit-tijd').value,
        gesloten: row.querySelector('.gesloten-check').checked ? 1 : 0
    }));
}

// Standaard laden bij nieuwe winkel
buildOpeningstijdenUI();

fetch("../api/get_fotos")
    .then(res => res.json())
    .then(data => {
        if (data.status === "success" && data.data) {
            const container = document.getElementById("foto_id");

            if (container) { // ← null-check toevoegen
                container.innerHTML = '';
                data.data.forEach(foto => {
                    const img = document.createElement("img");
                    img.src = "/" + foto.image_path;
                    img.alt = "Winkel foto";
                    container.appendChild(img);
                });
            }
        }
    })
    .catch(err => console.error("Error loading fotos:", err));

const registerForm = document.getElementById("registerForm");

if (registerForm) {
registerForm.addEventListener("submit", function(e) {
    e.preventDefault();

    fetch("../winkels/create", {
        method: "POST",
        body: new FormData(this)
    })
        .then(res => res.json())
        .then(data => {
            if (data.status === "success") {
                // Haal winkel_id op via naam (of geef het terug vanuit je API)
                return fetch("../api/get_winkels")
                    .then(r => r.json())
                    .then(d => {
                        const naam = document.getElementById('winkel_name').value;
                        const winkel = d.data.find(w => w.winkel_name === naam);
                        if (!winkel) return;

                        return fetch("../api/save_openingstijden", {
                            method: "POST",
                            headers: { "Content-Type": "application/json" },
                            body: JSON.stringify({
                                winkel_id: winkel.winkel_id,
                                tijden: getOpeningstijdenData()
                            })
                        });
                    });
            } else {
                alert("Fout: " + data.message);
            }
        })
        .then(() => {
            alert("Winkel en openingstijden succesvol opgeslagen!");
            registerForm.reset();
            buildOpeningstijdenUI();
        })
        .catch(err => console.error("Fout:", err));
});
}
