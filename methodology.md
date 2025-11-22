---
title: "Performance Reflection Methodology"
type: "methodology"
author: "Carl Antone"
version: "1.0"
created: "2025-11-21"
tool_stack: ["Atlassian MCP", "Cursor AI", "/perf-writer"]
time_estimate: "4-8 hours per cycle"
---

# Performance Reflection Methodology

**AI-assisted, data-driven performance reflection creation using 10-phase systematic process**

---

## Overview

Transform raw Jira work data into framework-compliant performance reflection through systematic, evidence-based approach.

**Key Innovation**: AI as reflection partner (not just writing assistant) - enabling data extraction, multi-lens analysis, and guided refinement.

**Result**: From Jira epics to 100/100 framework-compliant reflection in reproducible process.

---

## 10-Phase Process

```
1. Data Collection (Jira MCP)          → Extract work activity
2. Query Analysis                       → Validate accuracy
3. Work Classification                  → Categorize by type
4. Historical Context                   → Compare to baseline
5. Guiding Principles Mapping           → Connect achievements
6. Initial Corpus Creation              → Build narrative
7. Framework Lens Analysis              → Identify gaps
8. Iterative Section Refinement         → Achieve 100/100
9. Final Document Assembly              → Create submission doc
10. File Organization                   → Clean structure
```

**Time**: ~8 hours total (~4-5 hours with templates in future cycles)

---

## Phase Details

### Phase 1: Data Collection

**Extract work from Jira using active-work JQL query**:

```jql
(
  status CHANGED BY currentUser() DURING ("START","END")
  OR (reporter = currentUser() AND created >= "START")
  OR (worklogAuthor = currentUser() AND worklogDate >= "START")
  OR (assignee = currentUser() AND updated >= "START")
) ORDER BY updated DESC
```

**Key Learning**: Use `updated >= START` not `WAS DURING` to avoid stale assignments.

**Output**: Issue list with metadata (keys, status, dates, summaries)

---

### Phase 2: Query Analysis

**Validate data quality** - check for stale assignments, calculate metrics.

**Metrics**:
- Status distribution (Done/In Progress/Backlog)
- Completion rate
- Temporal patterns

**Output**: Validated issue set (~24 active issues typical)

---

### Phase 3: Work Classification

**Categorize issues** by type and strategic value.

**Example Categories**:
- AI Integration & Intelligent Assistance
- Workflow Capability & Data Operations
- Platform Transparency & Understanding
- Usability & Polish

**Calculate portfolio balance**:
- Major features (40-45%)
- Enhancements (30-35%)
- Improvements (20-25%)

**Output**: Categorized issues + portfolio metrics

---

### Phase 4: Historical Context

**Compare to previous period**:
- Load baseline reflection (e.g., Q3-Q4 FY25)
- Identify growth trajectories
- Measure against prior development goals
- Capture recognition and quotes

**Output**: Historical context analysis

---

### Phase 5: Guiding Principles Mapping

**Map each achievement to Cisco's three Guiding Principles**:

1. **Think Really Big** - Innovation, risk-taking, creativity
2. **Play to Win** - Accountability, delivery, communication
3. **Drive Durable Growth** - Customer outcomes, partnerships, efficiency

**Approach**: Embed principles throughout narrative (not listed separately).

**Output**: Achievement-to-principle matrix

---

### Phase 6: Initial Corpus Creation

**Build narrative reflection** using:
- Classified issues
- Historical context
- Principles mapping
- Recognition/quotes

**Structure**:
- Introduction & Key Themes
- Strategic Priorities Context
- Achievements (Clarity, Accountability, Growth)
- Initial Closing

**Status**: Backward-looking only (~250 lines)

---

### Phase 7: Framework Lens Analysis

**Evaluate against framework requirements** (4 sections):

1. Achievements & Progress (looking back)
2. Work Priorities (next 6 months)
3. Learning & Development Goals
4. Support & Acceleration

**Score each section** (0-100) and identify gaps.

**Typical Initial Scores**:
- Section 1: 95/100 (strong achievements)
- Section 2: 40/100 (missing priorities)
- Section 3: 60/100 (missing concrete goals)
- Section 4: 0/100 (completely missing)

**Output**: Gap analysis with recommendations

---

### Phase 8: Iterative Section Refinement

**Use Q&A format** to strengthen each section to 100/100.

**For each weak section**:
- Display framework requirements
- Show current gap
- Ask targeted questions
- Build content collaboratively
- Validate against requirements
- Update score

