#!/bin/bash
# Setup New Performance Reflection Cycle
# Creates directory structure and templates for new review period
# Usage: ./setup-new-cycle.sh <cycle-label> <start-date> <end-date>

set -e

# Colors
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

log_info() { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }

# Arguments
CYCLE_LABEL="${1:-fy26-q3q4}"
START_DATE="${2:-2026-02-01}"
END_DATE="${3:-2026-07-31}"

REFLECTIONS_DIR="/Users/caantone/Documents/Cisco/capturebox/docs/reflections"
CYCLE_DIR="${REFLECTIONS_DIR}/${CYCLE_LABEL}"

# Check if cycle already exists
if [ -d "$CYCLE_DIR" ]; then
  echo "Error: Cycle directory already exists: $CYCLE_DIR"
  echo "Choose a different cycle label or remove the existing directory."
  exit 1
fi

log_info "Setting up new reflection cycle: ${CYCLE_LABEL}"
log_info "Period: ${START_DATE} to ${END_DATE}"

# Create directory structure
log_info "Creating directory structure..."
mkdir -p "${CYCLE_DIR}"

# Create README
cat > "${CYCLE_DIR}/README.md" <<EOF
# ${CYCLE_LABEL} Performance Reflection

**Period**: ${START_DATE} to ${END_DATE}  
**Status**: In Progress

## Files

| File | Purpose | Status |
|------|---------|--------|
| corpus.md | Complete reflection corpus | [ ] Not started |
| submission.md | Form-ready submission | [ ] Not started |
| lens-analysis.md | Framework validation | [ ] Not started |
| jira-results.md | Work data from Jira | [ ] Not started |
| jira-query.jql | JQL query used | [ ] Ready |
| metadata.yaml | Cycle metadata | [X] Created |

## Process

Follow: \`/Users/caantone/Documents/Cisco/capturebox/projects/perf-writer-system/methodology.md\`

1. Execute Jira query (\`jira-query.jql\`)
2. Save results to \`jira-results.md\`
3. Follow phases 3-10
4. Complete all deliverables

## See System

**Methodology**: \`/Users/caantone/Documents/Cisco/capturebox/projects/perf-writer-system/methodology.md\`  
**Previous Cycle**: \`../[previous-cycle]/corpus.md\`
EOF

# Create metadata.yaml
cat > "${CYCLE_DIR}/metadata.yaml" <<EOF
# ${CYCLE_LABEL} Metadata
cycle:
  label: "${CYCLE_LABEL}"
  period_start: "${START_DATE}"
  period_end: "${END_DATE}"
  status: "in-progress"

framework:
  type: "Q2FY26 Cisco Performance Review"  # Update as needed
  reference: "/Users/caantone/Documents/Cisco/capturebox/projects/perf-writer-system/reference/framework-q2fy26.md"

baseline:
  previous_cycle: null  # Update with previous cycle label
  reference: null  # Update with path to previous corpus

data:
  issues_analyzed: 0
  completion_rate: 0.0

outcomes:
  framework_score: 0
  status: "not-started"

created: "$(date +%Y-%m-%d)"
EOF

# Copy JQL query template
cp "$(dirname $0)/../templates/jira-query-template.jql" "${CYCLE_DIR}/jira-query.jql"

# Update query with dates
sed -i.bak "s/START_DATE/${START_DATE}/g" "${CYCLE_DIR}/jira-query.jql"
sed -i.bak "s/END_DATE/${END_DATE}/g" "${CYCLE_DIR}/jira-query.jql"
rm "${CYCLE_DIR}/jira-query.jql.bak"

log_success "Cycle directory created: ${CYCLE_DIR}"
echo ""
log_info "Next steps:"
echo "  1. cd ${CYCLE_DIR}"
echo "  2. Execute jira-query.jql and save to jira-results.md"
echo "  3. Run: /perf-writer (or follow methodology.md manually)"
echo ""
log_success "Setup complete!"
