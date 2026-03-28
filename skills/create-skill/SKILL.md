# Create Skill

Automates the creation of new skills in the agentic-workflows-repo following standardized structure and best practices.

## Purpose

This skill guides you through creating well-structured, reusable skills that can be installed across multiple projects. It ensures consistency, completeness, and adherence to skill documentation standards.

## When to Use

- Creating a new skill for the agentic workflows repository
- Need to scaffold a skill with proper SKILL.md structure
- Want to ensure skill follows documentation best practices
- Building reusable workflows for AI IDE agents

## Key Capabilities

- Interactive skill information gathering
- Automated SKILL.md generation with proper structure
- Validation of skill name format (kebab-case)
- Git commit and push to repository
- Optional installation to current project

## Workflow

### Step 1: Gather Skill Information

Ask the user for essential details:

**Required:**
- **Skill name** (kebab-case format, e.g., `database-migration-helper`)
- **Purpose** (one-line description of what the skill does)
- **When to use** (specific trigger conditions or scenarios)
- **Key capabilities** (main features and actions)

**Optional:**
- **Workflow steps** (detailed step-by-step process)
- **Examples** (practical use cases with code/commands)
- **Best practices** (recommendations and tips)
- **Notes** (important caveats or limitations)

### Step 2: Validate Input

- Ensure skill name is in kebab-case format
- Check if skill already exists in `agentic-workflows-repo/skills/`
- Confirm with user before creating

### Step 3: Create Skill Structure

```bash
# Create skill directory
mkdir -p agentic-workflows-repo/skills/{skill-name}
```

### Step 4: Generate SKILL.md

Use this template structure:

```markdown
# {Skill Name}

{One-line purpose description}

## Purpose

{Detailed explanation of what this skill does and why it exists}

## When to Use

- {Trigger condition or scenario 1}
- {Trigger condition or scenario 2}
- {Trigger condition or scenario 3}

## Key Capabilities

- {Capability 1}
- {Capability 2}
- {Capability 3}

## Workflow

### Step 1: {First Step Name}

{Description and detailed instructions}

```bash
# Example commands if applicable
```

### Step 2: {Second Step Name}

{Description and detailed instructions}

### Step 3: {Third Step Name}

{Description and detailed instructions}

## Examples

### Example 1: {Use Case Name}

{Context and scenario description}

```bash
# Commands or code example
```

**Expected outcome:** {What should happen}

### Example 2: {Another Use Case}

{Context and scenario description}

```python
# Code example if applicable
```

## Best Practices

- {Best practice 1}
- {Best practice 2}
- {Best practice 3}

## Notes

- {Important note or limitation 1}
- {Important note or limitation 2}
```

### Step 5: Commit to Repository

```bash
cd agentic-workflows-repo
git add skills/{skill-name}/
git commit -m "Add {skill-name} skill"
git push origin master
```

### Step 6: Optional Installation

Ask user: "Would you like to install this skill to your current project?"

If yes:
```bash
# Run install script with force flag
cd agentic-workflows-repo
./install.sh --ide kiro --local --force
# or
./install.sh --ide qoder --local --force
```

## SKILL.md Structure Guidelines

### Required Sections

1. **Title (H1)** - Skill name in Title Case
2. **Purpose** - One-line summary directly under title
3. **Purpose (H2)** - Detailed explanation
4. **When to Use (H2)** - Bullet list of scenarios
5. **Key Capabilities (H2)** - Bullet list of features
6. **Workflow (H2)** - Step-by-step process with H3 subsections

### Optional Sections

7. **Examples (H2)** - Practical use cases with code blocks
8. **Best Practices (H2)** - Recommendations and tips
9. **Notes (H2)** - Important caveats or limitations

### Writing Style

- Use clear, actionable language
- Write for AI agents as the primary audience
- Include specific commands and code examples
- Use bullet points for lists
- Use code blocks with language tags
- Keep descriptions concise but complete

## Examples

### Example 1: Creating a Database Migration Skill

**User:** "I want to create a skill for database migrations"

**Agent workflow:**
1. Ask: "What should we name this skill? (e.g., database-migration-helper)"
   - User: "database-migration-helper"
2. Ask: "What's the main purpose in one sentence?"
   - User: "Automates database schema migrations with rollback support"
3. Ask: "When should this skill be used?"
   - User: "When updating database schema, rolling back migrations, or checking migration status"
4. Ask: "What are the key capabilities?"
   - User: "Run migrations, rollback, check status, generate migration files"
5. Create skill directory and SKILL.md
6. Commit and push to repo
7. Ask: "Install to current project?"

### Example 2: Creating a Testing Workflow Skill

**User:** "Create a skill for running tests with coverage"

**Agent workflow:**
1. Gather information interactively
2. Generate SKILL.md with:
   - Purpose: Automated test execution with coverage reporting
   - When to use: Before commits, in CI/CD, after refactoring
   - Capabilities: Run unit tests, integration tests, generate coverage
   - Workflow: Setup → Run tests → Generate report → Analyze results
3. Commit to repository
4. Offer installation

## Best Practices

- Always create skills in `agentic-workflows-repo` first (source of truth)
- Use kebab-case for skill names (lowercase with hyphens)
- Keep SKILL.md focused and actionable
- Include practical examples with real commands/code
- Document when NOT to use the skill
- Add cross-references to related skills if applicable
- Test the skill workflow before committing
- Use clear section headers (H2 for main, H3 for sub-steps)

## Notes

- This is a meta-skill that creates other skills
- Skills are installed via `install.sh --force` to overwrite existing
- The agentic-workflows-repo is the single source of truth
- Skills can be updated in the repo and re-installed to projects
- For complex skills, consider adding examples in `agentic-workflows-repo/examples/{skill-name}/`
- Skills are IDE-agnostic and work with Kiro, Qoder, Amazon Q, Claude Desktop
