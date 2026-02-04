#!/bin/bash

# Sprint Setup Script for Atlobha QA Workflow
# Usage: ./setup-sprint.sh "Sprint-Name"

if [ -z "$1" ]; then
    echo "❌ Error: Sprint name required"
    echo ""
    echo "Usage: ./setup-sprint.sh <sprint-name>"
    echo ""
    echo "Examples:"
    echo "  ./setup-sprint.sh Sprint-25"
    echo "  ./setup-sprint.sh Car-Selling-Sprint"
    echo "  ./setup-sprint.sh Payment-Integration-Sprint"
    exit 1
fi

SPRINT_NAME="$1"
BASE_DIR="$HOME/Qa_WorkFlow"

echo "🚀 Setting up sprint: $SPRINT_NAME"
echo ""

# Create sprint folders
mkdir -p "$BASE_DIR/test-plans/$SPRINT_NAME"
mkdir -p "$BASE_DIR/test-cases/$SPRINT_NAME"
mkdir -p "$BASE_DIR/exports/$SPRINT_NAME"

echo "✅ Created folders:"
echo "   📁 test-plans/$SPRINT_NAME"
echo "   📁 test-cases/$SPRINT_NAME"
echo "   📁 exports/$SPRINT_NAME"
echo ""

# Create README files
cat > "$BASE_DIR/test-plans/$SPRINT_NAME/README.md" << README
# Test Plan - $SPRINT_NAME

**Created:** $(date +"%B %d, %Y")
**Project:** Atlobha E-commerce
**Environment:** Staging

## Contents

Test plan documents for $SPRINT_NAME

## Status

- [ ] Test plan created
- [ ] Test plan approved
- [ ] Test execution started
- [ ] Sprint completed
README

cat > "$BASE_DIR/test-cases/$SPRINT_NAME/README.md" << README
# Test Cases - $SPRINT_NAME

**Created:** $(date +"%B %d, %Y")
**Project:** Atlobha E-commerce
**Environment:** Staging

## Test Cases

All test cases for $SPRINT_NAME

## Status

- [ ] Test cases created
- [ ] Test cases reviewed
- [ ] Test execution in progress
- [ ] All tests completed
README

cat > "$BASE_DIR/exports/$SPRINT_NAME/README.md" << README
# Exports - $SPRINT_NAME

**Created:** $(date +"%B %d, %Y")
**Format:** CSV (Google Sheets ready)

## CSV Files

Export files for importing to Google Sheets

## Import Instructions

1. Open Google Sheets
2. File → Import → Upload
3. Select CSV file
4. Import data
5. Format and share with team
README

echo "✅ Created README files"
echo ""
echo "📂 Sprint structure ready!"
echo ""
echo "Next steps:"
echo "  1. cd test-plans/$SPRINT_NAME"
echo "  2. Start creating test plan"
echo "  3. Generate test cases in test-cases/$SPRINT_NAME"
echo "  4. Export to exports/$SPRINT_NAME"
echo ""
