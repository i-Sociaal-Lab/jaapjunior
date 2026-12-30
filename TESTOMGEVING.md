# Testomgeving

`main` is de complete testversie: code, bronnen, prompts en deploybestanden.
Live staat in een aparte branch: `assistent-berichtenverkeer-en-zorgadministratie-live`.

## Aanpassen

Pas aan in `main` op GitHub:

- `packages/api/jw`, `packages/api/wmo`, `packages/api/cs-wmo`: bronnen en prompts
- `packages/api/src/agent.ts`, `vragen-agent.ts`, `markdown-loader.ts`: agentcode

Werk altijd vanuit een nieuwe download van `main`. Upload geen bestanden uit een oude map op je computer: die overschrijven nieuwere versies.

Upload vooral geen oude versie van:

- `packages/api/src/api.ts` (anders komt de login terug en geeft de chat een 401-fout)
- `packages/api/package.json` en `bun.lock` (anders mislukt de build)
- `packages/frontend`

## Deployen naar test

Nodig: Azure CLI en toegang tot de resourcegroep `chatbot_jaapjunior_rg`.

1. Zet je wijzigingen eerst in `main` op GitHub. Het script bouwt vanaf GitHub, niet vanaf je eigen computer.
2. Open PowerShell in de map met `deploy-test.ps1`.
3. Voer uit:

```powershell
az login
powershell -ExecutionPolicy Bypass -File .\deploy-test.ps1
```

Het script werkt de API altijd bij, en de frontend alleen als die is gewijzigd. Wil je toch allebei bijwerken, voeg dan `-Alles` toe.

Het script stopt als er een oude versie van belangrijke bestanden in `main` staat. Het raakt alleen `jaapjunior-test` en `jaapjunior-api-test` bij, niet live. Aan het eind toont het de opdrachten om terug te gaan naar de vorige versie.

## Een oude api.ts herstellen

1. Open op GitHub `packages/api/src/api.ts` in `main` en klik op **History**.
2. Open de laatste goede versie en kopieer de inhoud.
3. Plak die in het huidige bestand en sla op met **Commit changes**.
