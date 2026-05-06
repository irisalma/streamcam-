# StreamCamServer

A secure, real-time camera streaming web app using Flask and WebSockets over HTTPS/WSS.

## 🐳 Docker (Quickest Start)

### # Build
\`\`\`bash
docker build -t streamcamserver:local .
\`\`\`

### # Run
*(Certificates are already included in the repo)*
\`\`\`bash
docker run --rm -p 5000:5000 streamcamserver:local
\`\`\`
Then open **https://localhost:5000** in your browser (accept the self-signed cert warning).

---

## 🤖 GitHub Actions — Automatic Docker Publish
The workflow at \`.github/workflows/docker-publish.yml\`:
* Runs a smoke test on every push to any branch.
* Builds and pushes a Docker image only on pushes to main.
* Can be triggered manually from the Actions tab.

### Required Repository Secrets
| Secret | Value |
| :--- | :--- |
| **DOCKERHUB_USERNAME** | Your Docker Hub username |
| **DOCKERHUB_TOKEN** | A Docker Hub personal access token (write access) |

*Images are pushed to \`docker.io/<DOCKERHUB_USERNAME>/streamcamserver:latest\`.*

---

## 💻 Local Setup (Without Docker)

### 1. Clone
\`\`\`bash
git clone https://github.com/irisalma/streamcam-.git
cd StreamCamServer
\`\`\`

### 2. Virtual Environment
\`python -m venv .venv\`
**Activate:**
* **Linux / macOS:** \`source .venv/bin/activate\`
* **Windows PowerShell:** \`.venv\Scripts\Activate.ps1\`
* **Windows CMD:** \`.venv\Scripts\activate.bat\`

### 3. Install Dependencies
\`\`\`bash
python -m pip install -r requirements.txt
\`\`\`

### 4. Generate SSL Certificates (skip if already present)
\`\`\`bash
mkdir certificates
openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout certificates/private.key \
    -out certificates/certificate.crt
\`\`\`

### 5. Run
\`python server.py\`

### 6. Open in Browser
**https://localhost:5000** Accept the self-signed certificate warning. Click **Start Stream** to begin.

---

## 🛠 How it Works
\`\`\`text
Browser  ──HTTPS──►  Flask (port 5000)
         ──WSS──►   Flask-SocketIO
                         │
                     cv2.imwrite()
                         │
                   received_frame.jpg
\`\`\`
1. The browser captures webcam frames via the \`getUserMedia\` API.
2. Each frame is encoded as a base64 JPEG and emitted to the server over a secure WebSocket (\`video_frame\` event).
3. The server decodes the frame with OpenCV and saves it as \`received_frame.jpg\`.
4. Both HTTPS and WSS share the same listener on port 5000 — no separate HTTP server needed.

---

## 📁 Project Structure
\`\`\`text
StreamCamServer/
├── .github/workflows/docker-publish.yml   # CI/CD pipeline
├── certificates/         # Self-signed TLS certs
├── templates/            # Front-end UI (index.html)
├── Dockerfile            # Docker build instructions
├── requirements.txt      # Python libraries
└── server.py             # Flask + Socket.IO server
\`\`\`

## 📜 License
MIT
