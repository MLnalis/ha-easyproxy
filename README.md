# EasyProxy per Home Assistant OS

Add-on che usa l'immagine originale `ghcr.io/realbestia1/easyproxy:latest`.

## Installazione
- Da GitHub: carica questi file in un repository pubblico, poi in Home Assistant: Impostazioni > App (Add-on) > Store > menu ⋮ > Repository.
- In locale: copia la cartella `easyproxy` in `/addons`, poi nello Store scegli "Controlla aggiornamenti".

Imposta `api_password`, avvia, apri `http://IP_DI_HA:7860/admin`.

## Aggiornare
Pagina dell'add-on > Ricompila (Rebuild). Terminale: `ha apps rebuild <slug>`.

Dati e configurazione restano in `/data`. Le registrazioni non sono incluse nei backup.
