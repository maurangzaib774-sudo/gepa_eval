# 🚀 GEPA Quick Start Guide

Get GEPA running in under 5 minutes and see dramatic AI agent improvements!

## Prerequisites

- Python 3.11+
- 16GB+ RAM (recommended)
- Internet connection for model downloads

## Option 1: Automated Setup (Recommended)

```bash
# Clone and auto-setup
git clone https://github.com/SuperagenticAI/gepa_eval.git
cd gepa_eval
./scripts/setup.sh

# Run the complete demo
./scripts/run_demo.sh
```

## Option 2: Manual Setup (Beter Control)

### Step 1: Environment Setup

```bash
# Create virtual environment
python3 -m venv .venv
source .venv/bin/activate

# Install dependencies
pip install -r requirements.txt
pip install -e ..  # SuperOptiX in development mode
```

### Step 2: Install Ollama and Models

```bash
# Install Ollama (macOS)
brew install ollama

# Install required models
ollama pull llama3.1:8b      # Main processing
ollama pull qwen3:8b         # GEPA reflection
ollama pull llama3.2:1b      # Lightweight testing
```

### Step 3: Navigate to Project

```bash
cd gepa_eval  # Enter SuperOptiX project directory
```

## Quick Demo

```bash
# 1. Compile the advanced math agent
super agent compile advanced_math_gepa

# 2. Test baseline performance
super agent run advanced_math_gepa --goal "Solve x² - 5x + 6 = 0"

# 3. Run GEPA optimization (3-5 minutes)
super agent optimize advanced_math_gepa

# 4. Test optimized performance
super agent run advanced_math_gepa --goal "Solve x² - 5x + 6 = 0"
```

## What You'll See

### Before GEPA
```
Input: "Solve x² - 5x + 6 = 0"
Output: "Using the quadratic formula: x = 2 or x = 3"
```

### After GEPA
```
Input: "Solve x² - 5x + 6 = 0"
Output: "**Method 1: Factoring**
Step 1: Look for two numbers that multiply to 6 and add to -5
These numbers are -2 and -3
Factor: (x - 2)(x - 3) = 0
Solutions: x = 2 or x = 3

**Method 2: Quadratic Formula**
For ax² + bx + c = 0, x = (-b ± √(b²-4ac)) / 2a
Here: a=1, b=-5, c=6
x = (5 ± √(25-24)) / 2 = (5 ± 1) / 2
x = 3 or x = 2

**Verification:**
x = 2: (2)² - 5(2) + 6 = 4 - 10 + 6 = 0 ✓
x = 3: (3)² - 5(3) + 6 = 9 - 15 + 6 = 0 ✓"
```


## Troubleshooting

### GEPA Timeout (Normal)
```
Error: Command timed out after 2m 0.0s
```
**Solution**: This is normal! GEPA needs 3-5 minutes.
```bash
super agent optimize advanced_math_gepa --timeout 300
```

### Model Not Found
```bash
# Install missing models
ollama pull llama3.1:8b
ollama pull qwen3:8b
```

### Memory Issues
```bash
# Use lighter configuration
# Edit agent playbook: auto: light, reflection_minibatch_size: 2
```

## Next Steps

- 📖 Read full documentation: [GEPA Optimization Guide](https://superagenticai.github.io/superoptix-ai/guides/gepa-optimization/)

## Support

- 📚 Documentation: https://superagenticai.github.io/superoptix-ai/guides/gepa-optimization/
- 🐛 Issues: https://github.com/SuperagenticAI/gepa_eval/issues

**Ready to see GEPA magic?** Run `./scripts/run_demo.sh` now! ✨
