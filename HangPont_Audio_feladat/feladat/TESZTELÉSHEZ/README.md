# HangPont Audio – indítási útmutató

1. Indítsd el a MariaDB szervert (XAMPP-ban a MySQL szolgáltatást).
2. Futtasd a `sql_mdb/hangbolt.sql` teljes tartalmát phpMyAdminban vagy MariaDB-kliensben. Friss adatbázis esetén 10 hangeszköz jön létre.
3. Az alapértelmezett kapcsolat: localhost:3306, root, üres jelszó, hangbolt adatbázis. Ha eltér, módosítsd a `backend_c/Hangbolt.API/appsettings.json` állományt.
4. Windows alatt indítsd el a `backend_c/start.bat` állományt, vagy nyisd meg a `backend_c/Hangbolt.sln` megoldást Visual Studio 2022-ben, és indítsd a http profillal. Terminálból a backend_c mappában: `dotnet run --project Hangbolt.API --launch-profile http`.
5. Ellenőrizd a szerver elérhetőségét a böngészőben: http://localhost:4000/api/hangeszkozok
6. Nyisd meg az index.html állományt a böngészőben, és végezd el a Word-feladatlapban szereplő feladatokat.

Szükséges: .NET 8 SDK, MariaDB; az első indításkor internetkapcsolat lehet szükséges a NuGet-csomagokhoz. A Bootstrap betöltéséhez is szükség lehet internetkapcsolatra.

A backend és az SQL készen kapott infrastruktúra, nem része a frontend programozási feladatnak. A dolgozat teszteléséhez készült!
