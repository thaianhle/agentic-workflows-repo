"""
MCP Server for Browser Automation with Playwright
Allows AI to control browser, navigate pages, click elements, take screenshots
"""
from mcp.server.fastmcp import FastMCP
from playwright.async_api import async_playwright, Browser, Page, Playwright
from typing import Optional
import asyncio

# Create MCP server
mcp = FastMCP("browser-automation")

# Global browser state
_playwright: Optional[Playwright] = None
_browser: Optional[Browser] = None
_page: Optional[Page] = None


async def ensure_browser():
    """Ensure browser is initialized"""
    global _playwright, _browser, _page
    
    if _page is not None:
        return _page
    
    if _playwright is None:
        _playwright = await async_playwright().start()
    
    if _browser is None:
        _browser = await _playwright.chromium.launch(headless=False)
    
    if _page is None:
        _page = await _browser.new_page()
    
    return _page


@mcp.tool()
async def navigate(url: str) -> str:
    """Navigate browser to a URL.
    
    Args:
        url: The URL to navigate to (e.g., "http://localhost:8000")
    """
    page = await ensure_browser()
    await page.goto(url)
    return f"✓ Navigated to {url}"


@mcp.tool()
async def click(selector: str) -> str:
    """Click an element on the page.
    
    Args:
        selector: CSS selector for the element to click (e.g., "button.submit", "#login-btn")
    """
    page = await ensure_browser()
    await page.click(selector)
    return f"✓ Clicked element: {selector}"


@mcp.tool()
async def fill(selector: str, text: str) -> str:
    """Fill a form field with text.
    
    Args:
        selector: CSS selector for the input field
        text: Text to fill into the field
    """
    page = await ensure_browser()
    await page.fill(selector, text)
    return f"✓ Filled '{selector}' with text"


@mcp.tool()
async def screenshot(path: str = "screenshot.png") -> str:
    """Take a screenshot of the current page.
    
    Args:
        path: File path to save the screenshot (default: "screenshot.png")
    """
    page = await ensure_browser()
    await page.screenshot(path=path)
    return f"✓ Screenshot saved to {path}"


@mcp.tool()
async def get_text(selector: str) -> str:
    """Get text content from an element.
    
    Args:
        selector: CSS selector for the element
    """
    page = await ensure_browser()
    text = await page.text_content(selector)
    return text or ""


@mcp.tool()
async def evaluate(script: str) -> str:
    """Execute JavaScript in the browser.
    
    Args:
        script: JavaScript code to execute
    """
    page = await ensure_browser()
    result = await page.evaluate(script)
    return str(result)


@mcp.tool()
async def wait_for_selector(selector: str, timeout: int = 5000) -> str:
    """Wait for an element to appear on the page.
    
    Args:
        selector: CSS selector to wait for
        timeout: Maximum time to wait in milliseconds (default: 5000)
    """
    page = await ensure_browser()
    await page.wait_for_selector(selector, timeout=timeout)
    return f"✓ Element '{selector}' appeared"


@mcp.tool()
async def go_back() -> str:
    """Navigate back in browser history."""
    page = await ensure_browser()
    await page.go_back()
    return "✓ Navigated back"


@mcp.tool()
async def go_forward() -> str:
    """Navigate forward in browser history."""
    page = await ensure_browser()
    await page.go_forward()
    return "✓ Navigated forward"


@mcp.tool()
async def reload() -> str:
    """Reload the current page."""
    page = await ensure_browser()
    await page.reload()
    return "✓ Page reloaded"


@mcp.tool()
async def get_url() -> str:
    """Get the current page URL."""
    page = await ensure_browser()
    return page.url


@mcp.tool()
async def close_browser() -> str:
    """Close the browser."""
    global _browser, _page, _playwright
    
    if _page:
        await _page.close()
        _page = None
    
    if _browser:
        await _browser.close()
        _browser = None
    
    if _playwright:
        await _playwright.stop()
        _playwright = None
    
    return "✓ Browser closed"


@mcp.resource("browser://status")
def browser_status() -> str:
    """Get current browser status."""
    if _page is None:
        return "Browser not initialized"
    return f"Browser active at: {_page.url if _page else 'N/A'}"


# Cleanup on shutdown
@mcp.on_shutdown
async def cleanup():
    """Cleanup browser resources on shutdown"""
    await close_browser()
