# Create MCP Server

Automates the creation of Model Context Protocol (MCP) servers using Python and the official MCP SDK, following best practices and standardized structure.

## Purpose

This skill guides you through building custom MCP servers that expose tools, resources, and prompts to AI models. It ensures proper Python SDK usage, type safety, error handling, and integration with AI IDE agents.

## When to Use

- Need to expose custom APIs or data sources to AI models
- Want to create reusable tools for AI agents
- Building integrations with databases, file systems, or external services
- Extending AI capabilities with domain-specific functionality
- Creating server-side automation that AI can control

## Key Capabilities

- Interactive MCP server information gathering
- Automated project scaffolding with proper structure
- Python SDK setup with FastMCP
- Tool, resource, and prompt registration
- Type-safe function definitions
- Error handling patterns
- Git commit and MCP configuration generation

## Workflow

### Step 1: Gather Server Information

Ask the user for essential details:

**Required:**
- **Server name** (kebab-case, e.g., `database-query-server`)
- **Purpose** (what the server does)
- **Tools** (list of functions to expose)
  - Tool name
  - Description
  - Input parameters with types
  - Return type
- **Resources** (optional - readable data endpoints)
- **Prompts** (optional - reusable prompt templates)

**Optional:**
- External dependencies (APIs, databases, etc.)
- Authentication requirements
- State management needs

### Step 2: Create Project Structure

```bash
# Create server directory
mkdir -p agentic-workflows-repo/mcp-servers/{server-name}
cd agentic-workflows-repo/mcp-servers/{server-name}

# Initialize Python project with uv
uv init --python 3.11

# Install MCP SDK
uv add mcp

# Add additional dependencies if needed
uv add playwright  # example
```

### Step 3: Create pyproject.toml

```toml
[project]
name = "{server-name}"
version = "0.1.0"
description = "{Server purpose}"
requires-python = ">=3.11"
dependencies = [
    "mcp>=1.5.0",
    # Add other dependencies
]

[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"
```

### Step 4: Generate server.py

Use this template structure:

```python
"""
MCP Server for {Server Purpose}
{Detailed description}
"""
from mcp.server.fastmcp import FastMCP
from typing import Optional
# Import other dependencies

# Create MCP server
mcp = FastMCP("{server-name}")

# Global state (if needed)
_state: Optional[dict] = None


@mcp.tool()
async def tool_name(param1: str, param2: int = 10) -> dict:
    """
    Tool description that the AI model will see.
    
    Args:
        param1: Description of first parameter
        param2: Description of second parameter (default: 10)
    
    Returns:
        Dictionary with result data
    """
    # Validate inputs
    if not param1:
        raise ValueError("param1 cannot be empty")
    
    # Implementation
    result = {"status": "success", "data": param1}
    return result


@mcp.resource("resource://path")
def get_resource() -> str:
    """
    Resource description.
    Returns readable data as string.
    """
    return "Resource content"


@mcp.resource("resource://path/{item_id}")
def get_resource_by_id(item_id: int) -> str:
    """
    Get specific resource by ID.
    
    Args:
        item_id: Integer ID of the resource
    """
    return f"Resource {item_id} content"


# Cleanup on shutdown (if needed)
@mcp.on_shutdown
async def cleanup():
    """Cleanup resources on shutdown"""
    global _state
    _state = None
```

### Step 5: Create README.md

```markdown
# {Server Name}

{Server purpose and description}

## Installation

\`\`\`bash
cd agentic-workflows-repo/mcp-servers/{server-name}
uv sync
\`\`\`

## Configuration

Add to your IDE's MCP config:

\`\`\`json
{
  "mcpServers": {
    "{server-name}": {
      "command": "uv",
      "args": [
        "run",
        "--directory",
        "/absolute/path/to/agentic-workflows-repo/mcp-servers/{server-name}",
        "python",
        "server.py"
      ]
    }
  }
}
\`\`\`

## Tools

### tool_name

{Tool description}

**Parameters:**
- \`param1\` (string): {Description}
- \`param2\` (int, optional): {Description}

**Returns:** {Return type and description}

## Resources

### resource://path

{Resource description}

## Testing

\`\`\`bash
# Test with MCP inspector
uv run mcp dev server.py
\`\`\`
```

### Step 6: Test the Server

```bash
# Run MCP inspector to test tools
cd agentic-workflows-repo/mcp-servers/{server-name}
uv run mcp dev server.py
```

This opens a browser interface to test all tools and resources.

### Step 7: Commit to Repository

```bash
cd agentic-workflows-repo
git add mcp-servers/{server-name}/
git commit -m "Add {server-name} MCP server"
git push origin master
```

### Step 8: Install to Project

```bash
# Install to current project
cd agentic-workflows-repo
./install.sh --ide kiro --local --force
# or
./install.sh --ide qoder --local --force
```

Then add MCP configuration to `.kiro/settings/mcp.json` or `.qoder/settings/mcp.json`.

## Python SDK Best Practices

### Type Hints are Required

```python
# ✓ GOOD - Type hints present
@mcp.tool()
async def search(query: str, limit: int = 10) -> list[dict]:
    """Search with query and limit."""
    return [{"result": query}]

# ✗ BAD - Missing type hints
@mcp.tool()
async def search(query, limit=10):
    """Search with query and limit."""
    return [{"result": query}]
```

### Docstrings are Tool Descriptions

