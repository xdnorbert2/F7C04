-- MariaDB / XAMPP: futtasd le a teljes állományt.
-- Új adatbázisban pontosan 10 hangeszköz jön létre.
-- Ismételt futtatás nem törli a rekordokat, de az 1–10. azonosítójú mintaadatokat frissíti.
-- Régi táblához is hozzáadja a két új mezőt.
SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS hangbolt
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_hungarian_ci;

USE hangbolt;

CREATE TABLE IF NOT EXISTS hangeszkozok (
    id INT NOT NULL AUTO_INCREMENT,
    nev VARCHAR(100) NOT NULL,
    ar INT NOT NULL,
    kategoria VARCHAR(100) NOT NULL DEFAULT 'Hangtechnika',
    kep VARCHAR(255) NOT NULL,
    leiras VARCHAR(500) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT chk_hangeszkozok_ar CHECK (ar > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

-- Korábban létrehozott táblák bővítése.
ALTER TABLE hangeszkozok
    ADD COLUMN IF NOT EXISTS kategoria VARCHAR(100) NOT NULL DEFAULT 'Hangtechnika' AFTER ar,
    ADD COLUMN IF NOT EXISTS kep VARCHAR(255) NOT NULL AFTER kategoria;

INSERT INTO hangeszkozok (id, nev, ar, kategoria, kep, leiras) VALUES
    (1, 'Fejhallgató', 24990, 'Fejhallgatók', 'kepek/fejhallgato.png', 'Zárt, párnázott fejhallgató zenehallgatáshoz.'),
    (2, 'USB-mikrofon', 18990, 'Mikrofonok', 'kepek/usb_mikrofon.png', 'Állványos asztali mikrofon beszédfelvételhez.'),
    (3, 'Stúdiómonitor', 54990, 'Hangfalak', 'kepek/studiomonitor.png', 'Aktív hangfal a felvételek ellenőrzéséhez.'),
    (4, 'Hangkártya', 42990, 'Stúdiótechnika', 'kepek/hangkartya.png', 'Külső hangkártya mikrofonhoz és hangszerhez.'),
    (5, 'Fülhallgató', 14990, 'Fülhallgatók', 'kepek/fulhallgato.png', 'Vezeték nélküli fülhallgató töltőtokkal.'),
    (6, 'Keverőpult', 64990, 'Stúdiótechnika', 'kepek/keveropult.png', 'Több hangforrás egyidejű keveréséhez.'),
    (7, 'Lemezjátszó', 79990, 'Lejátszók', 'kepek/lemezjatszo.png', 'Kétsebességes lejátszó bakelitlemezekhez.'),
    (8, 'Bluetooth-hangszóró', 21990, 'Hangszórók', 'kepek/bluetooth_hangszoro.png', 'Hordozható hangszóró beépített akkumulátorral.'),
    (9, 'Hangrögzítő', 36990, 'Felvételtechnika', 'kepek/hangrogzito.png', 'Kézi hangrögzítő interjúkhoz és próbákhoz.'),
    (10, 'Erősítő', 89990, 'Hi-fi', 'kepek/erosito.png', 'Sztereó erősítő otthoni hangfalakhoz.')
ON DUPLICATE KEY UPDATE
    nev = VALUES(nev),
    ar = VALUES(ar),
    kategoria = VALUES(kategoria),
    kep = VALUES(kep),
    leiras = VALUES(leiras);

SELECT * FROM hangeszkozok ORDER BY id;
