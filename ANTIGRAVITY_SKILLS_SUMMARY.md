# Antigravity Skills Summary

**Repository:** https://github.com/obra/superpowers.git  
**Date Analyzed:** January 17, 2026  
**Location:** C:\Users\AlexS\.gemini\antigravity\scratch\skills master

---

## What is Superpowers?

Superpowers is a complete software development workflow system for AI coding agents. It provides a structured, professional approach to software development through composable "skills" that guide agents through best practices from initial brainstorming to final deployment.

The system is designed to prevent common AI coding pitfalls by enforcing systematic processes rather than ad-hoc approaches.

---

## Core Philosophy

The Superpowers framework is built on four key principles:

1. **Test-Driven Development** - Write tests first, always
2. **Systematic over ad-hoc** - Process over guessing
3. **Complexity reduction** - Simplicity as primary goal
4. **Evidence over claims** - Verify before declaring success

---

## The Complete Workflow

Superpowers implements a 7-stage development workflow that activates automatically:

### 1. **Brainstorming** 
- Activates before writing any code
- Refines rough ideas through Socratic questioning
- Explores 2-3 alternative approaches with trade-offs
- Presents design in digestible sections (200-300 words) for validation
- Saves validated design document to `docs/plans/`

### 2. **Using Git Worktrees**
- Activates after design approval
- Creates isolated workspace on new branch
- Runs project setup and verification
- Ensures clean test baseline before starting work

### 3. **Writing Plans**
- Activates with approved design
- Breaks work into bite-sized tasks (2-5 minutes each)
- Every task includes exact file paths, complete code, and verification steps
- Plans are detailed enough for "an enthusiastic junior engineer with poor taste"

### 4. **Subagent-Driven Development** or **Executing Plans**
- Dispatches fresh subagent per task with two-stage review:
  - Stage 1: Spec compliance check
  - Stage 2: Code quality review
- Alternative: Batch execution with human checkpoints
- Enables autonomous work for hours at a time

### 5. **Test-Driven Development**
- Enforces RED-GREEN-REFACTOR cycle:
  - **RED**: Write failing test
  - **Verify RED**: Watch it fail correctly
  - **GREEN**: Write minimal code to pass
  - **Verify GREEN**: Watch it pass
  - **REFACTOR**: Clean up while staying green
- **Iron Law**: NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST
- Deletes any code written before tests

### 6. **Requesting Code Review**
- Activates between tasks
- Reviews work against the plan
- Reports issues by severity
- Critical issues block progress

### 7. **Finishing a Development Branch**
- Activates when all tasks complete
- Verifies all tests pass
- Presents options: merge, PR, keep, or discard
- Cleans up worktree

---

## Complete Skills Library

### 🧪 Testing Skills

#### **test-driven-development**
- **Purpose**: Enforce proper TDD methodology for all implementation work
- **Key Features**:
  - Strict RED-GREEN-REFACTOR cycle enforcement
  - Mandatory test failure verification before implementation
  - Comprehensive anti-patterns reference
  - Detailed rationalization detection (catches excuses like "I'll test after")
  - Integration with debugging workflows
- **When Used**: Before implementing any feature, bugfix, or refactoring
- **Iron Law**: Delete any production code written before tests

### 🐛 Debugging Skills

#### **systematic-debugging**
- **Purpose**: 4-phase root cause analysis process
- **Key Features**:
  - Root-cause tracing techniques
  - Defense-in-depth strategies
  - Condition-based waiting patterns
  - Systematic over guessing approach
- **When Used**: When bugs are found or unexpected behavior occurs

#### **verification-before-completion**
- **Purpose**: Ensure fixes actually work before declaring success
- **Key Features**:
  - Evidence-based verification
  - Prevents premature completion claims
  - Systematic validation checklist
- **When Used**: After implementing any fix or feature

### 🤝 Collaboration Skills

#### **brainstorming**
- **Purpose**: Socratic design refinement before implementation
- **Key Features**:
  - One question at a time approach
  - Multiple choice questions preferred
  - 2-3 alternative approaches with trade-offs
  - Incremental design validation (200-300 word sections)
  - YAGNI ruthlessly applied
- **When Used**: Before any creative work, feature creation, or behavior modification

#### **writing-plans**
- **Purpose**: Create detailed, actionable implementation plans
- **Key Features**:
  - Tasks broken into 2-5 minute chunks
  - Exact file paths and complete code specified
  - Verification steps for each task
  - Clear enough for junior developers to follow
- **When Used**: After design approval, before implementation

#### **executing-plans**
- **Purpose**: Batch execution with human checkpoints
- **Key Features**:
  - Structured batch processing
  - Regular checkpoint validation
  - Progress tracking
- **When Used**: Alternative to subagent-driven development for more controlled execution

#### **dispatching-parallel-agents**
- **Purpose**: Concurrent subagent workflows
- **Key Features**:
  - Parallel task execution
  - Coordination between multiple agents
  - Efficient resource utilization
- **When Used**: When tasks can be parallelized