```python
# ✓ GOOD - Clear, detailed docstring
@mcp.tool()
async def send_email(to: str, subject: str, body: str) -> dict:
    """
    Send an email to a recipient.
    
    Args:
        to: Email address of the recipient (e.g., user@example.com)
        subject: Email subject line
        body: Email body content (plain text)
    
    Returns:
        Dictionary with 'status' and 'message_id' keys
    """
    pass

# ✗ BAD - Vague docstring
@mcp.tool()
async def send_email(to: str, subject: str, body: str) -> dict:
    """Send email."""
    pass
```

### Error Handling

```python
# ✓ GOOD - Raise ValueError for validation errors
@mcp.tool()
async def divide(a: float, b: float) -> float:
    """Divide two numbers."""
    if b == 0:
        raise ValueError("Cannot divide by zero")
    return a / b

# ✓ GOOD - Return structured error info
from pydantic import BaseModel

class Result(BaseModel):
    success: bool
    data: Optional[dict] = None
    error: Optional[str] = None

@mcp.tool()
async def process(data: str) -> Result:
    """Process data."""
    try:
        result = {"processed": data}
        return Result(success=True, data=result)
    except Exception as e:
        return Result(success=False, error=str(e))
```

### Use Pydantic for Complex Returns

```python
from pydantic import BaseModel

class SearchResult(BaseModel):
    id: int
    title: str
    score: float
    found: bool

@mcp.tool()
async def search(query: str) -> list[SearchResult]:
    """
    Search for items matching query.
    
    Returns:
        List of search results with id, title, score, and found status
    """
    return [
        SearchResult(id=1, title="Result 1", score=0.95, found=True),
        SearchResult(id=2, title="Result 2", score=0.87, found=True),
    ]
```

### Resource URI Templates

```python
# Static resource
@mcp.resource("data://all")
def get_all_data() -> str:
    """Get all data."""
    return "All data content"

# Dynamic resource with parameter
@mcp.resource("data://item/{item_id}")
def get_item(item_id: int) -> str:
    """
    Get specific item by ID.
    
    Args:
        item_id: Integer ID of the item
    """
    return f"Item {item_id} content"

# Multiple parameters
@mcp.resource("data://user/{user_id}/post/{post_id}")
def get_user_post(user_id: int, post_id: int) -> str:
    """Get specific post from specific user."""
    return f"User {user_id}, Post {post_id}"
```

### State Management

```python
from typing import Optional

# Global state
_connection: Optional[object] = None

async def ensure_connection():
    """Ensure connection is initialized."""
    global _connection
    if _connection is None:
        _connection = await create_connection()
    return _connection

@mcp.tool()
async def query(sql: str) -> list[dict]:
    """Execute SQL query."""
    conn = await ensure_connection()
    return await conn.execute(sql)

@mcp.on_shutdown
async def cleanup():
    """Cleanup on shutdown."""
    global _connection
    if _connection:
        await _connection.close()
        _connection = None
```

## Examples

### Example 1: Database Query Server

**User:** "Create an MCP server for SQLite database queries"

**Agent workflow:**
1. Gather info:
   - Name: `sqlite-query-server`
   - Purpose: Execute SQL queries on SQLite databases
   - Tools: `execute_query`, `list_tables`, `get_schema`
2. Create project structure
3. Generate server.py with:
   - Connection management
   - SQL execution with parameterization
   - Error handling for SQL errors
4. Add dependencies: `uv add aiosqlite`
5. Test with MCP inspector
6. Commit and push
7. Generate MCP config snippet

### Example 2: File System Server

**User:** "Create a server to read and write files safely"

**Agent workflow:**
1. Gather info:
   - Name: `safe-file-server`
   - Purpose: Safe file operations with sandboxing
   - Tools: `read_file`, `write_file`, `list_directory`
   - Resources: `file://{path}` for reading
2. Create project with path validation
3. Implement sandboxing (restrict to specific directories)
4. Add error handling for permissions
5. Test and commit

### Example 3: API Integration Server

**User:** "Create a server to call our internal REST API"

**Agent workflow:**
1. Gather info:
   - Name: `internal-api-server`
   - Purpose: Call internal REST API endpoints
   - Tools: `get_user`, `create_order`, `update_status`
   - Auth: API key from environment variable
2. Add dependencies: `uv add httpx`
3. Implement HTTP client with auth
4. Add retry logic and error handling
5. Test and commit

## Best Practices

- Always use Python 3.11+ for best compatibility
- Use `uv` for dependency management (faster, more reliable)
- Include type hints on all parameters and returns
- Write detailed docstrings - they become tool descriptions
- Use Pydantic models for complex return types
- Raise `ValueError` for validation errors
- Implement proper cleanup in `@mcp.on_shutdown`
- Test with `uv run mcp dev server.py` before committing
- Keep tools focused - one tool does one thing well
- Use resources for read-only data, tools for actions
- Document all tools in README.md
- Include configuration examples in README.md

## Notes

- MCP servers communicate over stdio (stdin/stdout)
- FastMCP handles all protocol boilerplate automatically
- Type hints are used to generate JSON schemas for the AI
- The AI model sees docstrings as tool descriptions
- Resources are for readable data, tools are for actions
- Prompts are reusable templates the AI can invoke
- Use `async def` for tools that do I/O operations
- Use `def` for simple synchronous tools
- The MCP Inspector (`mcp dev`) is essential for testing
- Servers are spawned as subprocesses by the IDE
- For remote/multi-client access, use SSE transport instead of stdio
- Always validate and sanitize user inputs in tools
- Consider rate limiting for expensive operations
- Log errors but don't expose sensitive data in error messages
