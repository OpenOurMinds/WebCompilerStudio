#!/bin/bash

# AI Lang Studio & Claurst ATA Development Startup Script

echo "🚀 Starting AI Lang Studio & Claurst ATA Service..."

# Function to cleanup background processes
cleanup() {
    echo "🛑 Shutting down servers..."
    jobs -p | xargs -r kill
    exit 0
}

# Set up signal handlers
trap cleanup SIGINT SIGTERM

# Start backend server
echo "🦀 Starting Rust backend server..."
cd claurst/src-rust
cargo build --release -p claurst-web-server
./target/release/claurst-web --port 8080 &
BACKEND_PID=$!

# Wait for backend to start
sleep 3

# Start frontend server
echo "⚛️ Starting React frontend server..."
cd ../../ai_lang_studio
npm install
npm run dev &
FRONTEND_PID=$!

echo "✅ Servers started!"
echo "📱 ATA Cockpit: http://localhost:5173"
echo "🔧 Backend:     http://localhost:8080"
echo ""
echo "Press Ctrl+C to stop all servers"

# Wait for both processes
wait

