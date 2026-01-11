Generate a comprehensive merge review document for the latest merge or specified commit range.

## Instructions

Analyze the git diff and generate a review document saved to `auto_documentation/merge_<number>.md`.

First, determine what to analyze:
1. If a PR number or commit range is provided in the argument: $ARGUMENTS
2. Otherwise, compare the current branch to main/development

Get the diff using:
```bash
git log --oneline -10  # See recent commits
git diff <base>..<head>  # Get the actual diff
```

## Required Sections

### 1. Summary
Brief overview of what these changes accomplish.

### 2. New Functions & APIs
List all new functions, methods, or APIs introduced:
- Function signature
- Purpose
- Parameters and return types
- Usage examples if complex

### 3. Library Usage
Document any new libraries or library functions being used:
- Library name and version
- Functions/methods used from it
- Why they're being used
- Link to documentation if helpful

### 4. Overall Changes
Categorize changes:
- **New Features**: New functionality added
- **Bug Fixes**: Issues resolved
- **Refactoring**: Code improvements without behavior change
- **Configuration**: Build, CI/CD, or config changes
- **Documentation**: Docs updates

### 5. Good Practices Noted
Highlight positive patterns:
- Clean code examples
- Good error handling
- Proper typing
- Well-structured tests
- Security considerations

### 6. Anti-Patterns Avoided
Document anti-patterns that were correctly avoided or fixed:
- What the anti-pattern would have been
- How the code avoids it
- Why this matters

### 7. Potential Improvements
List actionable suggestions for future work. Format each as:

**Title**: [Short descriptive title]
- **Priority**: Low / Medium / High
- **Type**: Refactoring / Performance / Testing / Documentation / Security
- **Description**: What could be improved
- **Rationale**: Why this would help

### 8. Files Changed
List all modified files with one-line descriptions.

---

## Output

Save the document to: `auto_documentation/merge_<number>.md`

Use the PR number if available, otherwise use the short commit hash or timestamp.

Example filename: `merge_42.md` or `merge_abc1234.md`
