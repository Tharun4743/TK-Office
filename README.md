# TK-Office — Offline Android Office Suite (Flutter)

[![Flutter](https://img.shields.io/badge/Framework-Flutter_%2F_Dart_3.13-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev/)
[![SQLite](https://img.shields.io/badge/Storage-SQLite_(sqflite)-003B57?style=flat-square&logo=sqlite&logoColor=white)](#)

A **Flutter / Dart (`sdk: ^3.13.2`)** personal offline Android office suite built with `provider`, `sqflite`, `file_picker`, and `open_file` (`pubspec.yaml`, `lib/`).

---

## ⚙️ Technical Approach & System Architecture

```mermaid
flowchart LR
    UI["Flutter UI (lib/)"] --> State["Provider State Management"]
    State --> DB["Local SQLite (sqflite)"]
    UI --> Files["file_picker and open_file"]
```

---

## 🔒 License

Governed by [LICENSE.md](LICENSE.md). • [Technical Report](REPORT.pdf)
