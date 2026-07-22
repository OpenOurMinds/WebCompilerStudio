#!/bin/bash

# AI Lang Studio & Claurst Integration Test Script

echo "🧪 Running AI Lang Studio Integration Tests..."

# Test 1: Check if backend builds
echo "📦 Testing backend build..."
cd claurst/src-rust
if cargo build --release -p claurst-web-server; then
    echo "✅ Backend builds successfully"
else
    echo "❌ Backend build failed"
    exit 1
fi

# Test 2: Check if frontend dependencies install
echo "📦 Testing frontend dependencies..."
cd ../../ai_lang_studio
if npm install; then
    echo "✅ Frontend dependencies install successfully"
else
    echo "❌ Frontend dependency installation failed"
    exit 1
fi

# Test 3: Check if frontend builds
echo "🏗️ Testing frontend build..."
if npm run build; then
    echo "✅ Frontend builds successfully"
else
    echo "❌ Frontend build failed"
    exit 1
fi

# Test 4: Run backend tests
echo "🧪 Running backend tests..."
cd ../claurst/src-rust

# Start the web server in the background
./target/release/claurst-web --port 8080 &
TEST_SERVER_PID=$!

# Wait for server to start
sleep 3

if cargo test -p claurst-web-tests; then
    echo "✅ Backend tests pass"
    kill $TEST_SERVER_PID
else
    echo "❌ Backend tests failed"
    kill $TEST_SERVER_PID
    exit 1
fi

echo ""
echo "🎉 All integration tests passed!"
echo "🚀 Ready to start development with: ./start-dev.sh"

