# Event-Triggered Exam Forensics Framework

An ethical, invigilator-controlled digital forensics framework designed to support post-event investigation of suspected academic misconduct in computer-based examinations—without continuous surveillance or invasive monitoring.

---

## Overview

This repository contains the core implementation artefacts of an **event-triggered forensic evidence collection framework** developed for higher education examination environments.

Unlike traditional proctoring or surveillance-based systems, this framework activates **only when an invigilator observes a concern**, preserving proportionality, transparency, and procedural fairness. The system focuses on **post-event forensic documentation** rather than real-time behavioral monitoring.

The framework is designed for deployment in **resource-constrained academic environments**, aligning with ethical, legal, and institutional governance requirements.

---

## Key Design Principles

- **Event-triggered activation** (no continuous monitoring)
- **Human-in-the-loop control** (invigilator initiated)
- **Minimal system intrusion**
- **Volatile artefact preservation**
- **Assistive (not autonomous) AI analysis**
- **Ethically defensible evidence handling**

---

## Repository Contents

### 🔹 BadUSB Trigger
**`code.py`**

- Hardware-assisted trigger script (Raspberry Pi Pico W)
- Emulates a standard USB keyboard (BadUSB)
- Launches forensic collection without admin privileges
- Designed for transparent invigilator use

---

### 🔹 Local Evidence Collection
**`evidencecapture.ps1`**

- PowerShell-based forensic collection script
- Captures volatile and contextual artefacts at trigger time:
  - Running process snapshots
  - Clipboard contents
  - Browser context and screenshots
- No persistent installation or system modification

---

### 🔹 Automation & Reporting
**`exam-evidence-workflow.json`**

- n8n workflow for:
  - Evidence ingestion
  - Secure packaging and validation
  - Assistive analysis coordination
  - Report generation and notification
- Designed for deterministic, auditable processing

---

## Ethical Scope & Intended Use

This framework is **not** a surveillance tool.

It is intended **only** for:
- Post-event academic integrity investigations
- Controlled, transparent, invigilator-supervised environments
- Educational and research purposes

It **does not**:
- Perform continuous monitoring
- Assign intent or misconduct
- Automate disciplinary decisions

Final judgment remains with academic staff and institutional policy.

---

## Academic Context

This project was developed as part of an undergraduate thesis exploring ethical alternatives to surveillance-heavy examination security systems.

The framework was evaluated against:
- Continuous online proctoring platforms
- Browser lockdown solutions
- DFIR tooling adapted for academic environments

---

## Author

**Suyash Shrestha**  
Undergraduate Researcher  
Cybersecurity & Digital Forensics  
Softwarica College of IT and E-Commerce  
(Affiliated with Coventry University)

---

## License & Responsible Use

This repository is provided for **academic and educational purposes only**.

Users are responsible for ensuring compliance with:
- Institutional examination policies
- Data protection regulations
- Ethical review and consent requirements

Unauthorized or deceptive use is strictly discouraged.

---


If you reference this work in academic writing, please cite appropriately as an unpublished academic project by the author.

