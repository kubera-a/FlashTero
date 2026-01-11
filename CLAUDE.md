# FlashTero Project Guidelines

## Project Overview

<!-- TODO: Add project description -->
FlashTero is a [describe your project here].

## Tech Stack

<!-- TODO: Update with actual tech stack -->
- Language:
- Framework:
- Database:
- Testing:

## Common Commands

<!-- TODO: Update with actual commands -->
```bash
# Development
npm run dev          # Start development server
npm run build        # Build for production

# Testing
npm test             # Run tests
npm run test:watch   # Run tests in watch mode
npm run test:coverage # Run tests with coverage

# Code Quality
npm run lint         # Run linter
npm run format       # Format code
npm run typecheck    # Run type checking
```

## Project Structure

<!-- TODO: Update with actual structure -->
```
src/
├── components/      # UI components
├── lib/             # Utility functions and shared logic
├── services/        # API and external service integrations
├── types/           # Type definitions
└── tests/           # Test files
```

---

## Software Engineering Practices

### Code Quality

- Write clean, readable, self-documenting code
- Follow the Single Responsibility Principle - each function/module should do one thing well
- Keep functions small and focused (ideally under 30 lines)
- Use meaningful variable and function names that describe intent
- Avoid magic numbers and strings - use named constants
- Don't repeat yourself (DRY) - but don't over-abstract prematurely either

### Error Handling

- Handle errors gracefully with informative messages
- Never swallow exceptions silently
- Use typed errors when possible
- Validate inputs at system boundaries (user input, API responses, file I/O)
- Fail fast and fail loudly during development

### Testing

- Write tests for new functionality
- Follow the testing pyramid: many unit tests, fewer integration tests, minimal e2e tests
- Test behavior, not implementation details
- Use descriptive test names that explain the expected behavior
- Keep tests independent and deterministic

### Security

- Never commit secrets, API keys, or credentials
- Sanitize and validate all user inputs
- Use parameterized queries for database operations
- Follow the principle of least privilege
- Keep dependencies updated and audit for vulnerabilities

### Git Practices

- Write clear, descriptive commit messages
- Keep commits atomic and focused on a single change
- Use conventional commit format: `type(scope): description`
  - Types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`
- Create feature branches for new work
- Keep PRs small and reviewable (under 400 lines when possible)

### Documentation

- Document the "why", not the "what" - code shows what, comments explain why
- Keep README up to date with setup instructions
- Document public APIs and complex business logic
- Update documentation when changing behavior

### Performance

- Don't optimize prematurely - measure first
- Be mindful of algorithmic complexity
- Consider memory usage for large data sets
- Use appropriate data structures for the task

### Code Review Checklist

When reviewing or writing code, verify:
- [ ] Code is readable and self-explanatory
- [ ] No security vulnerabilities introduced
- [ ] Error cases are handled appropriately
- [ ] Tests cover the changes
- [ ] No unnecessary complexity added
- [ ] Dependencies are justified and minimal

---

## Claude-Specific Instructions

### Coding Style

- Match the existing code style in the project
- Prefer explicit over implicit
- Add types/type hints where the language supports them
- Use early returns to reduce nesting

### When Making Changes

- Read existing code before modifying
- Make minimal, focused changes
- Don't refactor unrelated code
- Preserve existing patterns unless explicitly asked to change them
- Run tests after changes

### What to Avoid

- Don't add features that weren't requested
- Don't add speculative code for future requirements
- Don't over-engineer solutions
- Don't add comments that just repeat what the code does
- Don't introduce new dependencies without good reason

---

## Merge Review Documentation

This project uses automated merge review documentation to help reviewers understand changes quickly.

### How It Works

When code is merged to `main` or `development`, a comprehensive review document is generated in `auto_documentation/merge_<id>.md` containing:

1. **Summary** - What the merge accomplishes
2. **New Functions & APIs** - All new functions with signatures and purposes
3. **Library Usage** - New libraries and functions used
4. **Overall Changes** - Categorized (features, fixes, refactoring, config)
5. **Good Practices Noted** - Positive patterns to highlight
6. **Anti-Patterns Avoided** - What was done correctly
7. **Potential Improvements** - Future refactoring/enhancement suggestions with priority
8. **Files Changed** - List with brief descriptions

### Three Ways to Generate Reviews

1. **GitHub Actions** (automatic) - Runs on PR merge to main/development
2. **Local Git Hook** (automatic) - Runs after `git merge` or `git pull`
3. **Manual Command** - Run `claude /merge-review` anytime

### Setup

Run once after cloning:
```bash
./scripts/setup-hooks.sh
```

This configures Git to use the project's hooks from `.githooks/`.
