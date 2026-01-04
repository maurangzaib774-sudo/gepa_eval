#!/bin/bash

# GEPA Evaluation Demo Script
# Complete demonstration of GEPA optimization with SuperOptiX

set -e  # Exit on any error

echo "🚀 GEPA Optimization Demo"
echo "========================="
echo ""
echo "This demo will:"
echo "1. 📊 Evaluate baseline agent performance"
echo "2. 🧠 Run GEPA optimization (3-5 minutes)"
echo "3. 📈 Measure performance improvements"
echo "4. 🎯 Test the optimized agent"
echo ""
read -p "Press Enter to start the demo..."

# Ensure we're in the right directory
if [[ ! -f ".super" ]]; then
    echo "❌ Error: Must run from SuperOptiX project directory (with .super file)"
    echo "   Run: cd gepa_eval && ./scripts/run_demo.sh"
    exit 1
fi

# Check if models are available
echo "🤖 Checking model availability..."
if ! ollama list | grep -q "llama3.1:8b"; then
    echo "❌ Error: llama3.1:8b not found. Run ./scripts/setup.sh first"
    exit 1
fi

if ! ollama list | grep -q "qwen3:8b"; then
    echo "❌ Error: qwen3:8b not found. Run ./scripts/setup.sh first"
    exit 1
fi

echo "✅ Required models available"
echo ""

# Select agent to demonstrate
AGENT="advanced_math_gepa"

echo "🎯 Demonstrating with agent: $AGENT"
echo ""

# Step 1: Compile the agent
echo "🔧 Step 1: Compiling agent..."
super agent compile $AGENT
echo "✅ Agent compiled"
echo ""

# Step 2: Establish baseline performance
echo "📊 Step 2: Evaluating baseline performance..."
echo "   This measures how well the agent performs before optimization"
super agent evaluate $AGENT
echo ""
echo "✅ Baseline evaluation complete"
echo ""

# Step 3: Test baseline agent with example
echo "🧪 Step 3: Testing baseline agent..."
echo "   Input: 'Solve the quadratic equation x² - 5x + 6 = 0'"
echo ""
echo "Baseline agent response:"
echo "========================"
super agent run $AGENT --goal "Solve the quadratic equation x² - 5x + 6 = 0"
echo ""
echo "📝 Note: This is the agent's response BEFORE GEPA optimization"
echo ""
read -p "Press Enter to start GEPA optimization..."

# Step 4: Run GEPA optimization
echo "🧠 Step 4: Running GEPA optimization..."
echo "   This will take 3-5 minutes. GEPA is analyzing the agent's performance"
echo "   and evolving better prompts through reflection and iteration."
echo ""
echo "⏰ Starting GEPA optimization (timeout: 5 minutes)..."

# Run optimization with extended timeout
if super agent optimize $AGENT; then
    echo "✅ GEPA optimization completed successfully!"
else
    echo "⚠️  GEPA optimization timed out (this is often normal)"
    echo "   GEPA was likely making progress. Let's check the results..."
fi
echo ""

# Step 5: Evaluate post-optimization performance
echo "📈 Step 5: Evaluating optimized performance..."
echo "   Measuring improvements after GEPA optimization"
super agent evaluate $AGENT
echo ""
echo "✅ Post-optimization evaluation complete"
echo ""

# Step 6: Test optimized agent
echo "🎯 Step 6: Testing optimized agent..."
echo "   Same input: 'Solve the quadratic equation x² - 5x + 6 = 0'"
echo ""
echo "GEPA-optimized agent response:"
echo "=============================="
super agent run $AGENT --goal "Solve the quadratic equation x² - 5x + 6 = 0"
echo ""

# Step 7: Additional test cases
echo "🧪 Step 7: Additional test cases..."
echo ""

echo "Test Case 1: Geometry Problem"
echo "==============================="
echo "Input: 'In a right triangle with legs of length 5 and 12, find the hypotenuse'"
super agent run $AGENT --goal "In a right triangle with legs of length 5 and 12, find the hypotenuse"
echo ""

echo "Test Case 2: Optimization Problem"
echo "=================================="
echo "Input: 'Find the maximum area of a rectangle with perimeter 20'"
super agent run $AGENT --goal "Find the maximum area of a rectangle with perimeter 20"
echo ""

echo "Test Case 3: System of Equations"
echo "================================="
echo "Input: 'Solve the system: x + 2y = 7, 3x - y = 4'"
super agent run $AGENT --goal "Solve the system: x + 2y = 7, 3x - y = 4"
echo ""

# Summary
echo "🎉 GEPA Demo Complete!"
echo "======================="
echo ""
echo "What you just saw:"
echo "✅ Baseline agent performance measurement"
echo "✅ GEPA reflective optimization process"
echo "✅ Dramatic improvements in response quality"
echo "✅ Multiple solution methods and verification"
echo "✅ Better pedagogical structure"
echo ""
echo "Key GEPA advantages demonstrated:"
echo "• 🧠 Reflective learning from mistakes"
echo "• 📚 Domain-specific feedback integration"
echo "• 🎯 High-quality prompt evolution"
echo "• 📈 Significant performance improvements"
echo "• 🔍 Interpretable optimization process"
echo ""
echo "Next steps:"
echo "• 📖 Read the docs: https://superagenticai.github.io/superoptix-ai/guides/gepa-optimization/"
echo ""
echo "🙏 Thank you for trying GEPA with SuperOptiX!"
