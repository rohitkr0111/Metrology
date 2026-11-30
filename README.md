---
title: National Legal Metrology AI Enforcement Gateway
emoji: ⚖️
colorFrom: blue
colorTo: indigo
sdk: streamlit
sdk_version: 1.40.0
app_file: app.py
pinned: false
license: apache-2.0
short_description: Legal Metrology PCR 2011 Statutory Compliance AI Engine
---

# National Legal Metrology AI Enforcement Gateway
### College Major Project | Smart India Hackathon 2026 — Problem Statement #26034
> **"Software System to check compliance of Packaged Commodities under Legal Metrology (Packaged Commodities) Rules, 2011 by scanning products, images and labels."**  
> **Author & Lead Developer:** **Rohit Kumar**  
> **Project Type:** College Major Project (Final Year Engineering)  
> *Domain: Computer Vision, OCR, Legal Metrology, Deterministic Compliance Automation & Forensic Evidence Systems.*  
> *Developed for Department of Consumer Affairs (DoCA), Ministry of Consumer Affairs, Food & Public Distribution, Government of India.*

---

## 📑 Table of Contents
1. [Executive Summary](#-executive-summary)
2. [Statutory & Legal Framework](#-statutory--legal-framework)
3. [Key Architectural Highlights](#-key-architectural-highlights)
4. [System Architecture & Dataflow](#-system-architecture--dataflow)
5. [In-Depth Working Mechanism](#-in-depth-working-mechanism-how-it-works)
   - [Step 1: Image Ingestion & Memory Buffer Pre-processing](#step-1-image-ingestion--memory-buffer-pre-processing)
   - [Step 2: Dual-Engine Multi-Orientation OCR Pipeline](#step-2-dual-engine-multi-orientation-ocr-pipeline)
   - [Step 3: Symbolic Decoupling & Spacing Normalization](#step-3-symbolic-decoupling--spacing-normalization)
   - [Step 4: Regulatory Computer Vision Symbol Detection](#step-4-regulatory-computer-vision-symbol-detection)
   - [Step 5: 10-Point Deterministic Statutory Rules Engine](#step-5-10-point-deterministic-statutory-rules-engine)
   - [Step 6: Mathematical Consistency & Exemption Handling](#step-6-mathematical-consistency--exemption-handling)
   - [Step 7: Table II Minimum Numeral Height Verification](#step-7-table-ii-minimum-numeral-height-verification)
   - [Step 8: 4-Tier Verdict Classification & Error Attribution](#step-8-4-tier-verdict-classification--error-attribution)
   - [Step 9: Section 63 BSA 2023 / Section 65B IEA Forensic PDF Report](#step-9-section-63-bsa-2023--section-65b-iea-forensic-pdf-report)
   - [Step 10: 12-Language Multilingual Localization](#step-10-12-language-multilingual-localization)
   - [Step 11: Conversational AI Metrology Legal Advisor](#step-11-conversational-ai-metrology-legal-advisor)
   - [Step 12: Statutory Notice Dispatch & Redressal Routing](#step-12-statutory-notice-dispatch--redressal-routing)
6. [Statutory Rules & Penalties Matrix (PCR 2011)](#-statutory-rules--penalties-matrix-pcr-2011)
7. [Technology Stack](#-technology-stack)
8. [Project Structure](#-project-structure)
9. [Database Schema & Architecture](#-database-schema--architecture)
10. [REST API Documentation & Endpoints](#-rest-api-documentation--endpoints)
11. [Quick Start & Installation Guide](#-quick-start--installation-guide)
12. [Live Demonstration Presets (Judge Walkthrough)](#-live-demonstration-presets-judge-walkthrough)
13. [Deployment Options (Docker, Cloud, Streamlit, Vercel)](#-deployment-options)
14. [National Consumer Escalation Channels](#-national-consumer-escalation-channels)
15. [Author & Contributions](#-author--contributions)

---

## 🏛️ Executive Summary

Under the **Legal Metrology Act, 2009** and the **Legal Metrology (Packaged Commodities) Rules, 2011 (PCR 2011)**, every pre-packaged commodity manufactured, packed, imported, or offered for retail sale in India must bear tamper-proof, legible statutory declarations on its Principal Display Panel (PDP). 

Non-compliances—such as omitting tax inclusive notices (`inclusive of all taxes`), using unlawful non-SI units (`gm` or `ltr` instead of standard metric `g` or `l`), missing Unit Sale Price (USP), omitting the Country of Origin on imported/electronic products, obscuring manufacturer postal details, or charging above printed Maximum Retail Price (MRP)—are punishable offenses under **Section 36** and **Section 29** of the Legal Metrology Act, 2009. Repeat offenses carry substantial financial penalties and custodial sentences.

The **National Legal Metrology AI Enforcement Gateway** is an automated, production-grade statutory verification platform engineered for:
1. **Enforcement Officers & Weight & Measure Inspectors**: For instant field audits, digital evidence preservation, Table II numeral height verification, and generating court-admissible forensic certificates.
2. **Indian Citizens & Consumers**: For verifying everyday retail packaged products, detecting hidden overcharging or non-compliant packaging, and seamlessly dispatching verified complaints to national consumer grievance channels.

---

## ⚖️ Statutory & Legal Framework

The engine implements full legal logic based on primary Indian metrology statutes:

* **The Legal Metrology Act, 2009 (Act No. 1 of 2010)**:
  - **Section 11**: Prohibition of quotation, declaration, or publication in non-standard units (mandatory metric SI system).
  - **Section 29**: Penalty for quoting non-standard units or measures (fines up to ₹10,000).
  - **Section 36(1)**: Penalty for manufacturing, packing, selling, distributing, or delivering non-conforming pre-packaged commodities (fines up to ₹25,000 for 1st offense, ₹50,000 for 2nd offense, and up to ₹1,00,000 or imprisonment up to 1 year for subsequent offenses).
  - **Section 36(3)**: Prohibition on selling pre-packaged goods at prices higher than the printed MRP (including cooling charges, service add-ons, or dual pricing).
* **Legal Metrology (Packaged Commodities) Rules, 2011 (PCR 2011)**:
  - **Rule 6(1)(a)**: Name and complete address of the manufacturer/packer/importer.
  - **Rule 6(1)(c)**: Net quantity declaration in standard SI units (`g`, `kg`, `ml`, `l`, `m`, `cm`, `number/unit`).
  - **Rule 6(1)(d)**: Month and year of manufacture, packing, or import.
  - **Rule 6(1)(e)**: Retail sale price declared as Maximum Retail Price (MRP) in Indian Rupees (₹) with mandatory phrase `"inclusive of all taxes"`.
  - **Rule 6(1)(m)**: Mandatory Country of Origin declaration for imported goods and electronics.
  - **Rule 6(1)(n)**: Contact information for consumer grievance redressal (name/designation, address, telephone/toll-free number, and email).
  - **Rule 6(11)**: Unit Sale Price (USP) mandatory declaration for commodities sold by weight, measure, or number.
  - **Rule 6(11) Second Proviso**: Statutory exemption from separate USP declaration where the packaged commodity is sold in standard packages of exactly `1 kg`, `1 litre`, `1 metre`, or `1 number`.
  - **Rule 26**: Exemptions on small packages (commodities having net quantity of 10 g / 10 ml or less).
  - **Rule 7, Table II**: Mandatory minimum font height for numerals and letters depending on the Principal Display Panel (PDP) surface area.
* **Bharatiya Sakshya Adhiniyam, 2023 (BSA 2023) / Indian Evidence Act, 1872 (IEA 1872)**:
  - **Section 63 of BSA 2023** (formerly **Section 65B of IEA 1872**): Cryptographic SHA-256 validation, server node identification, and electronic record certification for judicial evidentiary admissibility.

---

## ⚡ Key Architectural Highlights

* **100% Deterministic Rule Engine (Zero LLM Hallucinations)**:
  All compliance checks are executed via deterministic, state-machine verification functions. AI is strictly restricted to text recognition, orientation decoding, and visual symbol detection. No generative language model is permitted to infer or decide compliance outcomes.
* **Dual-Engine High-Speed OCR Pipeline**:
  - Primary: **PaddleOCR (PP-OCRv4)** equipped with text angle and direction classification (`use_angle_cls=True`) for curved, vertical, or tilted labels.
  - Fallback: **EasyOCR** with CPU offline model weight caching (`models/`) and automated 0° and 90° CCW multi-orientation scoring.
* **In-Memory RAM Decoding**:
  Direct processing via `cv2.imdecode` and byte streams avoids disk thrashing, eliminates file locking issues, and maximizes throughput.
* **Aspect-Preserving Downscaling**:
  Automatic dynamic downscaling capping maximum image dimensions at 1200 px to prevent CPU and RAM spikes during heavy OCR batch passes.
* **Dot-Matrix Inkjet Decoupling & Normalization**:
  Custom regex and spacing normalizers isolate dot-matrix inkjet templates (`##` for MRP, `@@` for Net Qty, `@` for Dates, `Δ` / `^` for USP) and composite net weights (`105g + 50g EXTRA`).
* **Computer Vision Regulatory Symbol Detector**:
  OpenCV HSV color space masking and contour geometry ratio analysis detects:
  - Vegetarian Green Circle inside Square (FSSAI mandate).
  - Non-Vegetarian Brown Triangle inside Square.
  - Plastic EPR Recycling Mobius loops & resin codes (PETE 1, HDPE 2, PP 5).
  - 14-Digit FSSAI License Number and Food Safety Stamp.
  - BIS / ISI Certification Marks for Electronics & Appliances.
* **Court-Admissible Section 63 BSA 2023 / 65B Forensic Dossier**:
  Instant automated generation of a signed electronic audit report complete with SHA-256 cryptographic digest, officer audit case ID (`DoCA-LM-2026-XXXX`), rule evaluation breakdown, and legal penalty sections.
* **12-Language Localization**:
  Complete interface and statutory rule explanations rendered dynamically across **English, Hindi, Telugu, Tamil, Kannada, Malayalam, Marathi, Gujarati, Bengali, Punjabi, Odia, and Urdu**.
* **Dual Application Fronts**:
  - **Streamlit Cloud Platform** (`app.py` / `streamlit_app.py`): Zero-configuration, single-command launch with instant interactive tabs.
  - **Decoupled Modern Web Architecture** (`backend/main.py` + `FRONTEND/`): High-speed FastAPI REST API + Vanilla JS SPA featuring 3D canvas physics, multi-origin network probing, live camera capture, and interactive bounding boxes.

---

## 🏗️ System Architecture & Dataflow

```mermaid
flowchart TD
    subgraph ClientLayer["🖥️ Presentation & Client Tier"]
        UI_SPA["Vanilla JS SPA (Port 8080)<br/>• 3D Packaging Canvas<br/>• Multi-Origin Probing<br/>• 12-Language Engine<br/>• Live Camera Capture"]
        UI_ST["Streamlit App (Port 7860/8501)<br/>• Interactive Preset Bar<br/>• Bounding Box Canvas<br/>• Forensic PDF Preview"]
    end

    subgraph GatewayLayer["⚡ FastAPI & Processing Gateway (Port 8000)"]
        API_SCAN["/api/scan (Multipart Upload)"]
        API_RULES["/api/rules (Statutory Seed)"]
        API_HEALTH["/api/health (Node Diagnostics)"]
        API_ADVISOR["/api/advisor/chat (Legal QA)"]
        API_DISPATCH["/api/complaints/dispatch"]
    end

    subgraph PipelineLayer["⚙️ In-Memory Inspection Pipeline"]
        PRE["Image Ingestion & Resize<br/>(cv2.imdecode, max 1200px)"]
        OCR["Dual OCR Pipeline<br/>• PaddleOCR (PP-OCRv4)<br/>• EasyOCR (0° & 90° passes)"]
        CV_SYM["Symbol Detector (HSV + Contours)<br/>• Veg / Non-Veg<br/>• FSSAI Stamp<br/>• Recycling EPR Loop<br/>• BIS/ISI Mark"]
        NORM["Symbolic & Spacing Normalization<br/>(Inkjet dots, composite units)"]
    end

    subgraph EngineLayer["⚖️ 10-Point Deterministic Compliance Engine"]
        R1["Rule 6(1)(e): MRP & 'inclusive of all taxes'"]
        R2["Rule 6(1)(c): Net Qty in Strict SI Units"]
        R3["Rule 6(1)(d): Month & Year of Mfg/Packing"]
        R4["Rule 6(1)(a): Manufacturer Identity & Address"]
        R5["Rule 6(1)(n): Consumer Care Cell & Contact"]
        R6["Rule 6(11): Unit Sale Price (USP)"]
        R7["Rule 6(11) Proviso 2 & Rule 26: Exemptions"]
        R8["Rule 6(1)(m): Mandatory Country of Origin"]
        R9["Rule 7 Table II: Min Numeral Height"]
        R10["Category Mandates (Food/Drinks/Soap/Electronics)"]
    end

    subgraph OutputLayer["📄 Forensic & Persistence Tier"]
        DB[("SQLite WAL Database<br/>• inspections.db<br/>• Statutory Rules<br/>• Table II Thresholds")]
        PDF["ReportLab Forensic Generator<br/>• Section 63 BSA 2023 Certified<br/>• SHA-256 Cryptographic Hash<br/>• Case ID DoCA-LM-2026-XXXX"]
        NCH["National Consumer Channels<br/>(NCH 1915 / INGRAM Redressal)"]
    end

    UI_SPA --> API_SCAN
    UI_SPA --> API_RULES
    UI_SPA --> API_ADVISOR
    UI_ST --> GatewayLayer

    API_SCAN --> PRE
    PRE --> OCR
    PRE --> CV_SYM
    OCR --> NORM
    NORM --> EngineLayer
    CV_SYM --> EngineLayer

    EngineLayer --> DB
    EngineLayer --> PDF
    API_DISPATCH --> NCH
    PDF --> UI_SPA
    PDF --> UI_ST
```

### End-to-End Sequence Diagram

```mermaid
sequenceDiagram
    autonumber
    actor User as Citizen / Enforcement Officer
    participant UI as Frontend Interface (SPA / Streamlit)
    participant API as FastAPI Backend Gateway
    participant OCR as OCR & Symbol Vision Pipeline
    participant Rules as Deterministic Compliance Engine
    participant DB as SQLite WAL Storage
    participant PDF as Forensic PDF ReportLab Engine

    User->>UI: Select Packaging Image or Preset
    UI->>API: POST /api/scan (Image, Category, Area)
    API->>OCR: In-memory buffer decode & run dual OCR passes
    OCR->>OCR: HSV Color segmentation & symbol contour search
    OCR-->>API: Extracted lines, Bounding Boxes, Detected Symbols
    API->>Rules: Evaluate 10 Statutory Rules (PCR 2011)
    Rules->>Rules: Check SI units, MRP, Taxes, Mfg Date, Address, USP
    Rules->>Rules: Apply Rule 6(11) Proviso 2 & Rule 26 Exemptions
    Rules->>Rules: Validate Table II Min Numeral Height vs PDP area
    Rules-->>API: Compliance Verdict (PASS / FAIL / REVIEW / EXEMPT)
    API->>API: Compute Image SHA-256 Digest
    API->>PDF: Generate Section 63 BSA 2023 / 65B PDF Dossier
    PDF-->>API: Return certified audit PDF file path
    API->>DB: Store inspection record (Case ID, SHA-256, Status)
    API-->>UI: Return full inspection JSON payload
    UI->>User: Display color-coded verdict, bounding boxes, and PDF download
```

---

## 🔍 In-Depth Working Mechanism (How It Works)

The inspection lifecycle proceeds through 12 deterministic stages:

### Step 1: Image Ingestion & Memory Buffer Pre-processing
* The image is uploaded as a multipart stream or selected from pre-rendered benchmark presets.
* The image is converted into an in-memory byte buffer via `cv2.imdecode(np.frombuffer(raw_bytes, np.uint8), cv2.IMREAD_COLOR)`.
* Disk locking is completely avoided. If the package dimensions exceed 1200 px on any edge, the system computes the aspect-ratio scale factor and resizes the image (`cv2.INTER_AREA`). This prevents memory overflow on low-resource inspection hardware while preserving critical sub-millimeter font details.

### Step 2: Dual-Engine Multi-Orientation OCR Pipeline
* Packaging labels are frequently photographed sideways, upside down, or along curved cylindrical surfaces (e.g., cold drinks, spice jars).
* The engine first attempts **PaddleOCR (PP-OCRv4)** with `use_angle_cls=True` to automatically rectify rotated orientation lines.
* If PaddleOCR weights are unavailable, the system invokes **EasyOCR** with a dynamic dual-pass orientation pipeline:
  1. **Pass 1 (0° Native)**: Reads text along the standard Cartesian orientation.
  2. **Pass 2 (90° Counter-Clockwise)**: If Pass 1 scores low keyword relevance or confidence, the image matrix is rotated 90° (`cv2.ROTATE_90_COUNTERCLOCKWISE`).
* A scoring heuristic awards points for critical metrological keywords (`MRP`, `NET`, `EXP`, `MFG`, `BATCH`, `PKD`, `LIC`, `CARE`, `PRICE`). The orientation with the highest metrological density is automatically selected.

### Step 3: Symbolic Decoupling & Spacing Normalization
* Dot-matrix inkjet printers used in packaging lines print special formatting artifacts. The system decouples these templates:
  - `##` indicates MRP print line.
  - `@@` indicates Net Quantity print line.
  - `@` indicates Packaging/Manufacturing Date.
  - `Δ` or `^` indicates Unit Sale Price (USP).
* Spacing normalizers resolve spacing collapses (e.g., `155g` vs `155 g`, `Rs.55.00` vs `Rs. 55.00`) and composite net weights (`105g + 50g EXTRA`), enabling clean regex extraction.

### Step 4: Regulatory Computer Vision Symbol Detection
The engine evaluates visual compliance using computer vision segmentation:
* **Vegetarian Symbol (FSSAI mandatory)**:
  - Converts the image into HSV space.
  - Isolates green color masks (`H: 35-85, S: 70-255, V: 50-255`).
  - Finds contours and checks geometry: verifies whether an inner solid circular contour is concentric inside an outer square bounding box (aspect ratio ~1.0, area ratio ~0.25 to 0.70).
* **Non-Vegetarian Symbol**:
  - Isolates brown/maroon color masks (`H: 10-25, S: 100-255, V: 50-180`).
  - Identifies triangular contours enclosed within a square boundary.
* **Plastic Waste Management EPR Recycling Mark**:
  - Scans for triangular Mobius loop contours and regex matches for resin identification codes (PETE 1, HDPE 2, PVC 3, LDPE 4, PP 5, PS 6, OTHER 7).
* **FSSAI Stamp**:
  - Uses structural template matching and 14-digit statutory license regex (`[0-9]{14}`).
* **BIS / ISI Mark**:
  - Searches for Indian Standards Institute logo and standard license registration numbers (`CM/L-[0-9]{7}`).

### Step 5: 10-Point Deterministic Statutory Rules Engine
The extracted lines are evaluated against 10 statutory PCR 2011 functions:

1. **Maximum Retail Price (MRP) [Rule 6(1)(e)]**:
   - Searches for currency indicators (`₹`, `Rs.`, `INR`).
   - Strictly enforces the mandatory statutory phrase `"inclusive of all taxes"` or `"incl. of all taxes"`.
   - Flags missing tax declarations (`MRP_NO_TAX_DECLARATION`).
   - Flags dual pricing and smudged sticky price labels under Section 36(3).
2. **Net Quantity & Metric SI Units [Rule 6(1)(c) & Section 11]**:
   - Validates that quantity declarations utilize strict SI units: `g`, `kg`, `ml`, `l`, `m`, `cm`, `number`.
   - **Strict Metric Enforcement**: Flags non-standard, obsolete, or colloquial abbreviations such as `gm`, `gms`, `grm`, `ltr`, `ltrs` as illegal non-SI units under Section 11 & Section 29 (`NON_SI_UNIT_GM`, `NON_SI_UNIT_LTR`).
   - Parses the numeric quantity into standardized grams or milliliters for mathematical verification.
3. **Month & Year of Manufacture/Packing [Rule 6(1)(d)]**:
   - Identifies keywords `Mfg Date`, `Packed On`, `PKD`, `Date of Packing`, `Best Before`, `Use By`.
   - Matches valid date formats: `MM/YYYY`, `MM/YY`, `MMM YYYY`, or `DD/MM/YYYY`.
4. **Manufacturer / Packer / Importer Identity [Rule 6(1)(a)]**:
   - Matches legal corporate entities (`Mfg by`, `Packed by`, `Marketed by`, `Imported by`, `Private Limited`, `Pvt Ltd`, `Ltd`).
5. **Complete Geographical Postal Address [Rule 6(1)(a)]**:
   - Requires full geographical location, state/city, and a valid 6-digit Indian Postal Identification Number (PIN code: `[1-9][0-9]{5}`).
6. **Consumer Care & Grievance Contact [Rule 6(1)(n)]**:
   - Scans for consumer redressal channels: toll-free helpline (`1800-xxx-xxxx` or `1915`), telephone numbers, official email addresses (`care@`, `feedback@`), or postal grievance addresses.
7. **Unit Sale Price (USP) [Rule 6(11)]**:
   - Mandates declaration of price per unit:
     * Packages < 1 kg: declared in `₹/g` or `₹/100g`.
     * Packages < 1 litre: declared in `₹/ml` or `₹/100ml`.
     * Packages > 1 kg / 1 L: declared in `₹/kg` or `₹/l`.
   - Verifies mathematical consistency between printed USP and computed `MRP / Net Quantity`.
8. **Statutory Exemption Handling [Rule 6(11) Second Proviso & Rule 26]**:
   - Automatically determines statutory exemptions:
     * If package Net Qty is exactly `1 kg`, `1 litre`, `1 metre`, or `1 unit`, a separate USP is not mandatory since MRP equals USP. Verdict is set to **`EXEMPT`**.
     * If Net Qty is `≤ 10 g` or `≤ 10 ml`, package qualifies for small package exemption under Rule 26.
9. **Mandatory Country of Origin [Rule 6(1)(m)]**:
   - Mandatory for all electronics and imported commodities (`Made in India`, `Country of Origin: India`). Domestic food products are statutorily exempt.
10. **Category-Specific Statutory Mandates**:
    - **FOOD**: Mandatory Vegetarian/Non-Vegetarian symbol and 14-digit FSSAI registration.
    - **DRINKS**: Serving volume, best before/expiry date.
    - **SOAP**: Mandatory Total Fatty Matter (TFM) percentage and Grade (Grade 1: ≥ 76%, Grade 2: ≥ 70%, Grade 3: ≥ 60%), and manufacturing license (M-Lic).
    - **COSMETICS**: Batch number, complete ingredients, use-before date.
    - **ELECTRONICS**: BIS/ISI mark, rated voltage/power, Country of Origin.

### Step 6: Mathematical Consistency & Exemption Handling
* The engine checks numerical alignment:
  $$\text{Expected USP} = \frac{\text{Parsed MRP}}{\text{Parsed Net Quantity (in standard units)}}$$
* If the printed USP differs from the computed value by more than allowable rounding tolerance (5%), it flags a mathematical discrepancy under Rule 6(11).

### Step 7: Table II Minimum Numeral Height Verification
* Under **Rule 7, Table II of PCR 2011**, numerals and letters for net quantity and MRP must meet minimum physical font heights based on the packaging Principal Display Panel (PDP) area:

$$\text{Estimated Numeral Height (mm)} = \left(\frac{\text{BBox Height (px)}}{\text{Image Height (px)}}\right) \times \sqrt{\text{Package Area (cm)}^2 \times 100}$$

| PDP Area ($A$ in $\text{cm}^2$) | Minimum Font Height (Normal) | Blown / Formed / Perforated |
| :--- | :--- | :--- |
| $A \leq 50$ | **1.0 mm** | 1.5 mm |
| $50 < A \leq 100$ | **1.5 mm** | 2.0 mm |
| $100 < A \leq 500$ | **2.5 mm** | 4.0 mm |
| $500 < A \leq 2500$ | **4.0 mm** | 6.0 mm |
| $A > 2500$ | **6.0 mm** | 6.0 mm |

### Step 8: 4-Tier Verdict Classification & Error Attribution
* **`PASS`**: All statutory declarations verified and fully compliant.
* **`FAIL`**: One or more statutory violations detected. Each failure is mapped to an exact violation code (e.g., `NON_SI_UNIT_GM`, `MRP_NO_TAX_DECLARATION`), rule reference, and penal section.
* **`REVIEW REQUIRED`**: Declarations are partially obscured or detected with low OCR confidence, alerting the officer to perform a manual review.
* **`EXEMPT`**: Applicable statutory exemption verified (e.g., Rule 6(11) Second Proviso for 1 kg packs).

### Step 9: Section 63 BSA 2023 / Section 65B IEA Forensic PDF Report
* Using ReportLab, the system compiles a multi-page legal evidence report.
* Computes the **SHA-256 cryptographic digest** of the raw uploaded image:
  $$\text{Digest} = \text{SHA256}(\text{Raw Packaging Bytes})$$
* Embeds the Audit Case ID (`DoCA-LM-2026-XXXX`), inspector credentials, timestamp, state jurisdiction, rule evaluation table, and digital evidence certification clause.

### Step 10: 12-Language Multilingual Localization
* The client layer dynamically renders the audit cards, error messages, and statutory rules modal across 12 scheduled Indian languages:
  English, Hindi (हिन्दी), Telugu (తెలుగు), Tamil (தமிழ்), Kannada (ಕನ್ನಡ), Malayalam (മലയാളം), Marathi (मराठी), Gujarati (ગુજરાતી), Bengali (বাংলা), Punjabi (ਪੰਜਾਬੀ), Odia (ଓଡ଼ିଆ), and Urdu (اردو).

### Step 11: Conversational AI Metrology Legal Advisor
* Built-in multi-turn assistant answering real-world consumer scenarios:
  - Dual pricing and chilling charges at movie theatres, airports, or railway stations.
  - Sticky price labels pasted over printed MRP.
  - How Rule 6(11) Unit Sale Price protects consumers from shrinkflation.
  - Direct routing to the National Consumer Helpline (1915).

### Step 12: Statutory Notice Dispatch & Redressal Routing
* Enables enforcement officers to generate a formal violation dispatch notice to non-compliant packers/manufacturers.
* Citizens can forward non-compliant evidence directly to the **Department of Consumer Affairs INGRAM portal**.

---

## 📜 Statutory Rules & Penalties Matrix (PCR 2011)

| Statutory Rule | Parameter Checked | Mandatory Condition / Legal Threshold | Error Code | Penal Clause |
| :--- | :--- | :--- | :--- | :--- |
| **Rule 6(1)(e)** | Maximum Retail Price | Must state currency (₹) & `"inclusive of all taxes"` | `MRP_NO_TAX_DECLARATION` | Section 36(1) & 36(3) (Fine up to ₹25,000) |
| **Rule 6(1)(c)** | Net Quantity & Metric Units | Strict metric SI units (`g`, `kg`, `ml`, `l`). Rejects `gm`, `ltr` | `NON_SI_UNIT_GM` / `NON_SI_UNIT_LTR` | Section 11 & Section 29 (Non-standard units penalty) |
| **Rule 6(1)(d)** | Date of Mfg / Packing | Month & Year of packing/mfg (`MM/YYYY` or Best Before) | `MFG_DATE_MISSING` | Section 36(1), Legal Metrology Act |
| **Rule 6(1)(a)** | Manufacturer / Packer | Corporate identity declared on Principal Display Panel | `MANUFACTURER_MISSING` | Section 36(1), Legal Metrology Act |
| **Rule 6(1)(a)** | Geographical Address | Complete address including state and 6-digit PIN code | `MANUFACTURER_ADDRESS_MISSING` | Section 36(1), Legal Metrology Act |
| **Rule 6(1)(n)** | Consumer Grievance Care | Toll-free telephone, email, or care executive details | `CONSUMER_CARE_MISSING` | Section 36(1), Legal Metrology Act |
| **Rule 6(11)** | Unit Sale Price (USP) | Mandatory ₹/g or ₹/ml (<1kg/<1L) or ₹/kg (>1kg) | `USP_NOT_DECLARED` | Section 36(1), Legal Metrology Act |
| **Rule 6(11) Proviso 2**| 1 kg / 1 L Exemption | Separate USP not required for 1 kg, 1 L, 1 m, or 1 item | `EXEMPT` | Statutorily Exempt |
| **Rule 26** | Small Pack Exemption | Exemption on packs $\leq 10\text{g}$ or $\leq 10\text{ml}$ | `EXEMPT` | Statutorily Exempt |
| **Rule 6(1)(m)** | Country of Origin | Mandatory for Electronics & Imported goods | `COUNTRY_OF_ORIGIN_MISSING` | Section 36(1), Legal Metrology Act |
| **Rule 7, Table II** | Min Numeral Height | Proportional to Principal Display Panel (1.0 mm to 6.0 mm) | `FONT_HEIGHT_SUB_STATUTORY` | Section 36(1), Legal Metrology Act |
| **Section 63 BSA 2023**| Forensic Admissibility | SHA-256 cryptographic image hash embedded in report | Electronic Evidence Record | Certified under Section 63 BSA / 65B IEA |

---

## 🛠️ Technology Stack

| Component | Technology | Role & Capabilities |
| :--- | :--- | :--- |
| **Streamlit Interface** | Streamlit 1.40.0+ | Interactive web interface, live demo presets, visual bounding boxes, PDF preview |
| **Single-Page App** | HTML5, CSS3, Vanilla JS | 3D canvas packaging physics, responsive UI, multi-origin network probing, 12 languages |
| **Backend REST API** | FastAPI 0.110.0+, Uvicorn | Asynchronous REST gateway, static mounting, CORS middleware, multipart uploads |
| **Database & ORM** | SQLite + SQLAlchemy 2.0+ | Write-Ahead Logging (WAL) mode, thread-safe connection pool, automated PCR rule seeding |
| **OCR Engines** | PaddleOCR (PP-OCRv4) & EasyOCR | In-memory RAM buffer decoding, text angle classification, dual-pass rotation fallback |
| **Computer Vision** | OpenCV 4.9+ & Pillow | HSV color segmentation, contour hierarchy, aspect ratio checks, geometric symbol detector |
| **Forensic PDF** | ReportLab 4.1+ | Legal PDF audit dossier generation, SHA-256 evidence digest, Section 63 BSA certification |
| **Containerization** | Docker (python:3.10-slim) | Pre-packaged deployment for cloud runtimes and Hugging Face Spaces |

---

## 📂 Project Structure

```
Metrology--main/
│
├── app.py                           # Streamlit unified application (interactive portal & cloud runner)
├── streamlit_app.py                 # Streamlit entrypoint mirror for hosting compatibility
├── Dockerfile                       # Multi-stage container definition (port 7860)
├── requirements.txt                 # Root dependencies (Streamlit, FastAPI, PyTorch, OpenCV, EasyOCR)
├── packages.txt                     # Linux system dependencies (libgl1, libglib2.0-0, libsm6, libxext6)
├── vercel.json                      # Vercel configuration for static frontend hosting
├── inspections.db                   # SQLite database (WAL mode, seeded with PCR 2011 rules)
│
├── backend/                         # Core Backend Engine & API Service
│   ├── main.py                      # FastAPI gateway, OCR pipeline, 10 deterministic checks, PDF generator
│   ├── database.py                  # SQLAlchemy models (InspectionRecord, ComplianceRule, FontHeightThreshold)
│   ├── render_presets.py            # Synthetic high-resolution label generation script
│   ├── requirements.txt             # Backend-specific Python dependencies
│   ├── test_compliance_engine.py    # Automated unit and integration test suite
│   ├── test_presets_scan.py         # Test script executing live scans across presets
│   ├── test_case39.py               # Targeted test script for edge-case packaging declarations
│   ├── test_yippee.py               # FMCG real-world packaging test script
│   ├── test_uploaded_image.py       # Custom upload verification script
│   ├── presets/                     # Pre-packaged packaging image benchmarks (Atta, Cola, Biscuits, Soap, Earbuds)
│   ├── models/                      # Offline cached weights storage directory
│   ├── uploads/                     # Secure storage for uploaded inspection images
│   └── reports/                     # Storage for generated Section 63 BSA forensic audit PDFs
│
├── FRONTEND/                        # Decoupled Modern Single-Page Application (SPA)
│   ├── index.html                   # Responsive dashboard, 3D canvas login, 1-click presets bar, PDF modal
│   ├── style.css                    # Dual-theme (Light Sky / Dark Cyber), 4-tier badges, responsive styles
│   ├── script.js                    # Multi-origin network probing, 12-language dictionary, bounding boxes, chat
│   └── presets/                     # Static image assets for instant 1-click browser testing
│
└── presets/                         # Root-level benchmark preset image assets
```

---

## 🗄️ Database Schema & Architecture

The system uses an asynchronous SQLite database operating under **Write-Ahead Logging (WAL)** mode for concurrent high-throughput access without locking:

```mermaid
erDiagram
    INSPECTIONS {
        int id PK
        string case_id "Indexed (DoCA-LM-2026-XXXX)"
        datetime timestamp
        string user_role "CITIZEN or OFFICER"
        string user_identifier
        string state
        string district
        string pincode
        string commodity_category
        string brand_name
        string image_filename
        float package_area_sq_cm
        boolean is_compliant
        string compliance_status "PASS | FAIL | REVIEW | EXEMPT"
        int total_violations
        text extracted_text
        json rule_verifications
        json detected_symbols
        string evidence_sha256
        string pdf_report_path
    }

    COMPLIANCE_RULES {
        int id PK
        string rule_key UK "mrp, net_qty, usp, etc."
        string rule_reference "Rule 6(1)(e), Rule 6(11), etc."
        string title
        text description
        boolean is_mandatory
        string category_applicability "ALL, FOOD, DRINKS, SOAP, ELECTRONICS"
        string default_error_code
        string penalty_reference "Section 36(1), Section 36(3), Section 29"
    }

    COMPLIANCE_THRESHOLDS {
        int id PK
        float min_area_sq_cm
        float max_area_sq_cm
        float min_font_height_mm
        string rule_reference "Rule 7, Table II"
    }
```

---

## 📡 REST API Documentation & Endpoints

| Method | Endpoint | Description | Request Payload | Response |
| :--- | :--- | :--- | :--- | :--- |
| `GET` | `/api/health` | Health & diagnostic telemetry | None | Engine status, evidence framework, node ID |
| `GET` | `/api/rules` | Seeded statutory PCR 2011 rules | None | JSON array of all 10 statutory rules |
| `POST` | `/api/scan` | Main package compliance audit | `multipart/form-data`: `file`, `package_area_sq_cm`, `category`, `user_role`, `state`, `district`, `pincode` | Comprehensive audit results, rules breakdown, symbols, SHA-256 hash, PDF link |
| `GET` | `/api/inspections` | Inspection repository logs | None | Historical inspection records (latest 50) |
| `DELETE`| `/api/inspections/{id}`| Delete specific inspection record | URL path `id` | Success status |
| `POST` | `/api/inspections/clear/all`| Clear all stored inspection logs | None | Success status |
| `POST` | `/api/complaints/dispatch`| Dispatch statutory notice | JSON: `inspection_id`, `recipient_email`, `officer_notes` | Formal legal violation notice payload |
| `POST` | `/api/advisor/chat` | AI Metrology Legal Advisor | JSON: `{"query": "..."}` | Detailed legal guidance & penalty citations |
| `GET` | `/api/presets` | Preset demo commodities | None | Array of preset image configurations |

### Sample Audit Response (`POST /api/scan`)
```json
{
  "inspection_id": 42,
  "case_id": "DoCA-LM-2026-B83F02",
  "evidence_sha256": "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855",
  "compliance_status": "FAIL",
  "is_compliant": false,
  "total_violations": 2,
  "commodity_category": "FOOD",
  "rules": {
    "mrp": {
      "status": "FAIL",
      "rule_reference": "Rule 6(1)(e)",
      "detected_value": "₹ 20.00",
      "error_code": "MRP_NO_TAX_DECLARATION",
      "explanation": "MRP declared without mandatory 'inclusive of all taxes' statement."
    },
    "net_quantity": {
      "status": "FAIL",
      "rule_reference": "Rule 6(1)(c)",
      "detected_value": "200 gm",
      "error_code": "NON_SI_UNIT_GM",
      "explanation": "Illegal non-SI unit 'gm' declared. Section 11 mandates standard SI symbol 'g'."
    },
    "unit_sale_price": {
      "status": "FAIL",
      "rule_reference": "Rule 6(11)",
      "detected_value": null,
      "error_code": "USP_NOT_DECLARED",
      "explanation": "Mandatory Unit Sale Price (USP) missing for package < 1 kg."
    }
  },
  "detected_symbols": [
    {
      "name": "Vegetarian Mark",
      "type": "REGULATORY_MARK",
      "confidence": 0.96,
      "bbox": [50, 40, 32, 32]
    }
  ],
  "pdf_report_url": "http://127.0.0.1:8000/reports/Audit_DoCA-LM-2026-B83F02.pdf"
}
```

---

## 🚀 Quick Start & Installation Guide

### Prerequisites
* Python 3.10, 3.11, or 3.12 (recommended for PyTorch and EasyOCR binary wheel compatibility).
* C++ Build Tools / Visual Studio runtime (for Windows users).

### Step 1: Clone Repository & Create Virtual Environment
```bash
git clone https://github.com/your-repo/Metrology.git
cd Metrology
python -m venv venv

# On Windows:
venv\Scripts\activate
# On Linux/macOS:
source venv/bin/activate
```

### Step 2: Install Dependencies
```bash
pip install --upgrade pip
pip install -r requirements.txt
```

### Step 3: Run the Automated Test Suite
Execute the deterministic statutory test suite to verify all 10 compliance rules, symbol detectors, and PDF generators:
```bash
cd backend
python test_compliance_engine.py
```
*Expected output: `ALL AUTOMATED UNIT & INTEGRATION TESTS PASSED SUCCESSFULLY!`*

---

### Execution Modes

#### Mode 1: Unified Streamlit Application (Quickest)
Launch the unified Streamlit application:
```bash
streamlit run app.py
```
Open your browser at: **`http://localhost:8501`**

#### Mode 2: Decoupled Full-Stack Architecture (Production)
1. **Launch FastAPI Backend Gateway**:
   ```bash
   cd backend
   python -m uvicorn main:app --reload --host 0.0.0.0 --port 8000
   ```
   * Interactive Swagger Documentation: `http://127.0.0.1:8000/docs`
   * Health Check: `http://127.0.0.1:8000/api/health`

2. **Launch Frontend Single-Page App**:
   In a second terminal:
   ```bash
   cd FRONTEND
   python -m http.server 8080 --bind 0.0.0.0
   ```
   Open your browser at: **`http://localhost:8080`**

---

## 🎯 Live Demonstration Presets (Judge Walkthrough)

The repository includes pre-built synthetic and real-world commodity benchmarks for instant demonstration:

| Preset Commodity | Tested Rules | Key Demonstration Outcome |
| :--- | :--- | :--- |
| 🌾 **Atta 1 kg** | Rule 6(11) Proviso 2, FSSAI, Veg Mark | **PASS & EXEMPT**: Correctly identifies standard 1 kg pack and applies statutory exemption from separate USP declaration. |
| 🍪 **Biscuits 200 gm** | Rule 6(1)(c), Rule 6(1)(e) | **FAIL**: Flags non-standard SI unit `gm` (`NON_SI_UNIT_GM`) and missing `"inclusive of all taxes"` declaration. |
| 🥤 **Cola 750 ml** | Rule 6(11) USP, Date, Volume | **PASS**: Verifies explicit USP declaration (`₹0.05 / ml`), dual volume metrics, and Best Before date. |
| 🧼 **Sandal Soap 125 g** | Soap Mandates, Rule 6(1)(a) | **PASS**: Validates Total Fatty Matter (TFM 76% Grade 1) and manufacturing license (M-Lic). |
| 🎧 **Wireless Earbuds** | Rule 6(1)(m), BIS / ISI Mark | **FAIL**: Correctly identifies electronic commodity category and flags missing mandatory Country of Origin. |
| 🍜 **YiPPee Noodles** | Real FMCG Multi-line Label | **PASS**: Full real-world parsing of composite weights, batch codes, FSSAI registration, and helpline details. |

---

## 🐳 Deployment Options

> 📖 **Full Production Guide:** See [DEPLOYMENT.md](file:///c:/Users/Hp/Downloads/Metrology--main/Metrology--main/DEPLOYMENT.md) for the exhaustive **10 Golden Deployment Rules**, environment variables, port topology, and production hardening procedures.

### 1. Docker Deployment
A production-ready `Dockerfile` is included:
```bash
# Build Docker image
docker build -t metrology-ai .

# Run container on port 7860
docker run -d -p 7860:7860 --name legal-metrology-container metrology-ai
```
Access at `http://localhost:7860`.

### 2. Hugging Face Spaces Deployment
The repository includes Hugging Face metadata at the top of this `README.md`. Simply push this repository to a Hugging Face Space set to the **Streamlit** SDK.

### 3. Vercel Frontend Deployment
Deploy the `FRONTEND/` directory directly to Vercel via the included `vercel.json`:
```bash
vercel deploy
```

---

## 📞 National Consumer Escalation Channels

For reporting violations of the Legal Metrology Act, 2009 or PCR 2011:
* **National Consumer Helpline (NCH)**: Call Toll-Free **1915** or **1800-11-4000**
* **National SMS Redressal**: SMS grievance to **8800001915**
* **INGRAM Portal**: [consumerhelpline.gov.in](https://consumerhelpline.gov.in/)
* **Department of Consumer Affairs**: [lm.doca.gov.in](https://lm.doca.gov.in/)
* **Central Directorate Email**: `enforcement@doca.gov.in`

---

## 👨‍💻 Author & Contributions

### **Rohit Kumar**
* **Role**: Sole Lead Developer & System Architect
* **Project**: College Major Project (Final Year Engineering)
* **Domain**: Computer Vision, OCR, Legal Metrology, Deterministic Rule Automation & Forensic Evidence Systems

### 🏆 Key Contributions Breakdown:
1. **End-to-End System Architecture & Design**:
   - Architected the dual-deployment framework: decoupled FastAPI REST backend (`backend/main.py`), interactive Vanilla JS Single-Page Application (`FRONTEND/`) with 3D canvas physics, and unified Streamlit platform (`app.py`).
2. **10-Point Deterministic PCR 2011 Statutory Compliance Engine**:
   - Formulated and coded the 10 statutory validation state machines implementing Legal Metrology (Packaged Commodities) Rules, 2011:
     - **Rule 6(1)(e)**: MRP formatting, currency symbols, and mandatory `"inclusive of all taxes"` validation.
     - **Rule 6(1)(c)**: Strict SI metric unit verification (enforcing `g`, `kg`, `ml`, `l` and penalizing non-SI `gm`, `ltr` under Section 11/29).
     - **Rule 6(1)(d)**: Month & year of manufacture/packing/import parsing.
     - **Rule 6(1)(a)**: Manufacturer identity and complete postal PIN-code address verification.
     - **Rule 6(1)(n)**: Consumer grievance cell toll-free numbers, emails, and contacts.
     - **Rule 6(11)**: Unit Sale Price (USP) extraction and mathematical verification against Net Quantity.
     - **Rule 6(11) Second Proviso**: Automatic statutory exemption logic for standard `1 kg` and `1 L` packages.
     - **Rule 26**: Small packaging exemption handling ($\le 10\text{g} / 10\text{ml}$).
     - **Rule 6(1)(m)**: Mandatory Country of Origin check for imported goods and electronics.
     - **Category Mandates**: Food (FSSAI 14-digit license & Veg/Non-Veg marks), Soaps (TFM percentage & Grade), Drinks, and Electronics (BIS/ISI).
3. **Dual-Engine Multi-Orientation High-Speed OCR Pipeline**:
   - Integrated PP-OCRv4 angle classifier and EasyOCR multi-pass orientation heuristic (0° and 90° CCW rotation passes) with in-memory RAM decoding (`cv2.imdecode`) and dot-matrix inkjet decoupling (`##`, `@@`, `@`, `Δ`).
4. **Computer Vision Regulatory Symbol Detection**:
   - Built OpenCV HSV color-space segmentation and contour geometry algorithms detecting FSSAI Green Vegetarian and Brown Non-Vegetarian marks, Plastic EPR recycling resin codes, FSSAI 14-digit stamps, and BIS/ISI certification marks.
5. **Rule 7 Table II Numeral Height Estimation Algorithm**:
   - Implemented mathematical proportional scaling calculating physical font height in millimeters from Principal Display Panel (PDP) pixel bounding boxes.
6. **Section 63 BSA 2023 / Section 65B IEA 1872 Forensic PDF Engine**:
   - Developed the ReportLab electronic evidence generator calculating SHA-256 cryptographic image digests, embedding officer audit case IDs (`DoCA-LM-2026-XXXX`), and formatting legal penalty notices under Section 36 of the Legal Metrology Act, 2009.
7. **12-Language Regional Localization**:
   - Designed and integrated dynamic multilingual rendering across 12 scheduled Indian languages (English, Hindi, Telugu, Tamil, Kannada, Malayalam, Marathi, Gujarati, Bengali, Punjabi, Odia, Urdu).
8. **Conversational Legal Metrology AI Advisor & Redressal Routing**:
   - Programmed the multi-turn advisory assistant answering real-world consumer scenarios (cooling charges, dual pricing, sticker tampering, overcharging, and NCH 1915 escalation).
9. **Database Engineering & Benchmark Presets**:
   - Structured SQLite in Write-Ahead Logging (WAL) mode with SQLAlchemy, automated statutory PCR rule seeding, and synthesized high-resolution benchmark packaging presets for demonstration.

---

## 📜 License & Compliance Notice

This software is developed under the **Apache-2.0 License** by **Rohit Kumar** as a **College Major Project** (evaluating Smart India Hackathon 2026 Problem Statement #26034).  
All statutory compliance algorithms, Table II thresholds, and error codes are derived directly from the **Legal Metrology (Packaged Commodities) Rules, 2011**, notified under the **Legal Metrology Act, 2009 (Act No. 1 of 2010)** by the Government of India.
