# Overzicht codelijsten iJw

## Definitie

Overzicht van codelijstdocumenten die op dit moment in de JW-kennisbank van JaapJunior zijn opgenomen. Het overzicht ondersteunt het vinden van de afzonderlijke bronbestanden voor vragen over iJw-berichtenverkeer.

Dit overzicht is uitsluitend een wegwijzer. De inhoud van het afzonderlijke codelijstdocument is altijd leidend voor codewaarden, betekenissen en omschrijvingen. De aanwezigheid van een bestand in deze map bewijst op zichzelf niet dat de codelijst voor iedere vraag of ieder gegevenselement toepasselijk is.

---

## Metadata

| Veld | Waarde |
|---|---|
| Domein | iJw |
| Type | Overzicht codelijsten |
| Gebruik | AI-chatbot / RAG / documentatie |
| Formaat | Markdown / JSON |
| Doel | Wegwijzer naar afzonderlijke codelijstdocumenten |
| Bron | https://informatiemodel.istandaarden.nl/informatiemodel/ijw/3.2/codelijsten/ |

---

## Codelijsten en bronbestanden

De bestandsnamen in deze tabel zijn gecontroleerd aan de hand van de actuele inhoud van `packages/api/jw/bronnen/codelijsten/` in de repository.

| Code / sleutel | Naam | Beschrijving | Exact bronbestand |
|---|---|---|---|
| Fo01 | Foutcodelijst | Foutcodes die kunnen optreden binnen het berichtenverkeer. Raadpleeg het bronbestand voor de precieze reikwijdte en betekenis. | `Fo01_Foutcodelijst.md` |
| CBS_Gemeentecodes | Gemeentecodes | Gemeentecodes volgens de opgenomen CBS-codelijst. | `CBS_Gemeentecodes.md` |
| COD002VEKTIS | Berichtcode | Berichtcode volgens de Vektis-standaard. | `COD002VEKTIS_Berichtcode.md` |
| COD032 | Land | Identificatie van een land of gebiedsdeel. | `COD032_Land.json` |
| COD043 | Indicatie debet/credit | Gecodeerde aanduiding voor debet of credit. | `COD043_Indicatie_debet_credit.md` |
| COD046 | Geslacht | Gecodeerde aanduiding van geslacht. | `COD046_Geslacht.md` |
| COD170 | Datumgebruik | Codering om aan te geven welk deel van een datum onbekend is. | `COD170_Datumgebruik.md` |
| COD260 | Ja of nee | Codering voor ja of nee. | `COD260_Ja_nee.md` |
| COD327 | Code verwijzer | Aanduiding van de aard van de (zelf)verwijzer. | `COD327_Code_verwijzer.md` |
| COD467 | Status aanlevering | Indicatie over de status van informatie in de berichtklasse. | `COD467_Status_aanlevering.md` |
| COD472 | Soort relatie | Aanduiding van de relatie van een persoon ten opzichte van de cliënt. | `COD472_Soort_relatie.md` |
| COD700 | Naamgebruik | Gecodeerde aanduiding van naamgebruik. | `COD700_Naamgebruik.md` |
| COD747 | Communicatievorm | Gecodeerde aanduiding van de bijzondere vorm van communicatie. | `COD747_Communicatievorm.md` |
| COD757 | Soort adres | Nadere typering van het adres. | `COD757_Soort_adres.md` |
| Foutcodelijst VECOZO | Aanvullende foutcodelijst | Aanvullende foutinformatie volgens het opgenomen VECOZO-document. Raadpleeg het bronbestand voor de precieze inhoud. | `Foutcodelijst_Vecozo.md` |
| JZ002 | Reden wijziging toewijzing | De reden waarom een toewijzing wordt gewijzigd. | `JZ002_Reden_wijziging_toewijzing.md` |
| JZ020 | Productcategorie | Gecodeerde aanduiding van een productcategorie binnen de iJw-context. | `JZ020_Productcategorie.md` |
| JZ588 | Reden beëindiging | De reden van beëindiging van Jeugdhulp bij een cliënt. | `JZ588_Reden_beeindiging.md` |
| NUM061 | Aanduiding woonadres | Aanduiding die wordt gebruikt voor adressen die niet zijn voorzien van de gebruikelijke straatnaam- en huisnummeraanduidingen. | `NUM061_Aanduiding_woonadres.md` |
| WJ001 | Retourcode | Code die in een retourbericht het resultaat van de beoordeling van een ontvangen bericht(deel) weergeeft. | `WJ001_Retourcode.md` |
| WJ003 | Wettelijke vertegenwoordiging | Wettelijke vertegenwoordiging die voor de cliënt van toepassing is. | `WJ003_wettelijke_vertegenwoordiging.md` |
| WJ232 | Juridische status | Juridische situatie die voor de cliënt van toepassing is. | `WJ232_Juridische_status.md` |
| WJ756 | Eenheid | Gecodeerde aanduiding van de eenheid waarin de omvang van een product of ondersteuning wordt uitgedrukt. | `WJ756_Eenheid.md` |
| WJ758 | Reden verzoek | Gecodeerde aanduiding voor de reden van een verzoek. | `WJ758_Reden_verzoek.md` |
| WJ759 | Reden afwijzing verzoek | Gecodeerde aanduiding voor de reden van afwijzing van een verzoek. | `WJ759_Reden_afwijzing_verzoek.md` |
| WJ760 | Verzoek antwoord | Gecodeerde aanduiding voor het antwoord op een verzoek. | `WJ760_Verzoek_antwoord.md` |
| WMO757 | Frequentie | Frequentie van de te leveren of geleverde ondersteuning. Dit bestand staat in de huidige JW-kennisbankmap; de toepasselijkheid op een iJw-vraag moet afzonderlijk worden vastgesteld. | `WMO757_Frequentie.md` |