**Example** (Section 2 - Work Priorities):
```
Q: What's your PRIMARY work focus for next 6 months?
A: [User provides context]
→ Build Priority 1 with:
  - Specific focus areas (4 items)
  - Metrics & success criteria (4 items)
  - Behavioral expectations (Guiding Principles)
  - Areas needing leader support
```

**Repeat for Priorities 2-3, Development Goals, Support Request**.

**Output**: Complete corpus with all 4 sections (100/100 compliance)

---

### Phase 9: Final Document Assembly

**Extract form-ready content** from complete corpus.

**Optimize for submission**:
- Remove narrative connectors
- Condense where possible
- Keep all evidence (metrics, quotes, principles)
- Format each section for specific form question

**Output**: Submission document (~220 lines from ~390-line corpus)

---

### Phase 10: File Organization

**Create clean structure** with proper metadata and naming.

**Actions**:
- Add YAML frontmatter
- Use clean filenames (period in directory, not filename)
- Create metadata.yaml
- Generate README

---

## Key Success Factors

### 1. Data-Driven
Start with objective Jira data, not memory.

### 2. Framework-Guided
Use framework requirements as roadmap from start.

### 3. Evidence-Based
Every claim needs: issue number, quote, metric, or recognition.

### 4. Iterative
Refine sections 2-3 times through feedback.

### 5. Realistic
Development goals must be achievable given actual capacity.

### 6. Reusable
Build templates and queries for future quarters.

---

## Methodology Principles

1. **Data Over Memory** - Use Jira, not recall
2. **Framework as Guide** - Requirements first, not afterthought
3. **Evidence for Every Claim** - Issue #, quote, or metric
4. **Iterative Over Perfect** - Refine through feedback
5. **Realistic Over Ambitious** - Achievable goals only
6. **Systems Over One-Time** - Reusable queries/templates
7. **AI as Partner** - Systematic analysis, not just writing

---

## Quarterly Reflection Checklist

**Week 1-2: Data & Analysis**
- [ ] Define query period
- [ ] Execute Jira query (use template)
- [ ] Validate results (check for stale assignments)
- [ ] Categorize issues by type
- [ ] Calculate portfolio balance

**Week 3: Context & Mapping**
- [ ] Review previous reflection (baseline)
- [ ] Identify growth trajectories
- [ ] Map achievements to Guiding Principles
- [ ] Capture recognition and quotes

**Week 4: Corpus Creation**
- [ ] Build initial corpus (backward-looking)
- [ ] Run framework lens analysis
- [ ] Identify gaps and score sections

**Week 5: Refinement**
- [ ] Section 1: Add customer impact stories
- [ ] Section 2: Build 3 priorities with metrics
- [ ] Section 3: Define realistic development goals
- [ ] Section 4: Articulate specific support request

**Week 6: Finalization**
- [ ] Create submission-ready document
- [ ] Final validation (100/100)
- [ ] Submit before deadline

---

## Return on Investment

**Traditional Approach**:
- 2-3 days unfocused writing
- Memory-based (incomplete)
- No framework validation
- Often generic/incomplete

**This Methodology**:
- 1 day focused, systematic work
- Data-driven (comprehensive)
- Framework-validated (100/100)
- Specific, evidence-based

**ROI**: ~60% time savings + ~200% quality improvement

---

## For Next Quarter

1. **Update config**: Set new period dates
2. **Run Jira query**: Use active-work template
3. **Follow phases 3-10**: Same process
4. **Use current corpus as baseline**: For historical context

**Time**: 4-5 hours (faster with templates and experience)

---

## Tools Required

- **Atlassian MCP** - Jira integration
- **Cursor AI** - Analysis and writing partner
- **`/perf-writer`** - Slash command system (optional but helpful)

---

## Common Pitfalls

| Pitfall | Solution |
|---------|----------|
| Too many issues (query too broad) | Refine query to active work only |
| Generic achievements | Add specific Jira issues + metrics |
| Vague priorities | Include concrete metrics + timelines |
| Over-ambitious goals | Scale back to realistic capacity |
| Missing support request | Identify ONE practical ask |
| Redundant content | Final scrub to reduce repetition |

---

## Success Criteria

After following methodology, you should have:

- [X] Framework-compliant corpus (all 4 sections)
- [X] Submission-ready document (form-formatted)
- [X] 100/100 compliance score
- [X] Evidence-based (every claim backed by data)
- [X] Principle-aligned (explicit Guiding Principles mapping)
- [X] Reusable baseline (for next quarter)

---

## Document Metadata
- **Created**: 2025-11-21
- **Version**: 1.0 (Simplified)
- **Lines**: ~300 (down from 944)
- **Focus**: Practical application over comprehensive documentation
- **Reusability**: High - use quarterly or bi-annually
