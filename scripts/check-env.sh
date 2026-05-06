#!/bin/bash

# Pega DX Components - Environment Checker
# Run this before creating components to verify prerequisites

echo "========================================"
echo "Pega DX Components - Environment Check"
echo "========================================"
echo ""

# Check Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node -v)
    echo "✅ Node.js: $NODE_VERSION"
    
    # Check Node version (need 18+)
    NODE_MAJOR=$(echo $NODE_VERSION | cut -d'v' -f2 | cut -d'.' -f1)
    if [ "$NODE_MAJOR" -ge 18 ]; then
        echo "   Node.js version OK (18+ required)"
    else
        echo "   ⚠️  Node.js version may be too old (18+ recommended)"
    fi
else
    echo "❌ Node.js not found"
    echo "   Install from: https://nodejs.org"
    echo ""
    echo "   macOS: brew install node"
    echo "   Windows: Download installer from nodejs.org"
    echo "   Linux: sudo apt install nodejs (or use nvm)"
fi

# Check npm
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm -v)
    echo "✅ npm: $NPM_VERSION"
else
    echo "❌ npm not found"
    echo "   npm comes with Node.js - reinstall Node.js"
fi

echo ""

# Check if we're in an SDK project
if [ -f "package.json" ]; then
    echo "✅ package.json found"
    echo "   Project: $(node -p \"require('./package.json').name\" 2>/dev/null || echo "unknown")"
    
    # Check for DXCB
    if grep -q '"create"' package.json || grep -q '"upload"' package.json; then
        echo "✅ DXCB scripts found in package.json"
    else
        echo "⚠️  DXCB scripts not found - is this a Constellation SDK project?"
    fi
    
    # Check node_modules
    if [ -d "node_modules" ]; then
        echo "✅ node_modules installed"
    else
        echo "⚠️  node_modules not found - run: npm install"
    fi
else
    echo "⚠️  package.json not found"
    echo "   Run this script from your Constellation SDK directory"
fi

echo ""
echo "========================================"
echo "Summary"
echo "========================================"
echo ""

# Check if ready
READY=true

if ! command -v node &> /dev/null; then
    READY=false
    echo "❌ Install Node.js first"
fi

if ! command -v npm &> /dev/null; then
    READY=false
    echo "❌ Install npm (reinstall Node.js)"
fi

if [ ! -f "package.json" ]; then
    READY=false
    echo "⚠️  Navigate to your SDK project first"
fi

if [ "$READY" = true ]; then
    echo "✅ Environment ready!"
    echo ""
    echo "Next steps:"
    echo "  1. npm run create  - Create a new component"
    echo "  2. npm run startStorybook - Test components"
    echo "  3. npm run upload - Publish to Pega"
else
    echo "⚠️  Fix the issues above before continuing"
fi

echo ""