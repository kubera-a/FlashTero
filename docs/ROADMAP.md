# Roadmap & Future Features

This document outlines planned features and enhancements for FlashTero.

## Current Status (v1.0)

### Implemented
- [x] Single trigger color for flashcard creation
- [x] LLM-agnostic provider layer (Claude, OpenAI, Ollama)
- [x] SuperMemo 20 rules prompt engineering
- [x] Zotero note storage
- [x] AnkiConnect integration
- [x] Basic and Cloze card types
- [x] Context extraction from PDFs

## Planned Features

### v1.1 - Enhanced Color Support

**Color-to-Card-Type Mapping**

Map different highlight colors to different card types:

| Color | Card Type |
|-------|-----------|
| Yellow | Basic Q/A |
| Green | Cloze deletion |
| Blue | Definition |
| Red | Important concept |
| Purple | Quote/Citation |

**Implementation**:
```typescript
interface ColorMapping {
  color: string;        // Hex code
  cardType: FlashcardType;
  enabled: boolean;
  customPrompt?: string;
}
```

**UI**: Settings panel with color picker and card type dropdown for each color.

---

### v1.2 - Card Type Selection UI

**Interactive Card Type Dialog**

When a highlight is created, show a popup asking:
- What type of card to create?
- Any modifications to the generated card?

**Options**:
1. Basic (Q/A)
2. Cloze
3. Reversed (bidirectional)
4. Skip (don't create card)
5. Custom prompt

**UX Flow**:
```
User highlights text
       │
       ▼
 ┌──────────────────┐
 │ Create Flashcard │
 │                  │
 │ ○ Basic Q/A      │
 │ ○ Cloze          │
 │ ○ Reversed       │
 │ ○ Skip           │
 │                  │
 │ [Create] [Skip]  │
 └──────────────────┘
```

---

### v1.3 - SQLite Database Storage

**Dedicated Flashcard Database**

Replace/supplement Zotero notes with SQLite database for:
- Faster querying
- Full-text search
- Statistics tracking
- Spaced repetition metadata

**Database Schema**:
```sql
CREATE TABLE flashcards (
  id TEXT PRIMARY KEY,
  type TEXT NOT NULL,
  front TEXT NOT NULL,
  back TEXT,
  cloze_text TEXT,
  annotation_key TEXT NOT NULL,
  item_key TEXT NOT NULL,
  document_title TEXT,
  page_number TEXT,
  created_at DATETIME,
  synced_to_anki BOOLEAN,
  anki_note_id INTEGER,
  review_count INTEGER DEFAULT 0,
  last_reviewed DATETIME
);

CREATE TABLE card_tags (
  card_id TEXT,
  tag TEXT,
  FOREIGN KEY (card_id) REFERENCES flashcards(id)
);
```

**Location**: `[Zotero Profile]/flashtero/flashcards.sqlite`

**Features enabled**:
- Search flashcards by content
- View generation statistics
- Track sync status with Anki
- Export/import functionality

---

### v1.4 - Image Annotation Support

**Image-to-Flashcard Pipeline**

Process image annotations (area highlights) from PDFs:

1. User creates area highlight on diagram/figure
2. FlashTero extracts the image region
3. Vision LLM (GPT-4V, Claude 3) analyzes image
4. Generate image occlusion cards

**Card Types**:
- **Image Description**: "What does this diagram show?"
- **Image Occlusion**: Hide parts of image, ask to identify
- **Image + Text**: Combine image with text explanation

**Implementation**:
```typescript
interface ImageAnnotation {
  annotationType: "image";
  imageData: Uint8Array;
  position: { pageIndex: number; rects: number[][] };
}

interface ImageProcessor {
  extractImageRegion(pdf: Zotero.Item, position: Position): Promise<Uint8Array>;
  analyzeImage(imageData: Uint8Array, prompt: string): Promise<string>;
  generateOcclusionCard(imageData: Uint8Array): Promise<Flashcard>;
}
```

**Vision LLM Support**:
- Claude 3 Opus/Sonnet (vision-capable)
- GPT-4V / GPT-4o
- Local: LLaVA via Ollama

---

### v1.5 - Bulk Operations

**Batch Processing**

- Process all highlights in a document at once
- Review/edit cards before export
- Bulk export to Anki

**UI**:
```
Document: "Introduction to Psychology.pdf"
Highlights: 23 | Cards Generated: 0

[Generate All Cards]

┌─────────────────────────────────────────┐
│ □ Page 12: "Cognitive dissonance is..." │
│   Type: Basic | Preview | Edit | Skip   │
├─────────────────────────────────────────┤
│ □ Page 15: "The hippocampus plays..."   │
│   Type: Cloze | Preview | Edit | Skip   │
└─────────────────────────────────────────┘

[Export Selected to Anki]
```

---

### v1.6 - Spaced Repetition Analytics

**Learning Statistics Dashboard**

Track and display:
- Cards created per document
- Review schedule (from Anki)
- Retention rates
- Most difficult cards

**Integration with Anki**:
- Pull review statistics via AnkiConnect
- Show retention curves
- Suggest cards for review

---

### v2.0 - Cross-Platform Sync

**Cloud Sync for Flashcards**

Sync flashcards across devices:
- Integrate with Zotero sync
- Or dedicated cloud storage

**Considerations**:
- Privacy (encrypted sync)
- Conflict resolution
- Offline support

---

## Technical Debt

### Short-term
- [ ] Add unit tests
- [ ] Add integration tests
- [ ] Improve error handling
- [ ] Add retry logic for API calls

### Medium-term
- [ ] Performance optimization for large PDFs
- [ ] Memory management for long sessions
- [ ] Caching layer for LLM responses

### Long-term
- [ ] Plugin marketplace integration
- [ ] Internationalization (i18n)
- [ ] Accessibility improvements

---

## Contributing

Want to help implement these features? See [CONTRIBUTING.md](CONTRIBUTING.md).

Priority features we'd love help with:
1. Color-to-card-type mapping (v1.1)
2. SQLite storage layer (v1.3)
3. Image annotation support (v1.4)

---

## Feedback

Have feature requests or ideas? Open an issue on GitHub or join the discussion.
