# Architecture Overview

This document describes the system architecture and design decisions for FlashTero.

## System Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                           ZOTERO 7                                  │
│  ┌─────────────────────────────────────────────────────────────┐   │
│  │                      FlashTero Plugin                        │   │
│  │                                                              │   │
│  │  ┌──────────────┐    ┌──────────────┐    ┌──────────────┐  │   │
│  │  │  Annotation  │───▶│  Flashcard   │───▶│   Storage    │  │   │
│  │  │   Observer   │    │  Generator   │    │    Layer     │  │   │
│  │  └──────────────┘    └──────────────┘    └──────────────┘  │   │
│  │         │                   │                   │          │   │
│  │         │                   │                   ▼          │   │
│  │         │                   │            ┌──────────────┐  │   │
│  │         │                   │            │ Zotero Notes │  │   │
│  │         │                   │            └──────────────┘  │   │
│  │         │                   ▼                              │   │
│  │         │            ┌──────────────┐                      │   │
│  │         │            │   Context    │                      │   │
│  │         │            │  Extractor   │                      │   │
│  │         │            └──────────────┘                      │   │
│  │         │                   │                              │   │
│  │         ▼                   ▼                              │   │
│  │  ┌─────────────────────────────────────┐                   │   │
│  │  │          Prompt Builder             │                   │   │
│  │  │     (SuperMemo 20 Rules)           │                   │   │
│  │  └─────────────────────────────────────┘                   │   │
│  │                      │                                     │   │
│  │                      ▼                                     │   │
│  │  ┌─────────────────────────────────────┐                   │   │
│  │  │         LLM Provider Layer          │                   │   │
│  │  │  ┌────────┐ ┌────────┐ ┌────────┐  │                   │   │
│  │  │  │ Claude │ │ OpenAI │ │ Ollama │  │                   │   │
│  │  │  └────────┘ └────────┘ └────────┘  │                   │   │
│  │  └─────────────────────────────────────┘                   │   │
│  │                                                            │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                    │
└────────────────────────────────────────────────────────────────────┘
                                │
                                ▼
                    ┌─────────────────────┐
                    │    AnkiConnect      │
                    │  (localhost:8765)   │
                    └─────────────────────┘
                                │
                                ▼
                    ┌─────────────────────┐
                    │        ANKI         │
                    └─────────────────────┘
