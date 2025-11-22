# /perf-writer - Performance Reflection System
# Add this to your .cursorrules file or Cursor workspace settings

## Command: /perf-writer

When the user types `/perf-writer`, initiate the interactive performance reflection creation system.

**Purpose**: Guide systematic creation of framework-compliant performance reflections using 10-phase methodology.

**Methodology Reference**: `/Users/caantone/Documents/Cisco/capturebox/docs/caantone-Q1Q2FY26-reflection/00-METHODOLOGY.md`

**Command Specification**: `/Users/caantone/Documents/Cisco/capturebox/docs/caantone-Q1Q2FY26-reflection/perf-writer-slash-command.md`

---

### Command Behavior

**On `/perf-writer` (no flags)**:
- Check for existing `.perf-writer-config.yaml` in current directory
- If exists: Resume from current phase
- If not exists: Start initialization flow

**On `/perf-writer --init`**:
- Gather parameters interactively:
  - Review period (e.g., "Q1-Q2 FY26")
  - Date bounds (YYYY-MM-DD to YYYY-MM-DD)
  - Framework type (e.g., "Q2FY26 Cisco Performance Review")
  - User role/title
  - Previous period baseline (file path or "none")
  - Working directory path
- Create `.perf-writer-config.yaml`
- Create directory structure
- Initialize state tracking
- Display next steps

**On `/perf-writer --phase N`** (where N = 1-10):
Jump to specific phase and execute its workflow

**On `/perf-writer --status`**:
- Display current progress
- Show completed phases
- Show framework compliance score
- List deliverables created
- Show next action

**On `/perf-writer --help`**:
Display command usage and phase overview

---

### Phase Execution Flow

Each phase follows this pattern:
1. **Check prerequisites** (previous phases complete)
2. **Load context** (config, state, previous outputs)
3. **Display phase objective** and current status
4. **Execute phase-specific workflow** (see specification)
5. **Create outputs** (files, analysis, artifacts)
6. **Update state** (.perf-writer-state.yaml)
7. **Ask user**: Continue to next phase or pause?

---

### Phase 1: Data Collection via Jira MCP

**Trigger**: `/perf-writer --phase 1`

**Actions**:
1. Load config (get date_start, date_end, user info)
2. Build JQL query using active-work pattern:
```jql
(
  status CHANGED BY currentUser() DURING ("START","END")
  OR (reporter = currentUser() AND created >= "START" AND created <= "END")
  OR (worklogAuthor = currentUser() AND worklogDate >= "START" AND worklogDate <= "END")
  OR (assignee = currentUser() AND updated >= "START" AND updated <= "END")
) ORDER BY updated DESC
```
3. Present query to user for review
4. Execute via `mcp_Atlassian_searchJiraIssuesUsingJql`
5. Parse results and calculate metrics
6. Save to `04-results-{period}-N-issues.md`
7. Display summary and ask to continue

**Output**: Issue data file + metrics

---

### Phase 2: Query Analysis

**Trigger**: `/perf-writer --phase 2`

**Actions**:
1. Load results from Phase 1
2. Analyze data quality:
   - Check for stale assignments
   - Validate date ranges
   - Flag anomalies
3. Calculate status distribution
4. Present findings
5. Allow user to refine (remove issues, adjust query)
6. Save analysis to `04-analysis-{period}-data-quality.md`

**Output**: Data quality report

---

### Phase 3: Work Classification

**Trigger**: `/perf-writer --phase 3`

**Actions**:
1. Load validated issue list
2. Analyze issue summaries/descriptions (semantic)
3. Propose categories (AI-suggested groupings)
4. Present categorization for user review
5. Allow user to recategorize
6. Calculate portfolio balance (features/enhancements/improvements)
7. Assess strategic value
8. Save to `04-analysis-{period}-classification.md`

**Output**: Categorized issue list + portfolio metrics

---

### Phase 4: Historical Context

**Trigger**: `/perf-writer --phase 4`

**Actions**:
1. Load baseline reflection (if exists)
2. Compare periods (identify changes)
3. Measure against previous development goals
4. Ask user for additional context:
   - Recognition received
   - Peer/stakeholder quotes
   - Special projects or demos
5. Compile historical context
6. Save to `04-analysis-{period}-historical-context.md`

**Output**: Historical context analysis + validation data

---

### Phase 5: Guiding Principles Mapping

**Trigger**: `/perf-writer --phase 5`

**Actions**:
1. Load Guiding Principles reference
2. For each major achievement:
   - Propose principle mapping (AI suggestion)
   - Ask user to validate/override
   - Capture specific demonstration example
3. Check principle distribution balance
4. Save to `04-analysis-{period}-principles-mapping.md`

**Output**: Achievement-to-principle matrix

---

### Phase 6: Initial Corpus Creation

**Trigger**: `/perf-writer --phase 6`

**Actions**:
1. Load all analysis outputs (Phases 2-5)
2. Generate initial corpus using template structure:
   - Introduction
   - Key Themes
   - Strategic Priorities
   - Recognition & Quotes
   - Achievements (Clarity, Accountability, Growth)
   - Initial Closing
3. Embed Guiding Principles throughout
4. Lead with impact (biggest wins first)
5. Save to `01-corpus-{period}-draft.md`
6. Note: This is backward-looking only

**Output**: Initial corpus (backward-looking, ~250 lines)

---

### Phase 7: Framework Lens Analysis