#### **requesting-code-review**
- **Purpose**: Pre-review checklist and self-review
- **Key Features**:
  - Systematic review against plan
  - Severity-based issue reporting
  - Critical issue blocking
- **When Used**: Between implementation tasks

#### **receiving-code-review**
- **Purpose**: Structured approach to responding to feedback
- **Key Features**:
  - Systematic feedback processing
  - Prioritized response handling
- **When Used**: When receiving review feedback

#### **using-git-worktrees**
- **Purpose**: Parallel development branches without workspace conflicts
- **Key Features**:
  - Isolated workspace creation
  - Clean baseline verification
  - Branch management
- **When Used**: After design approval, before implementation

#### **finishing-a-development-branch**
- **Purpose**: Merge/PR decision workflow and cleanup
- **Key Features**:
  - Test verification
  - Multiple completion options (merge, PR, keep, discard)
  - Worktree cleanup
- **When Used**: When all planned tasks are complete

#### **subagent-driven-development**
- **Purpose**: Fast iteration with two-stage review
- **Key Features**:
  - Fresh subagent per task (no context contamination)
  - Stage 1: Spec compliance check
  - Stage 2: Code quality review
  - Autonomous multi-hour execution capability
- **When Used**: Primary implementation workflow for executing plans

### 📚 Meta Skills

#### **writing-skills**
- **Purpose**: Create new skills following best practices
- **Key Features**:
  - Skill structure templates
  - Testing methodology for skills
  - Documentation standards
- **When Used**: When extending the Superpowers framework

#### **using-superpowers**
- **Purpose**: Introduction to the skills system
- **Key Features**:
  - Overview of the framework
  - How skills activate and interact
  - Getting started guide
- **When Used**: First-time setup and onboarding

---

## How Skills Work

### Skill Structure

Each skill is a folder containing:
- **SKILL.md** (required): Main instruction file with:
  - YAML frontmatter (name, description)
  - Detailed markdown instructions
  - Process steps and guidelines
  - Examples and anti-patterns

