const termekek = [
    { nev: "Stúdió Mikrofon", ar: 45000, kategoria: "Mikrofon", leiras: "Kiváló minőségű kondenzátor mikrofon énekhez." },
    { nev: "Keverőpult", ar: 120000, kategoria: "Keverő", leiras: "8 csatornás analóg keverőpult beépített effektekkel." },
    { nev: "Stúdió Monitor Hangfal", ar: 85000, kategoria: "Hangfal", leiras: "Aktív stúdió monitor hangfal pár." },
    { nev: "Fejhallgató", ar: 29990, kategoria: "Fejhallgató", leiras: "Zárt kialakítású stúdió fejhallgató." }
];

document.addEventListener("DOMContentLoaded", () => {
    const kontener = document.getElementById("termekek-kontener");
    if (!kontener) return;

    termekek.forEach(termek => {
        const oszlop = document.createElement("div");
        oszlop.className = "col-12 col-md-4 col-lg-3 d-flex";

        oszlop.innerHTML = `
            <div class="card w-100 shadow-sm d-flex flex-column">
                <div class="card-body d-flex flex-column">
                    <h5 class="card-title fw-bold">${termek.nev}</h5>
                    <p class="card-text text-success fw-semibold">Ár: ${termek.ar.toLocaleString()} Ft</p>
                    <p class="card-text text-muted">Kategória: ${termek.kategoria}</p>
                    <p class="card-text mt-auto">${termek.leiras}</p>
                </div>
            </div>
        `;
        kontener.appendChild(oszlop);
    });
});