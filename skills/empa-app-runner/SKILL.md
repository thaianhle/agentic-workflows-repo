---
name: empa-app-runner
description: Automatically run Empa app (uv run app.py) and open browser to localhost for UI verification with screenshot capability
license: MIT
allowed-tools:
- bash_tool
- file_read
metadata:
  category: automation
  complexity: intermediate
  related-skill: ui-ux-constitution-empathy-app
  examples: ../../examples/empa-app-runner/examples.md
---

# Empa App Runner & Browser Automation

## 🎯 Purpose
Automatically run the Empa application and open browser for UI development and verification using Browser Agent.

## 🧠 Core Workflow

### When User Says:
- "Run the Empa app"
- "Start dev server"
- "Open localhost"
- "Test the UI"
- "Screenshot the interface"

### Agent Should:
1. **Run App:** `cd app && uv run app.py`
2. **Wait:** For server initialization (look for "🚀 Empa")
3. **Open Browser:** Use `/browser` command to open localhost
4. **Verify:** Take screenshot and confirm UI loads correctly

## 📋 Execution Template

```bash
# Step 1: Navigate to app directory
cd /c/Users/Administor/openempa/app

# Step 2: Run Empa app
uv run app.py

# Expected output:
# ==================================================
# 🚀 Empa — DEV/PROD  
# 🌐 http://localhost:8000
# ==================================================
```

```
# Step 3: Use Browser Agent (after server starts)
/browser Open http://localhost:8000 and verify the UI is loading correctly
```

```
# Step 4: Capture and verify
/browser Take a screenshot of http://localhost:8000 and check if elements are visible
```

## 🔧 Available Tools

- **bash_tool** - Execute commands, run app, open browser
- **file_read** - Check config.py for port settings
- **Browser Agent** - Built-in Qoder capability for web automation

## 🎨 Integration with Design System

When verifying UI, also validate against:
- **UI/UX Constitution** - Check theme variables usage
- **Color Compliance** - No hardcoded white/black colors
- **Structure** - Proper app wrapper and card-theme containers

## ⚙️ Configuration

**Default Port:** 8000 (NiceGUI/FastAPI)  
**Vite Dev:** 5174 (if separate)  
**Browser:** Thorium preferred

## 📝 Quick Usage

**User:** "Run Empa app and show me the UI"

**Agent:**
1. Execute `cd app && uv run app.py`
2. Wait for success message
3. Use `/browser http://localhost:8000`
4. Report: "✅ App running at http://localhost:8000"

## 🚨 Troubleshooting

**Port in use?** → Kill existing process or use different port  
**Browser won't open?** → Use explicit Thorium path  
**Vite not found?** → Build frontend first: `npm run build`

---

**Examples:** See `examples/empa-app-runner/examples.md` for detailed patterns  
**Related:** `ui-ux-constitution-empathy-app` for design validation