More complex skills may include:
- **scripts/**: Helper scripts and utilities
- **examples/**: Reference implementations
- **resources/**: Templates and additional assets

### Automatic Activation

Skills activate automatically based on context:
- Agents check for relevant skills before any task
- Skills are mandatory workflows, not suggestions
- No manual invocation needed - the system knows when to use each skill

### Skill Format

```yaml
---
name: skill-name
description: "When and why to use this skill"
---

# Skill Title

## Overview
[What this skill does]

## The Process
[Step-by-step instructions]

## Key Principles
[Core guidelines]
```

---

## Key Differentiators

### What Makes Superpowers Unique

1. **Enforced Discipline**: Skills are mandatory workflows, not optional suggestions
2. **Test-First Absolutism**: No exceptions to TDD - code written before tests is deleted
3. **Systematic Processes**: Every phase has a defined process (brainstorming, planning, execution, review)
4. **Subagent Architecture**: Fresh agents per task prevent context contamination
5. **Evidence-Based**: Must verify failures and successes, not just claim them
6. **YAGNI Enforcement**: Ruthlessly removes unnecessary features from designs
7. **Incremental Validation**: Designs and implementations validated in small chunks

### Common Pitfalls Prevented

- **Ad-hoc development**: Replaced with systematic workflows
- **Tests after implementation**: Strictly forbidden - tests must fail first
- **Over-engineering**: YAGNI principle enforced in design phase
- **Context contamination**: Fresh subagents prevent accumulated assumptions
- **Unverified fixes**: Must prove tests fail before and pass after
- **Scope creep**: Plans broken into 2-5 minute tasks with clear boundaries

---

## Integration with Antigravity

Antigravity can leverage these Superpowers skills to:

1. **Improve Code Quality**: Enforce TDD and systematic debugging
2. **Better Project Planning**: Use brainstorming and planning workflows
3. **Autonomous Execution**: Leverage subagent-driven development for longer autonomous work sessions
4. **Structured Reviews**: Systematic code review processes
5. **Professional Workflows**: Git worktrees, proper branching, clean merges

### Recommended Adoption Strategy

1. **Start with TDD**: Adopt test-driven-development skill immediately
2. **Add Brainstorming**: Use before any new feature work
3. **Implement Planning**: Break work into systematic plans
4. **Enable Subagents**: For complex multi-task projects
5. **Full Workflow**: Complete 7-stage workflow for professional projects

---

## Technical Details

### Installation Methods

**Claude Code (Plugin Marketplace)**:
```bash
/plugin marketplace add obra/superpowers-marketplace
/plugin install superpowers@superpowers-marketplace
```

**Codex/OpenCode**:
Fetch and follow instructions from repository INSTALL.md files

### Repository Structure

```
superpowers/
├── skills/              # 14 skill modules
│   ├── brainstorming/
│   ├── test-driven-development/
│   ├── systematic-debugging/
│   ├── subagent-driven-development/
│   └── ... (10 more)
├── agents/              # Agent configurations
├── commands/            # Command definitions
├── docs/                # Documentation
├── hooks/               # Git hooks
├── lib/                 # Shared libraries
└── tests/               # Test suite
```

### Skill Count: 14 Total Skills

**Testing**: 1 skill  
**Debugging**: 2 skills  
**Collaboration**: 9 skills  
**Meta**: 2 skills

---

## Philosophy in Practice

### The "Iron Law" of TDD

```
NO PRODUCTION CODE WITHOUT A FAILING TEST FIRST
```

If you write code before the test:
1. Delete it (no keeping as "reference")
2. Don't look at it
3. Implement fresh from tests
4. Period. No exceptions.

### Why Order Matters

**Tests-after answer**: "What does this do?"  
**Tests-first answer**: "What should this do?"

Tests written after code are biased by implementation. You test what you built, not what's required.

### Common Rationalizations Addressed

The framework explicitly counters 15+ common excuses for skipping TDD:
- "Too simple to test" → Simple code breaks. Test takes 30 seconds.
- "I'll test after" → Tests passing immediately prove nothing.
- "Already manually tested" → Ad-hoc ≠ systematic. No record, can't re-run.
- "Deleting X hours is wasteful" → Sunk cost fallacy. Keeping unverified code is technical debt.
- "TDD is dogmatic" → TDD IS pragmatic - finds bugs before commit.

---

## Real-World Benefits

### Autonomous Work Sessions

With Superpowers, Claude can work autonomously for **2+ hours** without deviating from the plan, because:
- Plans are detailed enough for "junior engineers"
- Each task has clear verification steps
- Subagents prevent context drift
- Reviews catch deviations early

### Quality Assurance

Every line of production code:
- Has a test that failed first
- Was implemented minimally
- Passed all existing tests
- Was reviewed against the plan
- Has evidence of correctness

### Reduced Debugging Time

- Bugs caught by tests before commit
- Systematic debugging when issues arise
- Verification prevents false fixes
- Regression prevention built-in

---

## Comparison to Standard AI Coding

| Aspect | Standard AI Coding | With Superpowers |
|--------|-------------------|------------------|
| **Planning** | Ad-hoc or minimal | Structured brainstorming + detailed plans |
| **Testing** | Optional, often after | Mandatory, always first |
| **Verification** | Claims success | Proves success with evidence |
| **Scope** | Often over-engineers | YAGNI enforced |
| **Autonomy** | Minutes before drift | Hours of focused work |
| **Code Review** | Manual or skipped | Systematic, severity-based |
| **Debugging** | Trial and error | 4-phase systematic process |
| **Branching** | Simple git branches | Isolated worktrees |

---

## Learning from Superpowers

### Key Takeaways for Antigravity

1. **Enforce, Don't Suggest**: Make best practices mandatory, not optional
2. **Verify Everything**: Claims without evidence are worthless
3. **Break Down Work**: 2-5 minute tasks prevent overwhelm and drift
4. **Fresh Context**: Subagents prevent accumulated assumptions
5. **Test First, Always**: No exceptions - delete code written before tests
6. **Systematic Processes**: Every phase needs a defined workflow
7. **Incremental Validation**: Small chunks validated frequently

### Potential Antigravity Enhancements

Based on Superpowers, Antigravity could add:

1. **Mandatory TDD Mode**: Setting that enforces test-first development
2. **Brainstorming Workflow**: Structured design refinement before coding
3. **Plan-Based Execution**: Break user requests into systematic plans
4. **Subagent Spawning**: Fresh agents for isolated tasks
5. **Evidence Tracking**: Require proof of test failures/successes
6. **YAGNI Enforcement**: Automatic complexity reduction in designs
7. **Systematic Debugging**: 4-phase process for bug investigation

---

## Conclusion

Superpowers represents a **professional software engineering workflow** translated into AI agent instructions. It's not just a collection of tips - it's a complete methodology that enforces discipline, quality, and systematic thinking.

The framework's strength lies in its **absolutism**: no exceptions to TDD, no skipping verification, no ad-hoc approaches. This rigidity prevents the gradual degradation of code quality that often happens when "just this once" becomes standard practice.

For Antigravity, adopting Superpowers principles means:
- Higher code quality through enforced TDD
- Better project outcomes through systematic planning
- Longer autonomous work sessions through structured workflows
- Fewer bugs through evidence-based verification
- More maintainable code through simplicity enforcement

**The core insight**: AI agents, like human developers, benefit from **mandatory processes** that prevent shortcuts and enforce best practices. Superpowers provides those processes in a comprehensive, battle-tested framework.

---

## Resources

- **Repository**: https://github.com/obra/superpowers
- **Blog Post**: https://blog.fsck.com/2025/10/09/superpowers/
- **Issues**: https://github.com/obra/superpowers/issues
- **Marketplace**: https://github.com/obra/superpowers-marketplace
- **License**: MIT

---

*Summary created: January 17, 2026*  
*Analyzed by: Antigravity AI Assistant*  
*Repository cloned to: C:\Users\AlexS\.gemini\antigravity\scratch\skills master*
