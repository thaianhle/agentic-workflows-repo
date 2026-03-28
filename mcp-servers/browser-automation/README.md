# Browser Automation MCP Server

MCP Server for browser automation using Playwright. Allows AI agents to control browsers, navigate pages, interact with elements, and take screenshots.

## Installation

```bash
cd .kiro/mcp-servers/browser-automation
uv sync
uv run playwright install chromium
```

## Configuration

Add to `~/.kiro/settings/mcp.json`:

```json
{
  "mcpServers": {
    "browser-automation": {
      "command": "uv",
      "args": [
        "run",
        "--directory",
        "C:/Users/Administor/openempa/.kiro/mcp-servers/browser-automation",
        "mcp",
        "run",
        "server.py"
      ],
      "disabled": false,
      "autoApprove": [
        "navigate",
        "click",
        "screenshot",
        "get_text",
        "fill"
      ]
    }
  }
}
```

## Available Tools

### Navigation
- `navigate(url)` - Navigate to URL
- `go_back()` - Go back in history
- `go_forward()` - Go forward in history
- `reload()` - Reload current page
- `get_url()` - Get current URL

### Interaction
- `click(selector)` - Click element
- `fill(selector, text)` - Fill form field
- `get_text(selector)` - Get element text
- `wait_for_selector(selector, timeout)` - Wait for element

### Utilities
- `screenshot(path)` - Take screenshot
- `evaluate(script)` - Execute JavaScript
- `close_browser()` - Close browser

### Resources
- `browser://status` - Get browser status

## Usage Examples

### Example 1: Navigate and Screenshot
```
User: "Open http://localhost:8000 and take a screenshot"

Agent will:
1. navigate(url="http://localhost:8000")
2. screenshot(path="empa-home.png")
```

### Example 2: Navigate to Notes Page
```
User: "Go to localhost:8000 and click on the notes link"

Agent will:
1. navigate(url="http://localhost:8000")
2. click(selector="a[href='/notes']")
3. screenshot(path="notes-page.png")
```

### Example 3: Fill Form
```
User: "Fill the search box with 'test' and submit"

Agent will:
1. fill(selector="input[name='search']", text="test")
2. click(selector="button[type='submit']")
```

## Testing

Test with MCP Inspector:
```bash
cd .kiro/mcp-servers/browser-automation
uv run mcp dev server.py
```

Open http://localhost:5173 to test tools interactively.

## Troubleshooting

### Browser not opening
```bash
# Install Playwright browsers
uv run playwright install chromium
```

### Server not showing in Kiro
- Check paths in mcp.json are absolute
- Restart Kiro completely
- Check logs for errors

### Tools not working
- Ensure browser is initialized (first tool call initializes it)
- Check CSS selectors are correct
- Use `wait_for_selector` before clicking dynamic elements
