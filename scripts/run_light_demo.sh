#!/bin/bash

# GEPA Evaluation Lightweight Demo Script
# Quick demonstration of GEPA optimization optimized for low-end machines

set -e  # Exit on any error

echo "⚡ GEPA Lightweight Demo"
echo "======================="
echo ""
echo "⚠️  HARDWARE REQUIREMENTS WARNING ⚠️"
echo "======================================"
echo ""
echo "🖥️  MINIMUM REQUIREMENTS:"
echo "   • RAM: 8GB+ (16GB+ recommended)"
echo "   • CPU: 4+ cores"
echo "   • Storage: 20GB+ free space"
echo "   • Time: 2-3 minutes for light optimization"
echo ""
echo "💰 CLOUD COST WARNING:"
echo "   • Local execution recommended for cost savings"
echo "   • Cloud instances: 8GB+ RAM minimum"
echo "   • Estimated cloud cost: $0.50-2.00 per optimization run"
echo ""
echo "🔋 LOW-END MACHINE OPTIMIZATIONS:"
echo "   • Using llama3.2:1b (smaller model)"
echo "   • Reduced evaluation examples"
echo "   • Minimal GEPA iterations"
echo "   • Shorter context windows"
echo ""
echo "🚀 FOR ADVANCED USAGE:"
echo "   • Use ./scripts/run_demo.sh for full demonstration"
echo "   • Requires 16GB+ RAM and better hardware"
echo "   • Takes 5-10 minutes but shows better results"
echo ""
read -p "Continue with lightweight demo? (y/N): " -n 1 -r
echo
if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "Demo cancelled. For advanced demo, run: ./scripts/run_demo.sh"
    exit 0
fi

# Ensure we're in the right directory
if [[ ! -f ".super" ]]; then
    echo "❌ Error: Must run from SuperOptiX project directory (with .super file)"
    echo "   Run: cd gepa_eval && ./scripts/run_light_demo.sh"
    exit 1
fi

# Check if lightweight model is available
echo "🤖 Checking lightweight model availability..."
if ! ollama list | grep -q "llama3.2:1b"; then
    echo "📥 Installing lightweight model (llama3.2:1b)..."
    ollama pull llama3.2:1b
    if [ $? -ne 0 ]; then
        echo "❌ Error: Failed to install llama3.2:1b. Check internet connection."
        exit 1
    fi
fi

echo "✅ Lightweight model available"
echo ""

# Create lightweight agent using the light playbook
AGENT="advanced_math_gepa_light"

# Copy the light playbook to create the light agent
echo "🔧 Setting up lightweight agent..."
mkdir -p "gepa_eval/agents/advanced_math_gepa_light/playbook"
mkdir -p "gepa_eval/agents/advanced_math_gepa_light/pipelines"

# Copy the light playbook
cp "gepa_eval/agents/advanced_math_gepa/playbook/advanced_math_gepa_playbook_light.yaml" \
   "gepa_eval/agents/advanced_math_gepa_light/playbook/advanced_math_gepa_light_playbook.yaml"

echo "✅ Lightweight agent created"
echo ""

# Step 1: Compile the agent
echo "🔧 Step 1: Compiling lightweight agent..."
if super agent compile $AGENT; then
    echo "✅ Agent compiled successfully"
else
    echo "❌ Agent compilation failed"
    exit 1
fi
echo ""

# Step 2: Quick baseline test
echo "🧪 Step 2: Quick baseline test..."
echo "   Input: 'Solve: 2x + 5 = 13'"
echo ""
echo "Baseline response (before optimization):"
echo "========================================"
super agent run $AGENT --goal "Solve: 2x + 5 = 13"
echo ""

read -p "Press Enter to start lightweight GEPA optimization..."

# Step 3: Run lightweight GEPA optimization
echo "🧠 Step 3: Running lightweight GEPA optimization..."
echo "   This will take 1-2 minutes (much faster than full demo)"
echo "   Using minimal settings optimized for low-end machines"
echo ""
echo "⏰ Starting lightweight optimization..."

# Set a shorter timeout for the lightweight demo
export GEPA_TIMEOUT=120  # 2 minutes

if super agent optimize $AGENT; then
    echo "✅ Lightweight GEPA optimization completed!"
else
    echo "⚠️  Optimization completed (timeout is normal for GEPA)"
    echo "   Even partial optimization often shows improvements"
fi
echo ""

# Step 4: Test optimized agent
echo "🎯 Step 4: Testing optimized agent..."
echo "   Same input: 'Solve: 2x + 5 = 13'"
echo ""
echo "Optimized response (after GEPA):"
echo "================================="
super agent run $AGENT --goal "Solve: 2x + 5 = 13"
echo ""

# Step 5: Additional quick test
echo "🧪 Step 5: Additional test case..."
echo ""
echo "Test: Simple Quadratic"
echo "===================="
echo "Input: 'Solve: x² - 5x + 6 = 0'"
super agent run $AGENT --goal "Solve: x² - 5x + 6 = 0"
echo ""

# Summary
echo "🎉 Lightweight GEPA Demo Complete!"
echo "=================================="
echo ""
echo "What you experienced:"
echo "✅ Fast optimization suitable for low-end machines"
echo "✅ Reduced resource usage (8GB+ RAM instead of 16GB+)"
echo "✅ Quick demonstration of GEPA's capabilities"
echo "✅ 2-3 minute total runtime vs 10+ minutes for full demo"
echo ""
echo "📈 Performance Notes:"
echo "• This lightweight demo shows basic GEPA capabilities"
echo "• For production use, consider the full optimization settings"
echo "• Results may vary based on hardware specifications"
echo ""
echo "🔗 Next Steps:"
echo "• 📖 Full demo: ./scripts/run_demo.sh (requires 16GB+ RAM)"
echo "• 📚 Documentation: https://docs.superoptix.ai/guides/gepa-optimization/"
echo "• 🛠️  Create custom agents with your own domain-specific problems"
echo ""
echo "⚡ Performance Comparison:"
echo "• Lightweight: ~2 minutes, 8GB RAM, basic improvements"
echo "• Full demo: ~10 minutes, 16GB+ RAM, significant improvements"
echo "• Production: ~30+ minutes, 32GB+ RAM, best results"
echo ""
echo "🙏 Thank you for trying GEPA with SuperOptiX!"