```

## Component Breakdown

### 1. Annotation Observer (`src/modules/annotationObserver.ts`)

**Purpose**: Listens for new PDF highlight annotations in Zotero.

**How it works**:
- Registers with `Zotero.Notifier.registerObserver()` to receive item events
- Filters events to only process:
  - Item type: `annotation`
  - Annotation type: `highlight` (not underline, note, or image)
  - Annotation color: matches configured trigger color
- Delegates to FlashcardGenerator when a matching highlight is detected

**Key APIs**:
```typescript
Zotero.Notifier.registerObserver(callback, ["item"], "flashtero")
Zotero.Notifier.unregisterObserver(notifierID)
```

### 2. Context Extractor (`src/modules/contextExtractor.ts`)

**Purpose**: Extracts surrounding text and metadata from the PDF.

**Extracts**:
- Surrounding paragraphs (before and after the highlight)
- Document title
- Authors
- Publication year
- Page number/label

**Data sources**:
- `Zotero.Fulltext.getItemContent()` for PDF text
- Parent item fields for bibliographic metadata

### 3. Prompt Builder (`src/modules/promptBuilder.ts`)

**Purpose**: Constructs LLM prompts that enforce SuperMemo's 20 rules.

**Key principles encoded**:
- **Rule 4 (Minimum Information)**: Each card tests ONE atomic fact
- **Rule 5 (Cloze Deletion)**: Use `{{c1::hidden}}` notation
- **Rules 9-10 (Avoid Sets/Lists)**: Never ask "list all X"
- **Rule 16 (Context Cues)**: Topic tags like `[Psychology] Question?`

**Output format**: JSON with `type`, `front`, `back`, `tags`

### 4. LLM Provider Layer (`src/services/llm/`)

**Purpose**: Abstracts LLM API calls behind a common interface.

**Design Pattern**: Abstract Factory

```typescript
abstract class LLMProvider {
  abstract generateFlashcard(request: LLMRequest): Promise<LLMResponse>;
  abstract validateConnection(): Promise<boolean>;
}
```

**Implementations**:
- `ClaudeProvider`: Anthropic API (recommended)
- `OpenAIProvider`: OpenAI API
- `OllamaProvider`: Local Ollama instance

**Factory**: `LLMFactory.getProvider()` returns configured provider with caching.

### 5. Flashcard Generator (`src/modules/flashcardGenerator.ts`)

**Purpose**: Orchestrates the entire flashcard creation process.

**Flow**:
1. Receive annotation from observer
2. Extract context via ContextExtractor
3. Build prompt via PromptBuilder
4. Call LLM via LLMProvider
5. Parse JSON response
6. Save to ZoteroNoteStorage
7. Export to Anki (if enabled)

### 6. Storage Layer (`src/services/storage/`)

**Current**: `ZoteroNoteStorage` - saves flashcards as Zotero child notes.

**Future**: `SQLiteStorage` - dedicated database for flashcard management.

**Interface**:
```typescript
interface StorageInterface {
  save(flashcard: Flashcard): Promise<string>;
  getByAnnotationKey(key: string): Promise<Flashcard | null>;
  getAll(): Promise<Flashcard[]>;
}
```

### 7. Anki Integration (`src/services/anki/`)

**Purpose**: Exports flashcards to Anki via AnkiConnect.

**AnkiConnect API** (localhost:8765):
- `createDeck`: Ensure target deck exists
- `addNote`: Add flashcard with fields and tags
- `findNotes`: Check for duplicates

**Supported note types**:
- `Basic`: Front/Back fields
- `Cloze`: Text with `{{c1::}}` markers

## Data Flow

```
1. User highlights text in PDF
        │
        ▼
2. Zotero.Notifier fires "item add" event
        │
        ▼
3. AnnotationObserver filters by type & color
        │
        ▼
4. ContextExtractor pulls surrounding text + metadata
        │
        ▼
5. PromptBuilder creates LLM prompt with 20 rules
        │
        ▼
6. LLMProvider calls API (Claude/OpenAI/Ollama)
        │
        ▼
7. FlashcardGenerator parses JSON response
        │
        ▼
8. ZoteroNoteStorage saves as child note
        │
        ▼
9. AnkiConnectClient exports to Anki (optional)
```

## Type Definitions

### Flashcard (`src/types/flashcard.ts`)

```typescript
interface Flashcard {
  id: string;
  type: "basic" | "cloze" | "reversed";
  front: string;
  back: string;
  clozeText?: string;
  tags: string[];
  sourceAnnotationKey: string;
  sourceItemKey: string;
  sourceTitle: string;
  pageNumber?: string;
  createdAt: Date;
  metadata: FlashcardMetadata;
}
```

### Annotation Colors

```typescript
const ZOTERO_COLORS = {
  YELLOW: "#ffd400",
  RED: "#ff6666",
  GREEN: "#5fb236",
  BLUE: "#2ea8e5",
  PURPLE: "#a28ae5",
  MAGENTA: "#e56eee",
  ORANGE: "#f19837",
  GREY: "#aaaaaa",
};
```

## Design Decisions

### 1. LLM Abstraction

**Why**: Users have different preferences and constraints (API costs, privacy, availability).

**Trade-off**: More code to maintain, but enables flexibility.

### 2. Zotero Notes for Storage

**Why**: Leverages Zotero's sync, doesn't require additional database setup.

**Future**: SQLite for advanced features (search, statistics, spaced repetition tracking).

### 3. Single Trigger Color (Initially)

**Why**: Simpler UX, clear mental model for users.

**Future**: Multiple colors mapping to different card types.

### 4. 20 Rules in System Prompt

**Why**: Consistent quality without per-card configuration.

**Trade-off**: Less flexibility, but better default behavior.

## Security Considerations

- API keys stored in Zotero preferences (encrypted by Zotero)
- No data sent to external services except chosen LLM provider
- Ollama option for fully local/private operation
