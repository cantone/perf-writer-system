# Perf-Writer System Structure

**Date**: 2025-11-22  
**Status**: COMPLETE  
**Location**: `/projects/perf-writer-system`

## System Architecture

```
/projects/perf-writer-system/     [THE SYSTEM - Shareable]
├── README.md                     Quick start guide
├── methodology.md                10-phase process (355 lines)
├── cursorrules.md                Cursor integration
├── config-template.yaml          User configuration
├── STRUCTURE.md                  This file
├── templates/
│   └── jira-query.jql           JQL query template
├── reference/
│   ├── guiding-principles.md    Cisco Guiding Principles
│   └── framework-q2fy26.md      Q2FY26 framework
└── scripts/
    └── setup-new-cycle.sh       New cycle automation

/docs/reflections/               [YOUR DATA - Private]
├── 00-INDEX.md                  Overview of all cycles
├── fy25-q3q4/                   Past cycle (3 files)
├── fy26-q1q2/                   Current cycle (7 files)
└── [future cycles...]           
```

## Key Benefits

1. **Clean Separation**: System vs Data completely isolated
2. **Easy Sharing**: `zip -r perf-writer.zip /projects/perf-writer-system`
3. **Logical Organization**: Templates, reference docs, and scripts grouped
4. **Consistent Pattern**: Follows capturebox project conventions
5. **Simple Structure**: 8 files, 3 subdirectories, flat where possible

## Usage Patterns

### To Share the System
```bash
cd /Users/caantone/Documents/Cisco/capturebox
zip -r perf-writer-system.zip projects/perf-writer-system/
# Share perf-writer-system.zip with colleagues
```

### To Start New Cycle
```bash
# Option 1: Use the script
cd /Users/caantone/Documents/Cisco/capturebox
./projects/perf-writer-system/scripts/setup-new-cycle.sh fy26-q3q4 2026-02-01 2026-07-31

# Option 2: Use /perf-writer command
/perf-writer --init
```

### To Find Your Work
- System files: `/projects/perf-writer-system/`
- Your reflections: `/docs/reflections/{period}/`
- Current cycle: `/docs/reflections/fy26-q1q2/`

## File Purposes

| File | Purpose | Lines |
|------|---------|-------|
| README.md | Quick start and overview | 253 |
| methodology.md | 10-phase detailed process | 355 |
| cursorrules.md | Cursor AI integration | 371 |
| config-template.yaml | User configuration | 116 |
| templates/jira-query.jql | JQL template | 11 |
| reference/guiding-principles.md | Cisco principles | 144 |
| reference/framework-q2fy26.md | Current framework | 160 |
| scripts/setup-new-cycle.sh | Automation | 115 |

## Integration with Cursor

1. Add cursorrules addon to workspace:
   ```bash
   cat /Users/caantone/Documents/Cisco/capturebox/.cursorrules-perf-writer-addon >> /Users/caantone/Documents/Cisco/capturebox/.cursorrules
   ```

2. Use `/perf-writer` commands in Cursor

## Migration Complete

- Old location: `/docs/perf-writer/` (can be deleted)
- Legacy files: `/docs/caantone-Q1Q2FY26-reflection/` (archived)
- New system: `/projects/perf-writer-system/` (ready to use)

---

**System is now organized for maximum shareability, understandability, and efficiency.**
