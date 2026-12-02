# VH Engineering — Workshop, Accounts & Billing System

A lightweight, offline-first Windows desktop & LAN mobile-ready management system built for **VH Engineering**.

## Features

- **Jobs & Pricing**: Track engineering jobs, customer details, job status (`Pending`, `In Progress`, `Completed`), job prices, advance/partial payments, and remaining balances.
- **Money Received (Income)**: Record payments (Cash, Bank Transfer, Cheque, Card) linked to jobs or as general receipts.
- **Company Expenses**: Categorized expense tracking (`Materials & Parts`, `Labor / Salaries`, `Electricity & Utilities`, `Transport & Fuel`, `Equipment & Tools`, `Other`).
- **Home Deposit**: Track personal/home cash drawings separately from company expenses and see remaining company cash balance.
- **Quotations & Invoices**: Create multi-item Quotations and Invoices with discounts and advance payments, convert Quotations directly into Invoices or Jobs, and export clean A4 PDFs.
- **Monthly PDF Report**: Generate a 1-click A4 Monthly Financial Statement (saved in `Reports/` and downloaded as `.pdf`), or print directly.
- **Single-Language Switch**: Switch cleanly between **English** and **සිංහල** (100% single-language UI and PDF formats).
- **Mobile Wi-Fi Access**: Update and view records from your mobile phone on the same Wi-Fi network (`Connect Mobile` in the sidebar) with automatic syncing.
- **Local File Storage & Backup**: Data is saved locally in `data/vh-data.json` with `.json` Backup/Restore and `.csv` export.

## How to Run (Windows)

1. Double-click **`VH Engineering.exe`** (or **`Open VH Engineering.bat`**).
2. Optionally run **`Create Desktop Shortcut.bat`** to place an icon on your Windows Desktop.

## How to Connect from Mobile Phone

1. Open **`VH Engineering.exe`** on your PC.
2. Click **Connect Mobile** in the bottom-left sidebar.
3. Connect your phone to the same Wi-Fi network and open the displayed `http://<PC-IP>:8095/` URL in Chrome or Safari.

## Build from Source

No Node.js or external SDKs required — uses the built-in Windows `.NET Framework` C# compiler:

```bat
build.bat
```

## Project Structure

- `index.html` — Application layout and modals
- `styles.css` — Responsive UI and A4 `@media print` styles
- `app.js` — Client logic, state sync, bilingual dictionary, CSV/PDF triggers
- `AppHost.cs` — Native Windows C# desktop host, LAN HTTP server, disk persistence, and headless PDF exporter
- `app.ico` — Application icon
- `build.bat` — Compiles `AppHost.cs` into `VH Engineering.exe`
- `Open VH Engineering.bat` / `Create Desktop Shortcut.bat` — Windows launcher & shortcut helpers
