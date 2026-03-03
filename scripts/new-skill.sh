#!/bin/bash
#
# Create a new skill from template
#
# Usage: ./new-skill.sh <skill-name>
#

set -e

SKILL_NAME=$1

if [ -z "$SKILL_NAME" ]; then
    echo "Usage: ./new-skill.sh <skill-name>"
    echo "Example: ./new-skill.sh golang-concurrency"
    exit 1
fi

SKILL_DIR="skills/${SKILL_NAME}"

if [ -d "$SKILL_DIR" ]; then
    echo "Error: Skill '${SKILL_NAME}' already exists"
    exit 1
fi

mkdir -p "$SKILL_DIR"

cat > "${SKILL_DIR}/SKILL.md" << EOF
---
name: ${SKILL_NAME}
version: 1.0.0
description: Description of what this skill provides
category: language-specific | framework-specific | domain-specific
tags: [tag1, tag2]
dependencies: []
---

# ${SKILL_NAME}

## Overview

Brief description of what this skill provides and when to use it.

## When to Use

- Scenario 1: When you need to...
- Scenario 2: When working with...
- Scenario 3: When optimizing for...

## Prerequisites

- Required knowledge
- Required tools
- Dependent skills

## Core Concepts

### Concept 1

Explanation with examples.

\`\`\`language
// Code example
\`\`\`

### Concept 2

Explanation with examples.

## Patterns & Best Practices

### Pattern 1: Pattern Name

**Problem**: What problem does this solve?

**Solution**: How to implement it.

**Example**:
\`\`\`language
// Code example
\`\`\`

**Trade-offs**:
- Pros: ...
- Cons: ...

## Anti-Patterns

### Anti-Pattern 1

What to avoid and why.

\`\`\`language
// Bad example
\`\`\`

## Troubleshooting

### Issue 1

**Symptoms**: What you'll see.

**Cause**: Why it happens.

**Solution**: How to fix it.

## References

- [External Documentation](https://example.com)
- Related skills
- Further reading

## Changelog

- v1.0.0 ($(date +%Y-%m-%d)): Initial version
EOF

echo "✅ Created new skill: ${SKILL_NAME}"
echo "📁 Location: ${SKILL_DIR}/SKILL.md"
echo ""
echo "Next steps:"
echo "  1. Edit ${SKILL_DIR}/SKILL.md"
echo "  2. Run ./scripts/validate-skill.sh ${SKILL_NAME}"
echo "  3. Test your skill"
echo "  4. Submit a PR"
