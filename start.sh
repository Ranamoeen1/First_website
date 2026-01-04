#!/bin/bash

# Video Downloader - Start Script
# Author: Rana Moeen

echo "================================================"
echo "  Social Media Video Downloader"
echo "  Author: Rana Moeen"
echo "================================================"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3 first."
    exit 1
fi

echo "✅ Python 3 found"

# Check if dependencies are installed
if ! python3 -c "import flask" 2>/dev/null; then
    echo "📦 Installing dependencies..."
    pip install -r requirements.txt
else
    echo "✅ Dependencies already installed"
fi

echo ""
echo "🚀 Starting servers..."
echo ""

# Start backend server in background
echo "📡 Starting backend server on port 5000..."
python3 server.py &
BACKEND_PID=$!

# Wait for backend to start
sleep 2

# Start frontend server in background
echo "🌐 Starting frontend server on port 8000..."
python3 -m http.server 8000 &
FRONTEND_PID=$!

echo ""
echo "================================================"
echo "  ✅ Servers are running!"
echo "================================================"
echo ""
echo "  Frontend: http://localhost:8000"
echo "  Backend:  http://localhost:5000"
echo ""
echo "  Press Ctrl+C to stop both servers"
echo "================================================"
echo ""

# Wait for Ctrl+C
trap "echo ''; echo 'Stopping servers...'; kill $BACKEND_PID $FRONTEND_PID; exit" INT
wait