---

## Gebruik door JaapJunior

- Gebruik dit overzicht uitsluitend om het verwachte afzonderlijke bronbestand te vinden.
- De afzonderlijke codelijstdocumenten zijn leidend voor codewaarden, betekenissen en omschrijvingen.
- Controleer vóór beantwoording of het exacte bronbestand daadwerkelijk in de JW-kennisbank aanwezig is en geraadpleegd kan worden.
- Controleer bij een concrete codevraag of exact die code voorkomt in de betreffende codelijst.
- Een zoekresultaat, mapping of vermelding in dit overzicht is geen bewijs dat een concrete code bestaat.
- Een `WJ`-prefix betekent niet automatisch dat een codelijst buiten de JW-kennisbank valt.
- Een `WMO`-prefix betekent niet automatisch dat een bestand ontbreekt uit de JW-kennisbank, maar ook niet dat het bestand inhoudelijk op iedere iJw-vraag van toepassing is.
- Gebruik nooit een gelijk genummerde code uit een andere codelijst of een ander domein als alternatief.
- Als een bestand ontbreekt of niet kan worden opgehaald, meld dan dat de informatie niet in het betreffende afzonderlijke bronbestand is gevonden.
- Leid geen codewaarden of betekenissen af uit algemene kennis, codenummers of vergelijkbare codelijsten.

## Herkenningskoppelingen

| Onderwerp | Mogelijke codelijst |
|---|---|
| Eenheid | `WJ756_Eenheid` |
| Frequentie | `WMO757_Frequentie` — alleen gebruiken wanneer de vraagcontext en de broninhoud de relevantie bevestigen |
| Juridische status | `WJ232_Juridische_status` |
| Productcategorie | `JZ020_Productcategorie` |
| Reden afwijzing verzoek | `WJ759_Reden_afwijzing_verzoek` |
| Reden beëindiging | `JZ588_Reden_beeindiging` |
| Reden wijziging toewijzing | `JZ002_Reden_wijziging_toewijzing` |
| Reden verzoek | `WJ758_Reden_verzoek` |
| Retourcode | `WJ001_Retourcode` |
| Verzoek antwoord | `WJ760_Verzoek_antwoord` |
| Wettelijke vertegenwoordiging | `WJ003_wettelijke_vertegenwoordiging` |

Deze koppelingen zijn uitsluitend zoekhulp. De precieze toepasselijkheid moet worden vastgesteld aan de hand van het afzonderlijke bronbestand en de relevante iJw-specificaties.
