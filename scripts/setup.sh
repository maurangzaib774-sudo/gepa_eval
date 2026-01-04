#!/bin/bash

# GEPA Evaluation Setup Script
# Automated setup for GEPA + SuperOptiX demonstration

set -e  # Exit on any error

echo "🚀 Setting up GEPA Evaluation Environment..."
echo "=============================================="

# Check Python version
echo "📋 Checking Python version..."
python_version=$(python3 --version 2>&1 | grep -oE '[0-9]+\.[0-9]+' | head -1)
if [[ $(echo "$python_version >= 3.11" | bc -l) -ne 1 ]]; then
    echo "❌ Error: Python 3.11+ required. Found: $python_version"
    exit 1
fi
echo "✅ Python version: $python_version"

# Check available memory
echo "📋 Checking system memory..."
if [[ "$OSTYPE" == "darwin"* ]]; then
    # macOS
    total_mem_gb=$(sysctl -n hw.memsize | awk '{print int($1/1024/1024/1024)}')
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    # Linux
    total_mem_gb=$(free -g | awk '/^Mem:/{print $2}')
else
    echo "⚠️  Warning: Cannot determine memory on this system"
    total_mem_gb=16  # Assume sufficient
fi

if [[ $total_mem_gb -lt 16 ]]; then
    echo "⚠️  Warning: Recommended 16GB+ RAM for optimal GEPA performance. Found: ${total_mem_gb}GB"
    echo "    You may need to use lighter model configurations."
else
    echo "✅ Memory: ${total_mem_gb}GB (sufficient for GEPA)"
fi

# Create virtual environment if it doesn't exist
if [[ ! -d ".venv" ]]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv .venv
fi

# Activate virtual environment
echo "📦 Activating virtual environment..."
source .venv/bin/activate

# Upgrade pip
echo "📦 Upgrading pip..."
pip install --upgrade pip > /dev/null 2>&1

# Install dependencies
echo "📦 Installing dependencies..."
if [[ -f "requirements.txt" ]]; then
    pip install -r requirements.txt > /dev/null 2>&1
    echo "✅ Installed requirements.txt"
fi

# Install SuperOptiX in development mode
echo "📦 Installing SuperOptiX..."
if [[ -f "../pyproject.toml" ]]; then
    pip install -e .. > /dev/null 2>&1
    echo "✅ Installed SuperOptiX in development mode"
else
    echo "⚠️  Warning: SuperOptiX pyproject.toml not found. Installing from PyPI..."
    pip install superoptix > /dev/null 2>&1
fi

# Check if Ollama is installed
echo "🤖 Checking Ollama installation..."
if command -v ollama &> /dev/null; then
    echo "✅ Ollama is installed"
    
    # Check if Ollama is running
    if ! ollama list &> /dev/null; then
        echo "⚠️  Ollama is not running. Starting Ollama..."
        # Try to start Ollama in the background
        if [[ "$OSTYPE" == "darwin"* ]]; then
            open -a Ollama 2>/dev/null || echo "Please start Ollama manually"
        else
            ollama serve &
        fi
        sleep 3
    fi
    
    # Install required models
    echo "🤖 Installing required models..."
    
    # Check and install llama3.1:8b
    if ! ollama list | grep -q "llama3.1:8b"; then
        echo "📥 Installing llama3.1:8b (main processing model)..."
        ollama pull llama3.1:8b
    else
        echo "✅ llama3.1:8b already installed"
    fi
    
    # Check and install qwen3:8b  
    if ! ollama list | grep -q "qwen3:8b"; then
        echo "📥 Installing qwen3:8b (GEPA reflection model)..."
        ollama pull qwen3:8b
    else
        echo "✅ qwen3:8b already installed"
    fi
    
    # Check and install llama3.2:1b (lightweight)
    if ! ollama list | grep -q "llama3.2:1b"; then
        echo "📥 Installing llama3.2:1b (lightweight testing)..."
        ollama pull llama3.2:1b
    else
        echo "✅ llama3.2:1b already installed"
    fi
    
else
    echo "❌ Ollama not found. Please install Ollama from https://ollama.ai"
    echo "   After installation, run this script again."
    exit 1
fi

# Navigate to project directory
echo "📁 Setting up project directory..."
if [[ -d "gepa_eval" ]]; then
    cd gepa_eval
else
    echo "❌ Error: gepa_eval directory not found"
    exit 1
fi

# Check for .super file
if [[ ! -f ".super" ]]; then
    echo "📁 Creating .super project marker..."
    echo "GEPA Evaluation Project" > .super
fi

# Test SuperOptiX installation
echo "🧪 Testing SuperOptiX installation..."
if super --version &> /dev/null; then
    echo "✅ SuperOptiX CLI working"
else
    echo "❌ Error: SuperOptiX CLI not working"
    exit 1
fi

# Copy advanced math agent if it exists
echo "📋 Setting up demonstration agents..."
if [[ -d "../superoptix/agents/education/advanced_math_gepa_playbook.yaml" ]]; then
    echo "📋 Copying advanced math GEPA agent..."
    mkdir -p agents/advanced_math_gepa/playbook
    cp ../superoptix/agents/education/advanced_math_gepa_playbook.yaml agents/advanced_math_gepa/playbook/
fi

echo ""
echo "🎉 Setup Complete!"
echo "==================="
echo ""
echo "Next steps:"
echo "1. Activate the environment: source .venv/bin/activate"
echo "2. Navigate to project: cd gepa_eval"
echo "3. Run the demo: ./scripts/run_demo.sh"
echo ""
echo "Or run commands manually:"
echo "  super agent list"
echo "  super agent optimize advanced_math_gepa"
echo "  super agent run advanced_math_gepa --goal 'Solve x² + 3x - 4 = 0'"
echo ""
echo "📚 Documentation: https://docs.superoptix.ai/guides/gepa-optimization/"
echo ""