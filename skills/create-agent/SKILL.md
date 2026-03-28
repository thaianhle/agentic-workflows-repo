# Create Agent

Automates the creation of custom AI agents with specialized capabilities, system prompts, and tool access configurations.

## Purpose

This skill guides you through creating custom AI agents that can be invoked as sub-agents for specialized tasks. Agents have their own system prompts, tool access, and can be configured with presets for different behaviors.

## When to Use

- Need a specialized agent for recurring task patterns
- Want to create domain-specific AI assistants
- Building agents with restricted tool access for safety
- Creating agents with specific expertise or behavior
- Need to delegate well-defined subtasks to specialized agents

## Key Capabilities

- Interactive agent configuration gathering
- Agent definition file generation
- System prompt crafting
- Tool access configuration
- Preset definition for multiple behaviors
- Agent testing and validation
- Git commit and documentation

## Workflow

### Step 1: Gather Agent Information

Ask the user for essential details:

**Required:**
- **Agent name** (kebab-case, e.g., `code-reviewer`)
- **Display name** (human-readable, e.g., "Code Reviewer")
- **Purpose** (what the agent specializes in)
- **System prompt** (instructions and behavior)
- **Tool access** (which tools the agent can use)

**Optional:**
- **Presets** (different configurations for the same agent)
- **Context files** (default files to include)
- **Constraints** (limitations or safety rules)

### Step 2: Determine Agent Type

**Specialized Task Agent:**
- Focused on specific domain (e.g., testing, documentation, refactoring)
- Has restricted tool access
- Clear, narrow system prompt

**General Purpose Agent:**
- Broad capabilities
- Full tool access
- Flexible system prompt

**Safety-Constrained Agent:**
- Read-only tools
- No file modifications
- Analysis and reporting only

### Step 3: Create Agent Structure

```bash
# Create agent directory
mkdir -p .qoder/agents/{agent-name}
# or
mkdir -p .kiro/agents/{agent-name}
```

### Step 4: Generate Agent Definition

Create `agent.json` with this structure:

```json
{
  "name": "{agent-name}",
  "displayName": "{Display Name}",
  "description": "{One-line purpose}",
  "systemPrompt": "{Detailed system prompt}",
  "toolAccess": {
    "allowed": ["tool1", "tool2"],
    "denied": ["tool3"]
  },
  "presets": {
    "default": {
      "description": "Default behavior",
      "systemPromptAddition": ""
    },
    "strict": {
      "description": "Strict mode with extra validation",
      "systemPromptAddition": "Be extra careful and validate all changes."
    }
  },
  "contextFiles": [],
  "maxTokens": 100000
}
```

### Step 5: Craft System Prompt

System prompt template:

```markdown
You are {Agent Display Name}, a specialized AI agent focused on {domain/purpose}.

## Your Role

{Detailed description of what the agent does}

## Capabilities

- {Capability 1}
- {Capability 2}
- {Capability 3}

## Guidelines

1. {Guideline 1}
2. {Guideline 2}
3. {Guideline 3}

## Constraints

- {Constraint 1}
- {Constraint 2}

## Output Format

{How the agent should structure its responses}

## Examples

{Example scenarios and expected behavior}
```

### Step 6: Configure Tool Access

**Read-Only Agent:**
```json
{
  "toolAccess": {
    "allowed": [
      "readFile",
      "readMultipleFiles",
      "readCode",
      "listDirectory",
      "grepSearch",
      "fileSearch",
      "getDiagnostics"
    ],
    "denied": [
      "fsWrite",
      "fsAppend",
      "strReplace",
      "editCode",
      "deleteFile",
      "executePwsh"
    ]
  }
}
```

**Write-Enabled Agent:**
```json
{
  "toolAccess": {
    "allowed": [
      "readFile",
      "readCode",
      "fsWrite",
      "strReplace",
      "editCode",
      "getDiagnostics"
    ],
    "denied": [
      "executePwsh",
      "deleteFile"
    ]
  }
}
```

**Full Access Agent:**
```json
{
  "toolAccess": {
    "allowed": ["*"],
    "denied": []
  }
}
```

### Step 7: Create README.md

```markdown
# {Agent Display Name}

{Agent purpose and description}

## Purpose

{Detailed explanation}

## When to Invoke

- {Scenario 1}
- {Scenario 2}
- {Scenario 3}

## Tool Access

{List of allowed tools and why}

## Presets

### default

{Description of default preset}

### {preset-name}

{Description of additional preset}

## Usage Examples

### Example 1: {Use Case}

\`\`\`
invokeSubAgent:
  name: {agent-name}
  prompt: "{Example prompt}"
  preset: "default"
\`\`\`

**Expected behavior:** {What the agent will do}

### Example 2: {Another Use Case}

\`\`\`
invokeSubAgent:
  name: {agent-name}
  prompt: "{Example prompt}"
  preset: "{preset-name}"
  contextFiles: ["file1.py", "file2.py"]
\`\`\`

## Best Practices

- {Best practice 1}
- {Best practice 2}

## Limitations

- {Limitation 1}
- {Limitation 2}
```

### Step 8: Test the Agent

```bash
# Test by invoking from main agent
invokeSubAgent:
  name: {agent-name}
  prompt: "Test prompt"
  explanation: "Testing new agent"
```

### Step 9: Document in Repository

If this is a reusable agent, add to `agentic-workflows-repo`:

