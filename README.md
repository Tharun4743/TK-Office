# 📄 TK Office — Offline Android Office & PDF Suite

**A 100% offline Android office and PDF document productivity suite built with Flutter & Material 3.**

[![Portfolio](https://img.shields.io/badge/Portfolio_%26_Demo-0284c7?style=flat-square&logo=googlechrome&logoColor=white)](https://tharunkumark4743.netlify.app)
[![Flutter](https://img.shields.io/badge/Flutter-Material_3-02569B?style=flat-square&logo=flutter&logoColor=white)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-%5E3.13.2-0175C2?style=flat-square&logo=dart&logoColor=white)](https://dart.dev/)
[![SQLite](https://img.shields.io/badge/Storage-SQLite_(sqflite)-003B57?style=flat-square&logo=sqlite&logoColor=white)](https://www.sqlite.org/)
[![License](https://img.shields.io/badge/License-Proprietary-DC2626?style=flat-square)](LICENSE.md)

---

## 🖼️ Visual Preview

> 📘 Full technical specification and architectural notes are available in [REPORT.pdf](REPORT.pdf) and [DEVELOPMENT.md](DEVELOPMENT.md).

---

## Existing Solutions & Critical Gaps

- **Cloud Dependency & Privacy Exposure**: Most mobile office suites require active internet connectivity, cloud account sign-ins, or server-side document processing for conversions and PDF utilities, exposing sensitive documents to third-party servers.
- **Fragmented Tooling**: Users frequently need separate apps for rich-text editing, spreadsheets with formulas, presentations, PDF annotation/page manipulation, and format conversion.
- **Weak Offline Security & Recovery**: Lightweight local editors often lack OS-level biometric/PIN vaulting for private files and transactional crash recovery for unsaved edits.

---

## Proposed Solution

TK Office consolidates a complete office and PDF productivity suite into a single **100% offline Android application** built with Flutter and Material 3. All document parsing, formula evaluation, slide rendering, PDF annotation/manipulation, bidirectional format conversion, and biometric vaulting execute locally on-device with SQLite-backed recent-file indexing and debounced autosave recovery.

---

## Technical Approach & System Architecture

```mermaid
flowchart TB
    App["TK Office (Flutter + Material 3)"] --> Auth["Biometric & PIN App Lock / Private Vault"]
    App --> Home["Home Dashboard & Local File Manager"]
    App --> Suite["Document Editors"]
    App --> Tools["PDF & Conversion Center"]

    Suite --> Writer["Writer (flutter_quill / DOCX / RTF / TXT)"]
    Suite --> Sheets["Sheets (XLSX / CSV / Custom FormulaEngine)"]
    Suite --> Slides["Slides (Interactive Canvas / PPTX / Presenter)"]

    Tools --> PDF["PDF Viewer, Editor & Page Manager (pdfx / Syncfusion / printing)"]
    Tools --> Convert["Offline Bidirectional Converters & PDF Text Extraction"]

    Home --> State["Provider State Management"]
    Suite --> State
    Tools --> State
    State --> DB["SQLite (sqflite): Recent Files & Crash Recovery"]
    State --> Storage["On-Device Storage & Android SAF (file_picker / open_file)"]
```

- **State & Persistence**: provider coordinates UI state across editors and tools, backed by sqflite for recent-file indexing and debounced autosave recovery snapshots, plus shared_preferences and Android Storage Access Framework (file_picker, open_file).
- **Document & PDF Engines**: flutter_quill + rchive/xml handle Writer .docx/.rtf/.txt workflows; excel, csv, and a custom FormulaEngine power Sheets; pdfx, syncfusion_flutter_pdf, pdf, and printing drive PDF viewing, editing, merging, splitting, compression, encryption, and printing.
- **On-Device Security**: Android MethodChannel biometric/PIN authentication protects the private document vault without external network calls.

---

## Impact

- **Zero-Cloud Privacy**: 100% on-device execution ensures sensitive documents, conversions, and vault files never leave the user's Android device.
- **Unified Mobile Workflow**: Replaces multiple single-purpose apps with integrated Writer, Sheets, Slides, PDF Editor, and Conversion Center modules.
- **Resilient Productivity**: Debounced autosave crash recovery and SQLite indexing prevent data loss during mobile multitasking or unexpected interruptions.

---

## ✨ Key Features

- **Rich Text Writer**: WYSIWYG document editor powered by `flutter_quill` and `dart_quill_delta`, supporting `.docx`, `.rtf`, `.txt`, and vector PDF export without external cloud APIs.
- **Offline Spreadsheets & Formula Engine**: Multi-sheet workbook editor with `.xlsx` and `.csv` import/export plus a custom local `FormulaEngine` (`SUM`, `AVERAGE`, `MIN`, `MAX`, `COUNT`, `COUNTA`, `IF`, `CONCAT`, `LEN`, `UPPER`, `LOWER`, `TRIM`, `ROUND`, `ABS`, cell references, and arithmetic).
- **Presentations & Presenter Mode**: Touch-friendly slide canvas, thumbnail strip, and fullscreen presentation mode with local `.pptx` parsing/export and slide-to-PDF rendering.
- **PDF Viewer, Annotator & Page Utilities**: Fast local PDF viewing (`pdfx`), direct and scanned PDF editing, annotation baking, merge, range-based split, compression, password encryption (`syncfusion_flutter_pdf`), and Android printing (`printing`).
- **Offline Conversion Center**: Bidirectional local conversion pipelines (`DOCX`/`XLSX`/`PPTX`/Images → PDF and `PDF` → `DOCX`/`XLSX`/`TXT`/`PNG`) with offline PDF text extraction (`OcrService`).
- **Biometric Vault & Crash Recovery**: Private document vault protected via Android biometric/PIN authentication (`MethodChannel`), backed by local SQLite (`sqflite`) recent-file indexing and debounced autosave recovery snapshots.

---

## 🛠️ Tech Stack

| Layer | Technologies & Packages |
| :--- | :--- |
| **Framework & UI** | Flutter, Dart (`^3.13.2`), Material 3 (`AppTheme` light/dark modes) |
| **State Management** | `provider` (`^6.1.2`) |
| **Local Persistence** | `sqflite` (`^2.4.1`), `shared_preferences` (`^2.3.5`), `path_provider` (`^2.1.5`), `path` (`^1.9.1`) |
| **Writer & Office XML** | `flutter_quill` (`^11.5.1`), `dart_quill_delta` (`^10.8.3`), `archive` (`^3.6.1`), `xml` (`^6.5.0`) |
| **Spreadsheets** | `excel` (`^4.0.6`), `csv` (`^6.0.0`), Custom `FormulaEngine` |
| **PDF & Imaging** | `pdfx` (`^2.6.0`), `syncfusion_flutter_pdf` (`^33.2.13`), `pdf` (`^3.11.1`), `printing` (`^5.13.3`), `image` (`^4.3.0`) |
| **Device Integration & Security** | `file_picker` (`^12.1.3`), `open_file` (`^3.5.10`), `crypto` (`^3.0.6`), Android Biometric `MethodChannel` |

---

## 👤 Author & Links

<table border="0" itemscope itemtype="https://schema.org/Person">
  <tr>
    <td width="130" align="center" valign="middle">
      <img src="https://github.com/Tharun4743.png" width="105" style="border-radius: 6px;" alt="Tharunkumar K — Full Stack Developer & AI Systems Engineer at V.S.B. Engineering College" title="Tharunkumar K — V.S.B. Engineering College (VSBEC)" itemprop="image" />
    </td>
    <td>
      <h3 itemprop="name">Tharunkumar K</h3>
      <p>
        <b itemprop="jobTitle">Full-Stack Systems Engineer &amp; AI/ML Developer</b> | <b>V.S.B. Engineering College (VSBEC)</b><br/>
        🎓 <b>B.Tech in Information Technology</b> — <b>V.S.B. Engineering College, Karur</b> (Batch 2024–2028)<br/>
        💼 <b>Full-Stack Engineering Intern</b> — <b>Neura Global</b> (Certificate ID: <code>NG/SIP/2026/015</code>) · <b>Software Intern</b> — <b>Infosys Springboard</b><br/>
        🏆 <b>1st Place Winner</b> — <b>Code Thugs 2K26</b> | 🥉 <b>3rd Prize</b> — <b>Neural Minds AI/ML Hackathon</b><br/>
        🇮🇳 <b>National Finalist</b> — <b>Odoo × NMIT 2026 &amp; India Innovates 2026</b> | 🚀 <b>SIH 2025 &amp; 2026 Top 50 Nominee</b>
      </p>
      <p>
        🚀 <b>Flagship Engineering Systems:</b><br/>
        • ⚡ <b>GOAT Code Editor (GOAT-CE)</b> — Real-Time Collaborative Web IDE, WebRTC Voice Mesh &amp; AI &nbsp;<a href="https://github.com/Tharun4743/GOAT-CE"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://goatcode-editor.onrender.com"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        • 🏛️ <b>VSBEC IT Vault (TaskManager)</b> — Institutional Task Governance, Coding Sandbox &amp; LeetCode/GitHub Sync &nbsp;<a href="https://github.com/Tharun4743/taskmanager"><img src="https://img.shields.io/badge/Code-181717?style=flat-square&logo=github&logoColor=white" alt="Code" /></a>&nbsp;<a href="https://taskmanagervsbec.vercel.app/"><img src="https://img.shields.io/badge/Live_Demo-10B981?style=flat-square&logo=vercel&logoColor=white" alt="Live Demo" /></a><br/>
        <a href="https://tharunkumark4743.netlify.app/"><img src="https://img.shields.io/badge/Portfolio-0284c7?style=flat-square&logo=googlechrome&logoColor=white" alt="Portfolio" /></a>&nbsp;
        <a href="https://github.com/Tharun4743"><img src="https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white" alt="GitHub" /></a>&nbsp;
        <a href="https://www.linkedin.com/in/tharunkumark4743"><img src="https://img.shields.io/badge/LinkedIn-0A66C2?style=flat-square&logo=linkedin&logoColor=white" alt="LinkedIn" /></a>&nbsp;
        <a href="https://leetcode.com/u/Tharunkumar__K/"><img src="https://img.shields.io/badge/LeetCode-FFA116?style=flat-square&logo=leetcode&logoColor=white" alt="LeetCode" /></a>&nbsp;
        <a href="mailto:tharunkumark42007@gmail.com"><img src="https://img.shields.io/badge/Email-EA4335?style=flat-square&logo=gmail&logoColor=white" alt="Email" /></a>
      </p>
    </td>
  </tr>
</table>

---

## 🔒 License

This repository is governed by a Proprietary and Strictly Restricted Software License. All rights reserved — see [LICENSE.md](LICENSE.md) for complete terms.

<!--
SEO & Recruiter Metadata:
Project: TK-Office (TK Office — Offline Android Office & PDF Productivity Suite)
Author: Tharunkumar K (Tharun4743) | B.Tech IT, V.S.B. Engineering College (VSBEC), Karur
Keywords: Flutter, Dart, Material 3, Android, Offline Office Suite, PDF Editor, PDF Annotator, DOCX, XLSX, PPTX, SQLite, sqflite, Provider, flutter_quill, Syncfusion PDF, Biometric Vault, Mobile Productivity App
Portfolio: https://tharunkumark4743.netlify.app
-->
