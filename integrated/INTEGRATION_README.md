# HDFC Bank — Loan Against Securities (Integrated Project)

## Folder Structure

```
integrated/
├── backend/               ← Spring Boot backend (Java)
├── frontend/              ← Flutter web app (main app)
├── mobile/                ← Flutter mobile app (QR scanner)
├── design_kit/            ← Flutter shared UI components
└── INTEGRATION_README.md
```

---

## How to Run

### Terminal 1 — Backend
```cmd
cd backend
mvnw.cmd spring-boot:run
```
Runs on http://localhost:8080

### Terminal 2 — Frontend (Web)
```cmd
cd frontend
flutter pub get
flutter run -d chrome
```

### Terminal 3 — Mobile (Android Emulator)
```cmd
cd mobile
flutter pub get
flutter run
```

---

## QR Login Flow
1. On the **frontend** click "Click to scan QR and login"
2. A QR code appears on screen
3. Open the **mobile app** and tap the scan button
4. Point the camera at the QR code on screen
5. A popup appears showing login request details
6. Tap **Approve** → web app redirects to dashboard ✅
7. Tap **Decline** → web app shows QR expired/denied

## Mobile Backend URL
Edit `mobile/lib/services/api_service.dart`:
- Android Emulator: `http://10.0.2.2:8080` (default)
- Physical device: `http://YOUR_PC_IP:8080`

## Test Customers
| Phone | DOB | PAN | WhatsApp |
|---|---|---|---|
| 9876543210 | 15/08/1985 | ABCPS1234R | ✅ |
| 9123456780 | 22/03/1990 | PQRPM5678T | ❌ |
| 9988776655 | 10/11/1978 | LMNAP9012K | ❌ |
| 8765432109 | 05/06/1995 | XYZVE3456W | ✅ |
| 7654321098 | 30/01/1982 | GHIKB7890M | ❌ |
