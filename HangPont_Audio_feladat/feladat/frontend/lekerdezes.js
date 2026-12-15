document.addEventListener("DOMContentLoaded", () => {
    const gomb = document.getElementById("adatokLekereseGomb");
    const kontener = document.getElementById("termekek-kontener");

    if (!gomb || !kontener) return;

    gomb.addEventListener("click", async () => {
        try {
            const valasz = await fetch("http://localhost:4000/api/hangeszkozok");
            if (!valasz.ok) {
                throw new Error("Nem sikerült lekérni az adatokat a szerverről!");
            }
            const termekek = await valasz.json();

            kontener.innerHTML = "";

            termekek.forEach(termek => {
                const oszlop = document.createElement("div");
                oszlop.className = "col-12 col-md-4 col-lg-3 d-flex";

                oszlop.innerHTML = `
                    <div class="card w-100 shadow-sm d-flex flex-column">
                        <img src="${termek.kep}" class="card-img-top object-fit-cover" alt="${termek.nev}" style="height: 180px;">
                        <div class="card-body d-flex flex-column text-start">
                            <h5 class="card-title fw-bold text-center">${termek.nev}</h5>
                            <p class="card-text text-success fw-semibold mb-1">Ár: ${termek.ar.toLocaleString()} Ft</p>
                            <p class="card-text text-muted small mb-2">Kategória: ${termek.kategoria}</p>
                            <p class="card-text small mb-4">${termek.leiras}</p>
                            
                            <!-- Törlés gomb a bal alsó sarokban, funkció nélkül -->
                            <div class="mt-auto">
                                <button type="button" class="btn btn-outline-danger btn-sm">Törlés</button>
                            </div>
                        </div>
                    </div>
                `;
                kontener.appendChild(oszlop);
            });

        } catch (hiba) {
            console.error(hiba);
            kontener.innerHTML = `<div class="alert alert-danger w-100" role="alert">Hiba történt a kommunikáció során a szerverrel.</div>`;
        }
    });
});