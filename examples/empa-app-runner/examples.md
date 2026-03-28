# Empa App Runner - Real World Examples

## 🎯 Purpose
Complete working examples of running Empa app and automating browser interactions.

---

## ✅ Example 1: Basic App Launch

### User Request
"Run the Empa app so I can test it"

### Agent Execution

**Step 1: Run App**
```bash
cd /c/Users/Administor/openempa/app
uv run app.py
```

**Expected Output:**
```
==================================================
🚀 Empa — DEV
🌐 http://localhost:8000
==================================================
```

**Step 2: Open Browser**
```
/browser Open http://localhost:8000 and confirm the UI loads correctly
```

**Browser Agent Response:**
```
✅ Successfully opened http://localhost:8000
✅ Page loaded with Empa interface
✅ Vite app container is visible
✅ No console errors detected
```

**Step 3: Report to User**
```
✅ Empa app is running at http://localhost:8000
✅ Browser opened successfully
✅ UI appears to be loading correctly

The app is ready for testing!
```

---

## ✅ Example 2: UI Verification with Screenshot

### User Request
"Check if the Notes page follows our design system guidelines"

### Agent Execution

**Step 1: Ensure App is Running**
```bash
# Check if port 8000 is in use
netstat -ano | findstr :8000

# If not running, start app
cd /c/Users/Administor/openempa/app
uv run app.py
```

**Step 2: Navigate to Notes Page**
```
/browser Navigate to http://localhost:8000/notes and take a screenshot
```

**Step 3: Analyze Against UI/UX Constitution**
```
/browser Analyze this page against the UI/UX Constitution skill:
- Check if colors use theme variables (not hardcoded)
- Verify card-theme class on containers
- Confirm text-gradient-header for titles
- Check for animate-slide-in-up animation
```

**Browser Agent Analysis:**
```
Screenshot captured successfully.

Analysis Results:
✅ CORRECT: App wrapper uses bg-gradient-theme
✅ CORRECT: Cards use card-theme class
✅ CORRECT: Title uses text-gradient-header
✅ CORRECT: Body text uses text-theme
❌ ISSUE: Found hardcoded text-slate-800 in metadata section
   → Should use text-theme-secondary instead

Overall Compliance: 80% (4/5 checks passed)
```

**Step 4: Provide Fix Suggestions**
```tsx
// ❌ Current (incorrect)
<p className="text-slate-800">{metadata}</p>

// ✅ Corrected
<p className="text-theme-secondary">{metadata}</p>
```

---

## ✅ Example 3: Development Workflow with Live Reload

### User Request
"I just updated the theme colors, let me see them live"

### Agent Execution

**Step 1: Check Current State**
```bash
# Check if app is already running
tasklist | findstr "python.*app.py"
```

**Step 2A: If App Running - Just Refresh**
```
/browser Refresh http://localhost:8000 and wait 2 seconds for changes to load
```

**Step 2B: If App Not Running - Start It**
```bash
cd /c/Users/Administor/openempa/app
uv run app.py
```

Then:
```
/browser Open http://localhost:8000
```

**Step 3: Verify Changes**
```
/browser Take a screenshot and compare with previous version if available
```

**Report:**
```
✅ Theme changes are now visible
✅ New color palette applied successfully
✅ All pages reflecting updated theme

Screenshot saved for reference.
```

---

## ✅ Example 4: Multi-Page Testing

### User Request
"Test all main pages to ensure they follow the design system"

### Agent Execution

**Step 1: Define Pages to Test**
```python
pages = [
    "/",
    "/notes",
    "/news", 
    "/shop",
    "/stats"
]
```

**Step 2: Automated Testing Loop**
```
For each page in pages:
  1. Navigate to page
  2. Take screenshot
  3. Validate UI/UX Constitution compliance
  4. Record results
```

**Implementation:**
```bash
# Start app if needed
cd /c/Users/Administor/openempa/app
uv run app.py
```

```
/browser Visit these pages one by one and create a compliance report:
1. http://localhost:8000/
2. http://localhost:8000/notes
3. http://localhost:8000/news
4. http://localhost:8000/shop
5. http://localhost:8000/stats

For each page, check:
- Uses bg-gradient-theme for wrapper
- Uses card-theme for containers  
- Uses text-gradient-header for titles
- Has animate-slide-in-up animation
- No hardcoded white/black colors
```

**Step 3: Generate Report**
```
## UI/UX Constitution Compliance Report

| Page | Status | Issues | Score |
|------|--------|--------|-------|
| / | ✅ Pass | None | 100% |
| /notes | ⚠️ Partial | text-slate-800 found | 80% |
| /news | ✅ Pass | None | 100% |
| /shop | ❌ Fail | Multiple hardcoded colors | 60% |
| /stats | ✅ Pass | None | 100% |

Overall Compliance: 88%

Recommendations:
1. Fix /notes page - Replace text-slate-800 with text-theme-secondary
2. Refactor /shop page - Replace all hardcoded colors with theme variables
```

---

## ✅ Example 5: Opening in Specific Browser (Thorium)

### User Request
"Open the app in Thorium browser"

### Agent Execution

