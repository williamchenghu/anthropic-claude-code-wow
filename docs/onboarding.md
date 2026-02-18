# Onboarding Guide

Welcome to {{PROJECT_NAME}}! This guide helps you get productive quickly.

## Getting Started

### Prerequisites
- {{runtime}} (version {{version}})
- {{package_manager}}
- {{database}} (for local development)

### Setup
```bash
# Clone the repo
git clone {{repo_url}}
cd {{project_dir}}

# Install dependencies
{{install_command}}

# Set up environment
cp .env.example .env
# Edit .env with your local settings

# Start the dev server
{{dev_command}}
```

## Using Claude Code for Onboarding

This project is set up for AI-assisted development. Your fastest path to productivity:

### 1. Ask Claude First
Before manually exploring, ask Claude Code:
```
"Which files should I look at to understand [feature/module]?"
```

Claude reads the CLAUDE.md hierarchy and knows the project structure.

### 2. Understand Dependencies
```
"What are the upstream dependencies for [module]?"
"Show me the data flow from [input] to [output]"
```

### 3. Navigate Unfamiliar Code
```
"Explain what [function/class] does and why it's structured this way"
"What would I need to change to add [feature] to [module]?"
```

## Project Structure
See @docs/architecture.md for the full system design.

## Key Workflows
- **Adding a feature**: Use `/tdd [feature-description]`
- **Fixing a bug**: Use `/debug [error-description]`
- **Reviewing a PR**: Use `/review-pr [pr-number]`
- **Understanding a module**: Use `/onboard [module-name]`

## Common Gotchas
{{List non-obvious things that trip up new contributors:}}
- {{gotcha1}}
- {{gotcha2}}
- {{gotcha3}}

## Team Contacts
- {{role}}: {{name}} (@{{github_handle}})
- {{role}}: {{name}} (@{{github_handle}})