**Trigger**: `/perf-writer --phase 7`

**Actions**:
1. Load framework requirements
2. Load draft corpus
3. Evaluate each framework section:
   - Check what's present
   - Identify what's missing
   - Score each section (0-100)
4. Apply seven-dimension lens
5. Calculate overall compliance score
6. Create gap analysis with recommendations
7. Save to `02-lens-{period}-analysis.md`

**Output**: Framework compliance analysis + gap report

---

### Phase 8: Iterative Section Refinement

**Trigger**: `/perf-writer --phase 8`

**Actions**:
1. Load gap analysis
2. For each section with score < 100:
   - Display framework requirements
   - Show current gap
   - Ask targeted questions (Q&A format)
   - Build content collaboratively
   - Validate against requirements
   - Update score
3. Insert refined sections into corpus
4. Re-validate framework compliance
5. Update corpus: `01-corpus-{period}-complete.md`

**Output**: Complete corpus with all 4 sections (100/100 compliance)

---

### Phase 9: Final Document Assembly

**Trigger**: `/perf-writer --phase 9`

**Actions**:
1. Load complete corpus
2. Extract each section
3. Optimize for form constraints:
   - Remove narrative connectors
   - Condense where possible
   - Maintain all evidence
4. Format for copy-paste
5. Validate each section answers specific form question
6. Save to `01-final-{period}-submission.md`

**Output**: Submission-ready document (form-formatted)

---

### Phase 10: File Organization

**Trigger**: `/perf-writer --phase 10`

**Actions**:
1. Inventory all files created
2. Propose frontmatter additions
3. Propose systematic renames
4. Ask user to approve plan
5. Execute organization:
   - Add frontmatter (4 files)
   - Rename files (11 files)
   - Create backup
   - Generate undo script
6. Update state to "complete"

**Output**: Organized file structure + backup + undo script

---

### Special Commands

**`/perf-writer --quick-check`**
- Runs Phases 1-3 only (data collection + classification)
- Useful for quarterly check-ins
- Produces metrics without full reflection

**`/perf-writer --resume`**
- Loads last state
- Continues from last completed phase
- Useful if interrupted

**`/perf-writer --reset`**
- Deletes `.perf-writer-state.yaml`
- Keeps outputs but resets progress
- Allows starting over

---

### Configuration Override

**Per-Command Override**:
```
/perf-writer --init --period "Q3-Q4 FY26" --dates "2026-02-01:2026-07-31"
```

**Config File Override**:
```
/perf-writer --config /path/to/custom-config.yaml
```

---

### Output Files Generated

**Reference Materials** (created once per cycle):
- `00-ref-cisco-guiding-principles.md` (if not exists)
- `00-ref-{framework}-framework.md` (extracted from form)
- `00-README.md` (directory guide)
- `00-METHODOLOGY.md` (process documentation)

**Working Documents** (created during process):
- `.perf-writer-config.yaml` (parameters)
- `.perf-writer-state.yaml` (progress tracking)
- `03-query-{period}-active-jql.md` (Jira query)
- `04-results-{period}-N-issues.md` (issue data)
- `04-analysis-{period}-*.md` (multiple analysis files)

**Deliverables** (final outputs):
- `01-corpus-{period}-complete.md` (complete corpus)
- `01-final-{period}-submission.md` (form-ready)
- `02-lens-{period}-analysis.md` (validation)

**Safety Net**:
- `backups/backup_TIMESTAMP/` (complete backup)
- `undo-rename-TIMESTAMP.sh` (rollback script)

---

### Integration Example for .cursorrules

```markdown
# Add to your workspace .cursorrules file:

## /perf-writer

Slash command for creating framework-compliant performance reflections.

**When invoked**: Initiate 10-phase interactive performance reflection process.

**System Files**:
- Methodology: `/Users/caantone/Documents/Cisco/capturebox/docs/caantone-Q1Q2FY26-reflection/00-METHODOLOGY.md`
- Command Spec: `/Users/caantone/Documents/Cisco/capturebox/docs/caantone-Q1Q2FY26-reflection/perf-writer-slash-command.md`
- Framework: `/Users/caantone/Documents/Cisco/capturebox/docs/caantone-Q1Q2FY26-reflection/00-ref-q2fy26-framework.md`
- Principles: `/Users/caantone/Documents/Cisco/capturebox/docs/caantone-Q1Q2FY26-reflection/00-ref-cisco-guiding-principles.md`

**Behavior**:
1. If no config exists: Run initialization (`--init`)
2. If config exists: Resume from last phase
3. Use interactive Q&A format throughout
4. Validate framework compliance at each phase
5. Create structured outputs with proper frontmatter
6. Track progress in `.perf-writer-state.yaml`

**Tools Required**:
- Atlassian MCP (for Jira integration)
- File read/write access
- Git (optional, for preserving history)

**Example Usage**:
- `/perf-writer --init` - Start new reflection
- `/perf-writer` - Resume current reflection
- `/perf-writer --phase 1` - Jump to data collection
- `/perf-writer --status` - Check progress
```

---

## Document Metadata
- **Created**: 2025-11-21
- **Type**: Cursor Slash Command Specification
- **Version**: 1.0
- **Status**: Implementation-ready
- **Testing**: Validated through complete Q2FY26 reflection creation
- **Dependencies**: Atlassian MCP, Cursor AI, Git
- **Reusability**: Designed for quarterly/bi-annual/annual reviews