**Step 1: Find Thorium Installation**
```bash
# Common Thorium paths
THORIUM_PATHS = [
    "C:\\Program Files\\Thorium\\thorium.exe",
    "C:\\Program Files (x86)\\Thorium\\thorium.exe",
    "%LOCALAPPDATA%\\Thorium\\Application\\thorium.exe"
]
```

**Step 2: Run App**
```bash
cd /c/Users/Administor/openempa/app
uv run app.py
```

**Step 3: Open in Thorium**
```bash
# Windows
start "" "C:\Program Files\Thorium\thorium.exe" "http://localhost:8000"

# Or using full path
& "C:\Program Files\Thorium\thorium.exe" "http://localhost:8000"
```

**Alternative: Using Browser Agent**
If Qoder Browser Agent supports custom browser:
```
/browser Open http://localhost:8000 using Thorium browser
```

**Report:**
```
✅ Empa app running at http://localhost:8000
✅ Opened in Thorium browser
✅ Ready for testing
```

---

## ✅ Example 6: Automated Testing Script

### Advanced: Python Automation Script

Create `.qoder/skills/empa-app-runner/test_ui.py`:

```python
#!/usr/bin/env python3
"""
Automated UI Testing for Empa App
Uses Playwright for browser automation
"""

import subprocess
import time
from playwright.sync_api import sync_playwright

def run_empa_app():
    """Start Empa app in background"""
    process = subprocess.Popen(
        ["uv", "run", "app.py"],
        cwd="c:/Users/Administor/openempa/app",
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE
    )
    time.sleep(3)  # Wait for server to start
    return process

def test_ui_compliance():
    """Test UI compliance using automated browser"""
    with sync_playwright() as p:
        # Launch browser (Thorium via Chromium)
        browser = p.chromium.launch(headless=False)
        page = browser.new_page()
        
        # Navigate to app
        page.goto("http://localhost:8000")
        page.wait_for_load_state("networkidle")
        
        # Take screenshot
        page.screenshot(path="screenshot_home.png")
        
        # Check for required elements
        checks = {
            "app_wrapper": page.query_selector(".bg-gradient-theme"),
            "cards": page.query_selector(".card-theme"),
            "gradient_header": page.query_selector(".text-gradient-header"),
            "animation": page.query_selector(".animate-slide-in-up")
        }
        
        # Report results
        print("\n## UI Compliance Check\n")
        for element, found in checks.items():
            status = "✅" if found else "❌"
            print(f"{status} {element}: {'Found' if found else 'Missing'}")
        
        # Check for forbidden colors
        hardcoded_colors = page.evaluate("""
            () => {
                const elements = document.querySelectorAll('*');
                const forbidden = [];
                
                elements.forEach(el => {
                    const style = window.getComputedStyle(el);
                    const color = style.color;
                    const bg = style.backgroundColor;
                    
                    // Check for pure white/black
                    if (color === 'rgb(0, 0, 0)' || color === 'rgb(255, 255, 255)') {
                        forbidden.push({ element: el.tagName, property: 'color', value: color });
                    }
                    if (bg === 'rgb(0, 0, 0)' || bg === 'rgb(255, 255, 255)') {
                        forbidden.push({ element: el.tagName, property: 'background', value: bg });
                    }
                });
                
                return forbidden;
            }
        """)
        
        if hardcoded_colors:
            print(f"\n❌ Found {len(hardcoded_colors)} hardcoded colors:")
            for item in hardcoded_colors[:5]:  # Show first 5
                print(f"   - {item['element']}: {item['property']} = {item['value']}")
        else:
            print("\n✅ No hardcoded colors found!")
        
        browser.close()
        return len(hardcoded_colors) == 0

if __name__ == "__main__":
    try:
        # Start app
        print("🚀 Starting Empa app...")
        app_process = run_empa_app()
        
        # Run tests
        print("🔍 Running UI compliance tests...")
        passed = test_ui_compliance()
        
        # Cleanup
        app_process.terminate()
        
        if passed:
            print("\n✅ All tests passed!")
        else:
            print("\n❌ Some issues found - see details above")
            
    except Exception as e:
        print(f"\n❌ Test failed with error: {e}")
```

**Usage:**
```bash
# Run automated test script
python .qoder/skills/empa-app-runner/test_ui.py
```

---

## 📋 Quick Reference

### Basic Commands

```bash
# Start app
cd app && uv run app.py

# Check if running
netstat -ano | findstr :8000

# Kill existing process
taskkill /F /IM python.exe /FI "WINDOWTITLE eq *app.py*"

# Open in default browser
start "" "http://localhost:8000"

# Open in Thorium
start "" "C:\Program Files\Thorium\thorium.exe" "http://localhost:8000"
```

### Browser Agent Commands

```
/browser Open http://localhost:8000
/browser Take a screenshot
/browser Check if UI follows design guidelines
/browser Click on the Notes navigation link
/browser Extract all text from the current page
```

### Validation Checklist

After running app:
- [ ] Server started without errors
- [ ] Port 8000 is listening
- [ ] Browser opened successfully
- [ ] Page loads without console errors
- [ ] UI elements visible
- [ ] Design system compliance checked (optional)

---

**Last Updated:** 2026-03-28  
**Used By:** `.qoder/skills/empa-app-runner/` and `.kiro/skills/empa-app-runner/`
