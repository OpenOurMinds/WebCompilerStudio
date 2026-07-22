# AI Lang Studio with Claurst Integration (ATA Service)

This project implements the **AI Lang Studio** integrated with the **Claurst** agentic engine, providing a unified developer cockpit for managing autonomous task sessions, observing proactive workspace telemetry, reviewing remote reasoning plans, and managing LLM providers.

## The Core Concept: Autonomous Task Agent (ATA) Service
The system transitions from a manual compiler interface into a fully autonomous, loop-based engineering workspace:
- **ATA Cockpit**: Live mapping of active Coordinator and parallel Worker agents executing repository-wide operations concurrently.
- **Agent Workspace**: Trigger complex development goals (e.g. refactoring code, writing tests) and monitor the agent's thought traces and tool executions in real-time.
- **KAIROS Proactive Daemon**: Background watcher that logs directory changes, updates task tracking files, and flags anomalous runs.
- **ULTRAPLAN Planning Review**: Multi-minute deep remote reasoning sessions (using Opus / reasoning models) that teleport verified plans to the local workspace upon approval.
- **autoDream Memory Pass**: Memory consolidation loop that summarizes session telemetry, resolves contradictions, and prunes `MEMORY.md`.

---

## Repository Structure

```
WebCompilerStudio/
├── claurst/                 # Rust Agentic Engine & API Backend
│   └── src-rust/
│       ├── crates/
│       │   ├── core/        # Core config, settings, and helpers
│       │   ├── web/         # Web HTTP & WebSocket API handlers
│       │   ├── web-server/  # Web server binary entry point
│       │   └── query/       # Agent execution query loop
│       └── Cargo.toml
├── ai_lang_studio/          # React & Tailwind Frontend Dashboard
│   ├── src/
│   │   ├── components/
│   │   │   ├── AtaCockpit.tsx       # Swarm, KAIROS, & Dream Dashboard
│   │   │   ├── AgentWorkspace.tsx   # Autonomous Task console
│   │   │   └── ClaurstChat.tsx      # Interactive session panel
│   │   └── pages/
│   │       └── Index.tsx            # Main application layout
│   └── package.json
├── start-dev.sh             # Start both servers concurrently
└── test-integration.sh      # Validate frontend & backend builds
```

---

## Setup & Running

### Prerequisites
- **Rust** 1.70+
- **Node.js** 18+

### Quick Start
To start both the Rust backend and the React frontend in development mode, run:
```bash
./start-dev.sh
```

- **Frontend Cockpit**: `http://localhost:5173`
- **Backend API**: `http://localhost:8080`

### Manual Run

#### Backend:
```bash
cd claurst/src-rust
cargo build --release -p claurst-web-server
./target/release/claurst-web --port 8080
```

#### Frontend:
```bash
cd ai_lang_studio
npm install
npm run dev
```

---

## Verification
You can execute the automated test integration suite to ensure both backend and frontend environments build cleanly:
```bash
./test-integration.sh
```
