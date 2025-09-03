# PC_Report — Inventario Hardware/OS Windows in un unico file

**PC_Report.ps1** genera un **report completo** del tuo PC Windows (hardware, driver, rete, dischi, hotfix, servizi, ecc.) in **un solo file `.txt`** pulito e leggibile, con **sezioni in maiuscolo**.

## ✨ Cosa fa (in breve)
- Raccoglie info da **WMI/CIM** (CPU, mobo, BIOS, RAM, GPU, monitor, dischi, partizioni, volumi).
- Cattura rete (adattatori, IP, routing, ARP), dispositivi PnP/USB, audio, stampanti.
- Elenca **driver**, **hotfix**, **servizi** e **processi** in esecuzione.
- Se avviato come **Amministratore**, genera anche:
  - `powercfg /energy` (diagnostica energetica)
  - `powercfg /batteryreport` (su notebook)

📄 Output: `PC_REPORT_YYYY-MM-DD_HH-MM-SS.txt` sul **Desktop** dell’utente.

## 🧩 Requisiti
- Windows 10/11
- **PowerShell** (integrato)
- (Facoltativo) Avvio **come Amministratore** per i report Powercfg

## 🚀 Come si usa
1. Scarica `PC_Report.ps1` sul **Desktop**.
2. Apri **Prompt dei comandi (CMD)** come **Amministratore**.
3. Lancia:
   ```bat
   powershell -NoProfile -ExecutionPolicy Bypass -File "%USERPROFILE%\Desktop\PC_Report.ps1"
