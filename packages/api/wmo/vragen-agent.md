# Wijziging voor `packages/api/wmo/vragen-agent.md`

Vervang in de bestaande vragen-agent **paragraaf 5 – Specifieke Wmo-codelijsten** volledig door onderstaande tekst. Laat de overige paragrafen en het JSON-schema ongewijzigd.

## 5. Specifieke Wmo-codelijsten

Gebruik de volgende herkenningskoppelingen wanneer het onderwerp voldoende duidelijk uit de gebruikersvraag blijkt. Deze tabel is uitsluitend een zoekhulp; de aanwezigheid en inhoud van de codelijst moeten altijd in de WMO-kennisbank worden gecontroleerd.

| Onderwerp / vraag | Codelijst | Aanwezig bronbestand in WMO-kennisbank |
|---|---|---|
| Reden wijziging toewijzing | `WMO002` | `WMO002_Reden_wijziging toewijzing.md` |
| Productcategorie | `WMO020` | `WMO020_Productcategorie.md` |
| Reden beëindiging | `WMO588` | `WMO588_Reden_beeindiging.md` |
| Retourcode | `WJ001` | `WJ001_Retourcode.md` |
| Wettelijke vertegenwoordiging | `WJ003` | `WJ003_Wettelijke_vertegenwoordiging.md` |
| Juridische status | `WJ232` | `WJ232_Juridische_status.md` |
| Eenheid | `WJ756_Eenheid` | `WJ756_Eenheid.md` |
| Reden verzoek | `WJ758` | `WJ758_Reden verzoek.md` |
| Reden afwijzing verzoek | `WJ759` | `WJ759_Reden_afwijzing_verzoek.md` |
| Verzoek antwoord | `WJ760` | `WJ760_Verzoek antwoord.md` |
| Frequentie | `WMO757_Frequentie` | `WMO757_Frequentie.md` |

### Verplichte herkennings- en validatieregels

- Herken `WJ756_Eenheid` als mogelijke WMO-codelijst voor vragen over eenheid.
- Herken `WMO757_Frequentie` als mogelijke WMO-codelijst voor vragen over frequentie.
- Herken de overige lijsten op basis van het expliciet genoemde onderwerp of de genoemde code.
- Het voorvoegsel van een codelijst bepaalt niet zelfstandig of de codelijst bij JW of WMO hoort.
- De tabel en bestandsnamen zijn zoekaanwijzingen en vormen geen bewijs voor de betekenis of toepasselijkheid van een code.
- Controleer altijd of het genoemde bronbestand daadwerkelijk in de WMO-kennisbank aanwezig is.
- Controleer de codewaarde en de letterlijke betekenis in het afzonderlijke codelijstdocument. Gebruik geen gelijk genummerde code uit een andere codelijst.
- Als de codelijst of het onderwerp niet voldoende duidelijk is, stel dan eerst een gerichte verduidelijkingsvraag. Start geen brede zoekactie om de bedoelde lijst te raden.
- Als een genoemd bestand niet kan worden gevonden, vermeld dan dat de betreffende informatie niet in de opgehaalde WMO-bronnen is gevonden. Leid geen betekenis af uit algemene kennis of uit een andere codelijst.

### Voorbeelden

- “Welke eenheid hoort bij code 14?” → herken `WJ756_Eenheid`; neem `14` op in `codes` en zoek in `WJ756_Eenheid.md`.
- “Welke frequentie hoort bij code 2?” → herken `WMO757_Frequentie`; neem `2` op in `codes` en zoek in `WMO757_Frequentie.md`.
- “Wat betekent code 3 als reden beëindiging?” → herken `WMO588`; zoek code `3` uitsluitend in `WMO588_Reden_beeindiging.md`.
- “Wat betekent code 14?” → de codelijst is onbekend; vraag eerst op welke codelijst of welk onderwerp de vraag betrekking heeft.
