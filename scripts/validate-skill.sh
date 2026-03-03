#!/bin/bash
#
# Validate a skill's format and content
#
# Usage: ./validate-skill.sh <skill-name>
#

set -e

SKILL_NAME=$1
SKILL_FILE="skills/${SKILL_NAME}/SKILL.md"

if [ -z "$SKILL_NAME" ]; then
    echo "Usage: ./validate-skill.sh <skill-name>"
    exit 1
fi

if [ ! -f "$SKILL_FILE" ]; then
    echo "❌ Error: Skill '${SKILL_NAME}' not found at ${SKILL_FILE}"
    exit 1
fi

echo "🔍 Validating skill: ${SKILL_NAME}"
echo ""

ERRORS=0
WARNINGS=0

# Check metadata header
if ! head -10 "$SKILL_FILE" | grep -q "^---"; then
    echo "❌ Missing metadata header (---)"
    ((ERRORS++))
else
    echo "✅ Metadata header present"
fi

# Check required metadata fields
REQUIRED_FIELDS=("name" "version" "description" "category")
for field in "${REQUIRED_FIELDS[@]}"; do
    if ! head -20 "$SKILL_FILE" | grep -q "^${field}:"; then
        echo "❌ Missing required field: ${field}"
        ((ERRORS++))
    else
        echo "✅ Field '${field}' present"
    fi
done

# Check required sections
REQUIRED_SECTIONS=("Overview" "When to Use" "Patterns & Best Practices")
for section in "${REQUIRED_SECTIONS[@]}"; do
    if ! grep -q "^## ${section}" "$SKILL_FILE"; then
        echo "❌ Missing required section: ${section}"
        ((ERRORS++))
    else
        echo "✅ Section '${section}' present"
    fi
done

# Check for code examples
CODE_BLOCK_COUNT=$(grep -c "^\`\`\`" "$SKILL_FILE" || true)
if [ "$CODE_BLOCK_COUNT" -lt 2 ]; then
    echo "⚠️  Warning: Few code examples (found ${CODE_BLOCK_COUNT} code blocks)"
    ((WARNINGS++))
else
    echo "✅ Code examples present (${CODE_BLOCK_COUNT} code blocks)"
fi

# Check for troubleshooting section
if ! grep -q "^## Troubleshooting" "$SKILL_FILE"; then
    echo "⚠️  Warning: Missing Troubleshooting section"
    ((WARNINGS++))
else
    echo "✅ Troubleshooting section present"
fi

# Check file size
FILE_SIZE=$(wc -c < "$SKILL_FILE")
if [ "$FILE_SIZE" -lt 1000 ]; then
    echo "⚠️  Warning: Skill seems short (${FILE_SIZE} bytes)"
    ((WARNINGS++))
fi

echo ""
echo "═══════════════════════════════════════════"
if [ $ERRORS -eq 0 ] && [ $WARNINGS -eq 0 ]; then
    echo "✅ Validation passed!"
    exit 0
else
    echo "❌ Validation failed: ${ERRORS} errors, ${WARNINGS} warnings"
    exit 1
fi
