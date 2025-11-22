---
title: "/perf-writer System"
version: "1.0"
created: "2025-11-21"
type: "performance-reflection-system"
---

# /perf-writer System

**AI-assisted performance reflection creation for Cisco reviews**

---

## What This Is

Complete system for creating framework-compliant performance reflections using:
- Systematic 10-phase methodology
- Jira MCP integration for data collection
- Multi-lens framework analysis
- Iterative AI-assisted refinement

**Built for**: Cisco bi-annual/quarterly performance reviews  
**Time**: 4-8 hours per reflection  
**Output**: 100/100 framework-compliant submission  

---

## Quick Start

### First Time Setup

1. **Install in Cursor**
   ```
   Add contents of cursorrules.md to your .cursorrules file
   ```

2. **Test the command**
   ```
   /perf-writer --help
   ```

3. **Create your first reflection**
   ```
   /perf-writer --init
   ```

### For Each New Cycle

1. Copy `config-template.yaml` to working directory
2. Update period dates
3. Run `/perf-writer --init`
4. Follow the 10 phases

---

## System Files

| File | Purpose | Size |
|------|---------|------|
| `README.md` | This file - quick start | ~200 lines |
| `methodology.md` | 10-phase process guide | ~300 lines |
| `cursorrules.md` | Cursor /perf-writer integration | ~100 lines |
| `config-template.yaml` | Configuration template | ~100 lines |
| `jira-query-template.jql` | Active work JQL query | ~10 lines |
| `guiding-principles.md` | Cisco Guiding Principles | ~140 lines |
| `framework-q2fy26.md` | Q2FY26 review framework | ~160 lines |
| `scripts/setup-new-cycle.sh` | New cycle setup script | ~100 lines |

**Total**: 8 files (~1,200 lines)

---

## How It Works

### Input
- Jira issues from your work period
- Previous period baseline (for comparison)
- Framework requirements
- Your recognition/quotes

### Processing
1. Extract Jira data via MCP
2. Classify by UX type/domain
3. Map to Guiding Principles
4. Analyze against framework
5. Refine through Q&A
6. Assemble final documents

### Output
- Complete corpus (~390 lines)
- Submission document (~226 lines)
- Framework analysis (~470 lines)
- 100/100 compliance

---

## For Your Reflections

**Location**: `../reflections/`

Each cycle directory (e.g., `fy26-q1q2/`) contains:
- `corpus.md` - Complete reflection
- `submission.md` - Form-ready version
- `lens-analysis.md` - Framework validation
- `jira-results.md` - Work data
- `jira-query.jql` - Query used
- `metadata.yaml` - Cycle info

---

## Key Features

### Data-Driven
- Not memory-based - pulls actual work from Jira
- Query refinement for accuracy (filters stale assignments)
- Objective metrics (completion rate, portfolio balance)

### Framework-Validated
- Systematic gap analysis
- Section-by-section scoring
- Iterative refinement to 100/100
- All requirements explicitly addressed

### Evidence-Based
- Every achievement backed by Jira issue
- Stakeholder quotes for validation
- Quantified impact metrics
- Specific examples with issue IDs

### Reusable
- Templates for queries, config, corpus
- Same methodology every quarter
- Current reflection becomes next baseline
- Time savings compound (4-5 hours in future cycles)

---

## Installation

### Add to Cursor

1. **Edit `.cursorrules`** in your workspace:
   ```bash
   cat perf-writer/cursorrules.md >> .cursorrules
   ```

2. **Reload Cursor**:
   - Command Palette (Cmd+Shift+P) → "Developer: Reload Window"

3. **Test**:
   ```
   /perf-writer --help
   ```

### Dependencies

- [X] Cursor AI (Claude Sonnet 4.5+)
- [X] Atlassian MCP (authenticated)
- [ ] Git (optional - for history preservation)

---

## Usage Examples

### Start New Reflection
```
/perf-writer --init

> Review period: Q3-Q4 FY26
> Dates: 2026-02-01 to 2026-07-31
> Baseline: ../reflections/fy26-q1q2/corpus.md
> Creates: ../reflections/fy26-q3q4/
```

### Resume Current
```
/perf-writer
> Continues from last phase
```

### Check Progress
```
/perf-writer --status
> Shows: Phase 5/10, Framework score: 75/100
```

### Jump to Phase
```
/perf-writer --phase 8
> Starts iterative section refinement
```

---

## Methodology Principles

1. **Data Over Memory** - Always start with objective Jira data
2. **Framework as Guide** - Requirements first, not afterthought
3. **Evidence for Every Claim** - Issue #, quote, or metric required
4. **Iterative Over Perfect** - Refine through feedback, not one-shot
5. **Realistic Over Ambitious** - Achievable goals given capacity
6. **Systems Over One-Time** - Build reusable queries and templates
7. **AI as Partner** - Systematic analysis, not just writing assistance

---

## Common Issues

**"No issues found"**
→ Check date range, verify query syntax

**"Too many issues"**
→ Use active-work query (not all-activity)

**"Generic achievements"**
→ Add specific Jira issues and metrics

**"Section score too low"**
→ Follow Phase 8 Q&A to build content

**"Goals too ambitious"**
→ Scale back to realistic capacity

---

## For Team Use

**To share this system**:
1. Zip `perf-writer/` directory
2. Share with teammate
3. They install cursorrules.md
4. They run `/perf-writer --init`

**Your reflection data stays private** in `../reflections/`

---

## Next Steps

- **First time?** Read `methodology.md`
- **Ready to start?** Run `/perf-writer --init`
- **Need help?** See `cursorrules.md` for command reference
- **For reference?** See `../reflections/fy26-q1q2/` (complete example)

---

## Document Metadata
- **Version**: 1.0 (Simplified)
- **Created**: 2025-11-21
- **System Files**: 8 (down from 48)
- **Focus**: Practical usability
- **Tested**: Q2FY26 reflection (100/100)