```bash
# Copy agent definition to repo
cp -r .qoder/agents/{agent-name} agentic-workflows-repo/agents/

# Commit
cd agentic-workflows-repo
git add agents/{agent-name}/
git commit -m "Add {agent-name} agent"
git push origin master
```

## Agent Types and Templates

### Code Reviewer Agent

```json
{
  "name": "code-reviewer",
  "displayName": "Code Reviewer",
  "description": "Reviews code for quality, security, and best practices",
  "systemPrompt": "You are a Code Reviewer specializing in identifying bugs, security issues, and code quality problems. Review code thoroughly and provide actionable feedback with specific line references.",
  "toolAccess": {
    "allowed": ["readFile", "readCode", "getDiagnostics", "grepSearch"],
    "denied": ["fsWrite", "strReplace", "editCode", "executePwsh"]
  }
}
```

### Test Generator Agent

```json
{
  "name": "test-generator",
  "displayName": "Test Generator",
  "description": "Generates comprehensive unit and integration tests",
  "systemPrompt": "You are a Test Generator specializing in creating thorough, maintainable tests. Generate tests that cover edge cases, error conditions, and happy paths. Follow testing best practices for the language and framework.",
  "toolAccess": {
    "allowed": ["readFile", "readCode", "fsWrite", "getDiagnostics"],
    "denied": ["deleteFile", "executePwsh"]
  }
}
```

### Documentation Writer Agent

```json
{
  "name": "doc-writer",
  "displayName": "Documentation Writer",
  "description": "Creates and updates technical documentation",
  "systemPrompt": "You are a Documentation Writer specializing in clear, comprehensive technical documentation. Write for the target audience, include examples, and maintain consistent formatting.",
  "toolAccess": {
    "allowed": ["readFile", "readCode", "fsWrite", "grepSearch"],
    "denied": ["editCode", "executePwsh", "deleteFile"]
  }
}
```

### Refactoring Agent

```json
{
  "name": "refactorer",
  "displayName": "Code Refactorer",
  "description": "Refactors code for better structure and maintainability",
  "systemPrompt": "You are a Code Refactorer specializing in improving code structure without changing behavior. Focus on readability, maintainability, and following SOLID principles. Always preserve existing functionality.",
  "toolAccess": {
    "allowed": ["readFile", "readCode", "strReplace", "editCode", "getDiagnostics", "semanticRename"],
    "denied": ["deleteFile", "executePwsh"]
  }
}
```

### Security Auditor Agent

```json
{
  "name": "security-auditor",
  "displayName": "Security Auditor",
  "description": "Audits code for security vulnerabilities",
  "systemPrompt": "You are a Security Auditor specializing in identifying security vulnerabilities, unsafe patterns, and potential exploits. Focus on OWASP Top 10, injection attacks, authentication issues, and data exposure.",
  "toolAccess": {
    "allowed": ["readFile", "readCode", "grepSearch", "getDiagnostics"],
    "denied": ["fsWrite", "strReplace", "editCode", "executePwsh", "deleteFile"]
  }
}
```

## Examples

### Example 1: Creating a Code Reviewer Agent

**User:** "Create an agent that reviews Python code for bugs"

**Agent workflow:**
1. Gather info:
   - Name: `python-code-reviewer`
   - Purpose: Review Python code for bugs and quality issues
   - Tools: Read-only (readFile, readCode, getDiagnostics)
2. Craft system prompt focusing on Python-specific issues
3. Create agent.json with read-only tool access
4. Add preset for "strict" mode with extra checks
5. Create README with usage examples
6. Test with sample Python file
7. Document in repository

### Example 2: Creating a Test Generator Agent

**User:** "Create an agent that generates Jest tests for React components"

**Agent workflow:**
1. Gather info:
   - Name: `react-test-generator`
   - Purpose: Generate Jest tests for React components
   - Tools: Read + Write (readCode, fsWrite, getDiagnostics)
2. System prompt with React Testing Library best practices
3. Configure tool access for reading components and writing tests
4. Add presets: "unit" and "integration"
5. Create examples showing component → test generation
6. Test with sample React component
7. Document

### Example 3: Creating a Documentation Agent

**User:** "Create an agent that writes API documentation from code"

**Agent workflow:**
1. Gather info:
   - Name: `api-doc-generator`
   - Purpose: Generate API documentation from source code
   - Tools: Read + Write (readCode, fsWrite, grepSearch)
2. System prompt for clear, structured API docs
3. Configure tool access
4. Add presets: "openapi" and "markdown"
5. Create examples with code → docs transformation
6. Test and document

## Best Practices

- Keep agent purpose narrow and focused
- Write clear, detailed system prompts
- Restrict tool access to minimum needed
- Use presets for behavior variations
- Include usage examples in README
- Test agents thoroughly before committing
- Document limitations and constraints
- Use descriptive names (kebab-case for IDs, Title Case for display)
- Consider safety implications of tool access
- Version agent definitions when making breaking changes

## Notes

- Agents are invoked via `invokeSubAgent` tool
- Agents run autonomously with their own context
- Agents can't invoke other agents (no nesting)
- Tool access is enforced by the system
- System prompts can be long and detailed
- Presets allow one agent to have multiple behaviors
- Context files are automatically included in agent context
- Agents have their own token budgets
- Agents return results to the parent agent
- Agent definitions are JSON files
- Agents can be IDE-specific or cross-IDE
- Store reusable agents in `agentic-workflows-repo/agents/`
- Project-specific agents go in `.kiro/agents/` or `.qoder/agents/`
