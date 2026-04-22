# 🛡️ SteelGuard 2.0  
A modern, industrial‑themed safety management app built with **Flutter**, featuring hazard reporting, checklists, shift handovers, and a modular architecture designed for scalability.

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/Platform-Android%20%7C%20iOS-green" />
  <img src="https://img.shields.io/badge/License-MIT-yellow" />
  <img src="https://img.shields.io/badge/Status-Active-brightgreen" />
</p>

---

## 🚀 Features
- 🔐 Login & authentication flow  
- 📝 Shift handover with timestamped entries  
- 📋 Safety checklists  
- 📸 Hazard reporting (camera + gallery)  
- 🎤 Speech‑to‑text support  
- 🌓 Industrial UI theme (black/yellow hazard style)  
- 📱 Works on Android & iOS  
- 📡 Wireless iPhone installation supported  

---

## 📦 Tech Stack
- **Flutter 3.x**
- **Dart**
- **Material 3 UI**
- **Provider / Riverpod (optional)**
- **Xcode (for iOS builds)**

---

# 🛠️ Getting Started

### 1. Clone the repository
```bash
git clone https://github.com/<your-username>/steelguard.git
cd steelguard
```

2. Install dependancies
```bash
flutter pub get
```

3. Run the app (Android or iOS)
```bash
flutter run
```

📱 Running the App on a Physical Device
This guide explains how any user can run the SteelGuard app on their own phone — Android or iOS.

🤖 Android Installation (Simple & Fast)
1. Enable Developer Mode
On your Android device:
Settings → About Phone → Tap “Build Number” 7 times
2. Enable USB Debugging
Settings → Developer Options → USB Debugging
3. Connect your phone
Use a USB cable.
4. Run the app
```bash
flutter devices
flutter run
```
The app will install and launch automatically.


🍏 iOS Installation (Free Apple ID)
Apple allows installing apps on your own iPhone for free, with a 7‑day limit (Apple’s rule).
This method installs a real app icon on your home screen.
---
1. Open the iOS project in Xcode
```bash
open ios/Runner.xcworkspace
```
---
2. Connect your iPhone with a cable (first time only)
• Unlock your iPhone
• Tap Trust This Computer
• Enter your passcode
This step is required for pairing.

---
3. Enable Wireless Debugging
In Xcode:
Open Window → Devices and Simulators
Select your iPhone
Check:
```bash
[✓] Connect via network
```

Wait until a Wi‑Fi icon appears next to your device name
(not a globe icon)
You can now unplug the cable.

---
4. Select your iPhone as the run target
At the top of Xcode, choose:
```bash
<Your iPhone Name> (Wi‑Fi)
```

---
5. Press RUN (▶️)
Xcode will:
• Build the app
• Install it wirelessly
• Place a real app icon on your home screen
You can now open the app normally.

---
⚠️ Free Apple ID Limitation
Apple requires free accounts to reinstall the app every 7 days.
This applies to all personal iOS development.
---
🧪 Running in Release Mode
For better performance:
```bash
flutter run --release
```

Or in Xcode:
• Product → Scheme → Release
• Press Run (▶️)
---
🛠 Troubleshooting (iOS)
iPhone not showing in Xcode?
• Ensure the phone is unlocked
• Ensure both devices are on the same Wi‑Fi
• Reconnect the cable and re‑trust the computer
• In iPhone Settings → General → Reset → Reset Location & Privacy
(forces the trust popup to reappear)
Wireless debugging not working?
• Make sure the device shows a Wi‑Fi icon, not a globe
• Re‑enable “Connect via network”
• Restart Xcode if needed
---
📁 Project Structure
```
lib/
 ├── main.dart
 ├── app.dart
 ├── routes.dart
 ├── screens/
 │    ├── login/
 │    ├── hazards/
 │    ├── checklist/
 │    ├── handover/
 ├── widgets/
 ├── theme/
 └── utils/
 ```

---
🧱 Architecture
• Modular folder structure
• Reusable widgets
• Centralized theme + constants
• Clean separation of UI, logic, and data
---
🛡️ Industrial UI Theme
SteelGuard uses a bold black/yellow hazard‑stripe aesthetic inspired by industrial safety systems.
---
🤝 Contributing
Pull requests are welcome.
For major changes, please open an issue first to discuss what you’d like to change.
---
📄 License
MIT License

