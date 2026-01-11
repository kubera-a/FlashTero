# Project Status

Last updated: 2025-01-11

## Current State

### Branches
- `main` - Production branch
- `development` - Integration branch (current)
- `feature/docs` - Merged to development

### Completed
1. **Documentation** (merged to development)
   - README.md - Project overview
   - docs/ARCHITECTURE.md - System design
   - docs/FLASHCARD-RULES.md - SuperMemo 20 rules reference
   - docs/ROADMAP.md - Planned features

2. **Project Setup** (in progress, uncommitted on development)
   - package.json - npm configuration
   - tsconfig.json - TypeScript configuration
   - Directory structure:
     ```
     src/modules/
     src/services/llm/
     src/services/anki/
     src/services/storage/
     src/types/
     src/utils/
     addon/content/
     addon/locale/en-US/
     ```

## Next Steps

### 1. Complete Project Setup
- Create addon/manifest.json
- Create addon/bootstrap.js (plugin entry point)
- Run `npm install`
- Verify plugin loads in Zotero 7

### 2. Type Definitions
- src/types/flashcard.ts
- src/types/annotation.ts
- src/types/llm.ts

### 3. LLM Provider Layer
- src/services/llm/LLMProvider.ts (abstract)
- src/services/llm/ClaudeProvider.ts
- src/services/llm/OpenAIProvider.ts

### 4. Core Modules
- src/modules/promptBuilder.ts
- src/modules/contextExtractor.ts
- src/modules/flashcardGenerator.ts
- src/modules/annotationObserver.ts

### 5. Anki Integration
- src/services/anki/AnkiConnectClient.ts

## Notes

- Install gh CLI for issue tracking: `brew install gh`
- Branch naming: `feature/<issue-number>-<description>`
- Merge reviews only trigger on true merges (not fast-forwards)
- Manual review: `/merge-review`
