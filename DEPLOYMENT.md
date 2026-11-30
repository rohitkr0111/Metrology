# National Legal Metrology AI Enforcement Gateway
## Production Deployment Rules & Operational Standards
**Project:** College Major Project — Legal Metrology (Packaged Commodities) Rules, 2011 Automated Compliance AI Engine  
**Author & Lead Developer:** **Rohit Kumar**  
**Problem Statement:** Smart India Hackathon #26034 | Ministry of Consumer Affairs, Food & Public Distribution  

---

## 📑 Table of Contents
1. [Core Deployment Principles & Golden Rules](#-core-deployment-principles--golden-rules)
2. [Target Architecture & System Port Topology](#-target-architecture--system-port-topology)
3. [Environment Configuration & Variables](#-environment-configuration--variables)
4. [Deployment Target 1: Unified Streamlit Platform](#-deployment-target-1-unified-streamlit-platform)
5. [Deployment Target 2: Decoupled Full-Stack Architecture](#-deployment-target-2-decoupled-full-stack-architecture)
6. [Deployment Target 3: Docker Containerization (Cloud / On-Prem)](#-deployment-target-3-docker-containerization)
7. [Deployment Target 4: Hugging Face Spaces](#-deployment-target-4-hugging-face-spaces)
8. [Deployment Target 5: Vercel (Frontend) + Cloud VM / Railway (Backend)](#-deployment-target-5-vercel--cloud-vm)
9. [Database WAL Mode & High-Concurrency Rules](#-database-wal-mode--high-concurrency-rules)
10. [Resource Optimization & Memory Throttling Rules](#-resource-optimization--memory-throttling-rules)
11. [Forensic PDF & Electronic Evidence Integrity Rules](#-forensic-pdf--electronic-evidence-integrity-rules)
12. [Post-Deployment Health Checks & Verification Checklist](#-post-deployment-health-checks--verification-checklist)

---

## 🏛️ Core Deployment Principles & Golden Rules

When deploying the National Legal Metrology AI Engine for university evaluation, government pilots, or cloud production, the following **10 Golden Deployment Rules** must strictly be adhered to:

### Rule 1: Python Runtime Compatibility Lock
* **Recommended Python**: **Python 3.10, 3.11, or 3.12**.
* **Reasoning**: PyTorch and EasyOCR provide native precompiled C++ wheels for these versions. In environments running Python 3.14+, ensure binary wheels use the `abi3` standard (e.g. `opencv-python-headless`) or fallback gracefully to offline weight caches.

### Rule 2: Deterministic Rule Execution Guarantee
* Generative Large Language Models (LLMs) **MUST NEVER** be placed in the critical compliance verdict path. AI perception is strictly isolated to OCR character extraction, orientation correction, and visual symbol detection. The compliance verdicts (`PASS`, `FAIL`, `REVIEW REQUIRED`, `EXEMPT`) must remain 100% deterministic, transparent, and auditable for legal proceedings.

### Rule 3: Electronic Evidence Chain of Custody (Section 63 BSA 2023)
* Any uploaded packaging evidence must have its cryptographic **SHA-256 hash** computed immediately upon memory ingestion before any image transformations:
  $$\text{Evidence Hash} = \text{SHA256}(\text{Raw Uploaded Bytes})$$
* This hash is irrevocably sealed into the inspection database and stamped on the Section 63 BSA 2023 / Section 65B IEA 1872 forensic PDF audit dossier.

### Rule 4: Memory Throttling & Aspect-Preserving Scaling
* Raw smartphone packaging photos often exceed 4000x3000 pixels (12+ MB).
* The ingestion pipeline must downscale images such that the maximum edge is capped at **1200 px** using area interpolation (`cv2.INTER_AREA`). This bounds RAM consumption per worker to under **350 MB**, preventing `OutOfMemory` (OOM) kernel kills on cost-effective cloud instances.

### Rule 5: Non-Blocking In-Memory Buffer Decoding
* Never write uploaded image payloads to physical disk prior to analysis.
* Use in-memory buffer decoding: `cv2.imdecode(np.frombuffer(raw_bytes, np.uint8), cv2.IMREAD_COLOR)`. This guarantees sub-second processing and prevents disk locking errors in containerized environments.

### Rule 6: Database Write-Ahead Logging (WAL) Mode
* When using SQLite (`inspections.db`), the connection pool must enforce `PRAGMA journal_mode=WAL` and `PRAGMA synchronous=NORMAL`. This allows concurrent reader processes (inspector dashboard, citizen portal) to operate simultaneously without locking writer processes.

### Rule 7: Permissive CORS for Multi-Origin Probing
* The FastAPI backend must expose open Cross-Origin Resource Sharing (`allow_origins=["*"]`). In field inspections, enforcement officers may access the portal via `localhost`, `127.0.0.1`, internal Wi-Fi LAN IPs (e.g., `192.168.x.x`), or cloud domains.

### Rule 8: Offline Pre-warmed Model Weights
* The `backend/models/` directory must contain pre-cached model weights for text detection (`craft_mlt_25k.pth`) and character recognition (`english_g2.pth`). In air-gapped courtrooms or remote inspection sites without internet access, the system must boot completely offline without attempting remote PyPI/Hugging Face downloads.

### Rule 9: Dot-Matrix Decoupling Normalization
* Dot-matrix inkjet printer output (`##`, `@@`, `@`, `Δ`) and spacing variations (`155g` vs `155 g`) must always be pre-filtered through `normalize_text_spacing()` before feeding the 10 statutory validation state machines.

### Rule 10: Legal Exemption Safety Net
* The engine must automatically apply **Rule 6(11) Second Proviso** for standard 1 kg / 1 L packs and **Rule 26** for small packs ($\le 10\text{g} / 10\text{ml}$). The engine must never flag false positive violations against statutory exemptions granted by Parliament.

---

## 🌐 Target Architecture & System Port Topology

| Service Component | Internal Port | External Host Port | Protocol | Primary Route / Endpoint |
| :--- | :--- | :--- | :--- | :--- |
| **FastAPI Backend Gateway** | `8000` | `8000` | HTTP / JSON | `http://127.0.0.1:8000/api/health` |
| **Interactive Swagger Docs**| `8000` | `8000` | HTTP / HTML | `http://127.0.0.1:8000/docs` |
| **ReDoc Architecture UI** | `8000` | `8000` | HTTP / HTML | `http://127.0.0.1:8000/redoc` |
| **Vanilla JS 3D SPA** | `8080` | `8080` | HTTP / Static | `http://127.0.0.1:8080` |
| **Streamlit Unified App** | `8501` / `7860` | `8501` / `7860` | HTTP / WS | `http://127.0.0.1:8501` |

---

## ⚙️ Environment Configuration & Variables

Create a `.env` file in the project root or configure these variables in your hosting dashboard:

```ini
# Database Connection URL (SQLite default or PostgreSQL for high throughput)
DATABASE_URL=sqlite:///./inspections.db
# For PostgreSQL: postgresql://postgres:password@localhost:5432/metrology_db

# Host & Port Bindings
HOST=0.0.0.0
PORT=8000

# Streamlit Port Binding
STREAMLIT_SERVER_PORT=8501
STREAMLIT_SERVER_ADDRESS=0.0.0.0
STREAMLIT_SERVER_HEADLESS=true

# Evidence Storage Paths
UPLOAD_DIR=./uploads
REPORTS_DIR=./reports
MODELS_DIR=./models
PRESETS_DIR=./presets

# Authority & Node Credentials
NODE_ID=26034-DOCA-CENTRAL-AI
AUTHORITY_NAME=Department of Consumer Affairs (DoCA), Government of India
EVIDENCE_STANDARD=Section 63 Bharatiya Sakshya Adhiniyam, 2023 / Section 65B Indian Evidence Act
```

---

## 🚀 Deployment Target 1: Unified Streamlit Platform

The Streamlit deployment (`app.py` / `streamlit_app.py`) provides an all-in-one web portal with live bounding boxes, demo presets, and PDF downloads.

### Step 1: Install Dependencies
```bash
pip install -r requirements.txt
```

### Step 2: Run Streamlit Application
```bash
streamlit run app.py --server.port=8501 --server.address=0.0.0.0
```
* Access URL: `http://localhost:8501`

---

## ⚡ Deployment Target 2: Decoupled Full-Stack Architecture

For high-throughput enterprise deployments separating the presentation layer from the AI inference gateway:

### Terminal 1: Run Backend API Gateway
```bash
cd backend
python -m uvicorn main:app --host 0.0.0.0 --port 8000 --reload --workers 2
```
* **Health Check**: `curl http://127.0.0.1:8000/api/health`
* **Swagger Documentation**: `http://127.0.0.1:8000/docs`

### Terminal 2: Run Frontend Web Server
```bash
cd FRONTEND
python -m http.server 8080 --bind 0.0.0.0
```
* **Citizen & Officer Portal**: `http://localhost:8080`

The frontend includes dynamic multi-origin network probing: it automatically connects to `http://localhost:8000`, `http://127.0.0.1:8000`, or the host's LAN IP without manual URL configuration.

---

## 🐳 Deployment Target 3: Docker Containerization

Deploy as an isolated, reproducible container suitable for AWS ECS, Google Cloud Run, Azure Container Instances, or DigitalOcean Droplets.

### Production Dockerfile (`Dockerfile`)
```dockerfile
FROM python:3.10-slim

RUN useradd -m -u 1000 user
ENV HOME=/home/user \
    PATH=/home/user/.local/bin:$PATH \
    PYTHONUNBUFFERED=1

WORKDIR /home/user/app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    && rm -rf /var/lib/apt/lists/*

COPY --chown=user:user requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

COPY --chown=user:user . .
RUN chmod -R 777 /home/user/app

USER user
EXPOSE 7860

CMD ["streamlit", "run", "app.py", "--server.port=7860", "--server.address=0.0.0.0"]
```

### Build & Run Commands
```bash
# 1. Build Container Image
docker build -t rohit-metrology-ai:latest .

# 2. Run Container on Port 7860
docker run -d \
  -p 7860:7860 \
  --name legal_metrology_app \
  --restart unless-stopped \
  rohit-metrology-ai:latest

# 3. View Container Logs
docker logs -f legal_metrology_app
```

---

## 🤗 Deployment Target 4: Hugging Face Spaces

1. Create a new Space on [Hugging Face Spaces](https://huggingface.co/spaces).
2. Select SDK: **Streamlit**.
3. Push this repository to the Hugging Face Git remote.
4. The YAML configuration at the top of `README.md` automatically provisions the environment:
   ```yaml
   title: National Legal Metrology AI Enforcement Gateway
   emoji: ⚖️
   colorFrom: blue
   colorTo: indigo
   sdk: streamlit
   sdk_version: 1.40.0
   app_file: app.py
   ```
5. Hugging Face Spaces will automatically install Linux libraries from `packages.txt` and Python modules from `requirements.txt`.

---

## ☁️ Deployment Target 5: Vercel + Cloud VM / Railway

### Frontend on Vercel
Deploy the `FRONTEND/` directory directly to Vercel's global Edge CDN:
```bash
# Using Vercel CLI
vercel --prod
```
The included `vercel.json` routes static traffic directly to `FRONTEND`:
```json
{
  "version": 2,
  "outputDirectory": "FRONTEND"
}
```

### Backend on Railway / Render / AWS EC2
Set the build and start commands:
* **Build Command**: `pip install -r backend/requirements.txt`
* **Start Command**: `python -m uvicorn backend.main:app --host 0.0.0.0 --port $PORT`

---

## 🔒 Database WAL Mode & High-Concurrency Rules

When running high-volume inspection audits, SQLite must operate in **WAL (Write-Ahead Logging)** mode:

```python
@event.listens_for(engine, "connect")
def set_sqlite_pragma(dbapi_connection, connection_record):
    cursor = dbapi_connection.cursor()
    cursor.execute("PRAGMA journal_mode=WAL")
    cursor.execute("PRAGMA synchronous=NORMAL")
    cursor.execute("PRAGMA cache_size = -64000")  # 64 MB cache
    cursor.close()
```

### PostgreSQL Migration for Production
For distributed municipal server farms, set the `DATABASE_URL` environment variable to a PostgreSQL connection string. SQLAlchemy will automatically initialize connection pooling (`pool_size=10, max_overflow=20`) and bypass SQLite pragmas.

---

## ⚡ Resource Optimization & Memory Throttling Rules

1. **Aspect-Ratio Preserved Image Clamping**:
   Images are automatically resized so that $\max(W, H) \le 1200\text{ px}$. This reduces OCR floating-point tensor memory from $> 2.4\text{ GB}$ down to $< 320\text{ MB}$ while preserving 100% of character legibility.
2. **CPU Model Pre-Warming**:
   During application boot, the OCR engine is pre-warmed with a synthetic $80 \times 240$ dummy matrix (`cv2.zeros`). This eliminates cold-start latency on the first citizen inspection request.
3. **RAM Buffer Lifecycle**:
   All image operations use in-memory numpy arrays and byte buffers (`BytesIO`). Files are written to disk (`backend/uploads/`) solely for permanent forensic archival.

---

## ⚖️ Forensic PDF & Electronic Evidence Integrity Rules

1. **SHA-256 Digest Immutability**:
   The electronic evidence certificate generated under **Section 63 BSA 2023** must embed the SHA-256 hash computed directly from the uploaded file stream.
2. **Standardized Audit Case ID**:
   Every inspection record is assigned an indexed unique identifier: `DoCA-LM-2026-XXXX`.
3. **Statutory Penal Citations**:
   The generated PDF report must cite the applicable penal sections under the Legal Metrology Act, 2009 (Section 36(1) for general violations, Section 36(3) for price tampering/dual pricing, Section 29 for non-SI units).

---

## 📋 Post-Deployment Health Checks & Verification Checklist

After deploying the system, execute the following verification steps:

- [ ] **Health Endpoint Check**: Send `GET /api/health` and verify `"status": "ONLINE"`.
- [ ] **Database Seeding Check**: Send `GET /api/rules` and verify all 10 statutory PCR rules are returned.
- [ ] **Preset 1 (Atta 1kg)**: Verify compliance status is `EXEMPT` for Rule 6(11) USP Second Proviso.
- [ ] **Preset 2 (Biscuits 200gm)**: Verify compliance status is `FAIL` with error code `NON_SI_UNIT_GM`.
- [ ] **Preset 3 (Wireless Earbuds)**: Verify compliance status is `FAIL` with error code `COUNTRY_OF_ORIGIN_MISSING`.
- [ ] **Forensic PDF Check**: Download the generated audit report and verify that the SHA-256 cryptographic digest is visible.
- [ ] **Multilingual Check**: Switch language to Hindi or Telugu and verify dynamic interface translation.
- [ ] **AI Advisor Check**: Query "Can a shopkeeper charge extra cooling charges?" and verify Section 36(3) citation.

---
*Created by **Rohit Kumar** for College Major Project — Legal Metrology AI Enforcement Gateway (DoCA SIH-26034).*
