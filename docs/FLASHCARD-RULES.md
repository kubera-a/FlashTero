# Flashcard Rules (SuperMemo 20)

FlashTero generates flashcards following [SuperMemo's 20 Rules of Formulating Knowledge](https://www.supermemo.com/en/blog/twenty-rules-of-formulating-knowledge) by Piotr Wozniak. These rules are encoded into the LLM prompts to ensure high-quality, memorable cards.

## The 20 Rules

### Rule 1: Do Not Learn If You Do Not Understand

Comprehension must precede memorization. FlashTero extracts context to help the LLM understand the material before generating cards.

**Bad**: Memorizing "E=mc²" without understanding energy-mass equivalence.
**Good**: First learning what E, m, and c represent, then creating cards.

### Rule 2: Learn Before You Memorize

Build the overall picture before tackling individual facts.

**FlashTero approach**: Extracts surrounding paragraphs to provide context to the LLM.

### Rule 3: Build Upon the Basics

Start with foundational concepts. Complex ideas should build on simpler ones.

**Example**: Learn "What is DNA?" before "How does CRISPR edit DNA?"

### Rule 4: Stick to the Minimum Information Principle

**This is the most important rule.** Each card should test ONE atomic piece of information.

**Bad**:
```
Q: What are the properties of water?
A: Water is a polar molecule with hydrogen bonding,
   high specific heat, acts as a universal solvent...
```

**Good**:
```
Q: [Chemistry] What type of molecule is water?
A: Polar molecule

Q: [Chemistry] What type of bonding occurs between water molecules?
A: Hydrogen bonding
```

### Rule 5: Cloze Deletion Is Easy and Effective

Use fill-in-the-blank format for efficient learning.

**Example**:
```
The {{c1::mitochondria}} is the powerhouse of the cell.
```

FlashTero generates cloze cards when appropriate, using Anki's `{{c1::}}` notation.

### Rule 6: Use Imagery

Graphics enhance memory significantly.

**Future feature**: FlashTero will support image annotations.

### Rule 7: Use Mnemonic Techniques

Memory aids strengthen recall for difficult material.

**Example**: "My Very Eager Mother Just Served Us Nachos" for planets.

### Rule 8: Graphic Deletion Is as Good as Cloze Deletion

Like cloze, but for images—hide part of an image and ask to identify it.

**Future feature**: Image occlusion cards.

### Rule 9: Avoid Sets

Collections without order are extremely difficult to memorize.

**Bad**:
```
Q: What countries are in the EU?
A: [27 countries listed]
```

**Good**: Create individual cards for key members with context.

### Rule 10: Avoid Enumerations

Ordered lists are also challenging. Break them into smaller pieces.

**Bad**:
```
Q: List the steps of mitosis in order.
A: Prophase, Metaphase, Anaphase, Telophase
```

**Good**:
```
Q: [Biology] In mitosis, which phase comes after prophase?
A: Metaphase

Q: [Biology] In mitosis, which phase comes after metaphase?
A: Anaphase
```

### Rule 11: Combat Interference

Similar items cause confusion. Use examples and context to distinguish them.

**Problem**: Confusing "affect" and "effect"

**Solution**: Add context and examples:
```
Q: [Grammar] "The weather will ___ our plans" (affect/effect)
A: affect (verb - to influence)

Q: [Grammar] "The ___ of the storm was devastating" (affect/effect)
A: effect (noun - result)
```

### Rule 12: Optimize Wording

Keep questions and answers as concise as possible.

**Bad**:
```
Q: Can you tell me what the capital city of France is?
A: The capital city of France is Paris.
```

**Good**:
```
Q: [Geography] Capital of France?
A: Paris
```

### Rule 13: Refer to Other Memories

Connect new knowledge to existing knowledge.

**Example**:
```
Q: [Music] How does a minor key differ from major (emotionally)?
A: Minor sounds sad, major sounds happy
```

### Rule 14: Personalize and Provide Examples

Link material to your life and experiences.

**Example**:
```
Q: [Finance] What is compound interest?
A: Interest on interest (like your savings account growing)
```

### Rule 15: Rely on Emotional States

Emotions facilitate memory. Use vivid, emotionally resonant examples.

**Example**:
```
Q: [History] What made the Black Death so deadly?
A: Killed 30-60% of Europe's population (imagine 2 of every 3 people you know)
```

### Rule 16: Context Cues Simplify Wording

Use labels and categories as prefixes.

**Format FlashTero uses**:
```
Q: [Topic] Concise question?
A: Concise answer
```

**Example**:
```
Q: [Psychology] Neurotransmitter associated with reward?
A: Dopamine
```

### Rule 17: Redundancy Does Not Contradict Minimum Information

Multiple angles on the same fact strengthen learning.

**Example** (same fact, different angles):
```
Q: [Biology] What does the hippocampus do?
A: Forms new long-term memories

Q: [Biology] Which brain region is critical for forming new memories?
A: Hippocampus
```

### Rule 18: Provide Sources

Include references for verification and context.

FlashTero automatically includes:
- Document title
- Page number
- Authors

### Rule 19: Provide Date Stamping

Tag time-sensitive knowledge with dates.

**Example**:
```
Q: [Economics 2024] Current US Federal Reserve interest rate?
A: 5.25-5.50%
```

### Rule 20: Prioritize

Focus on knowledge that is most relevant and important.

**Tip**: Only highlight what you truly need to remember.

## How FlashTero Implements These Rules

### In the System Prompt

```
You are an expert flashcard creator following SuperMemo's 20 Rules.

KEY PRINCIPLES:
1. MINIMUM INFORMATION: Each card tests ONE atomic fact
2. CLOZE DELETION: Use {{c1::hidden}} notation when appropriate
3. AVOID SETS/LISTS: Never ask "list all X"
4. CONTEXT CUES: Use [Topic] prefixes
5. NO ORPHAN KNOWLEDGE: Cards connect to broader understanding
```

### In Card Generation

1. **Context extraction** provides Rules 1-2 (understanding before memorization)
2. **Prompt engineering** enforces Rules 4, 9-10, 12 (minimum info, no sets)
3. **Cloze detection** implements Rule 5
4. **Topic tags** implement Rule 16
5. **Source metadata** implements Rules 18-19

## Quality Indicators

A well-formed FlashTero card:

- Tests exactly ONE piece of knowledge
- Takes 2-5 seconds to answer
- Has a clear, unambiguous answer
- Includes topic context in brackets
- Links to source document

## Customization

While the 20 rules are enforced by default, you can adjust:

| Setting | Effect |
|---------|--------|
| Temperature (higher) | More creative, varied cards |
| Temperature (lower) | More consistent, predictable cards |

## Further Reading

- [Original 20 Rules Article](https://www.supermemo.com/en/blog/twenty-rules-of-formulating-knowledge)
- [20 Rules Wiki](https://supermemo.guru/wiki/20_rules_of_knowledge_formulation)
- [Effective Learning with Anki](https://www.juliancoleman.com/effective-learning-with-anki/)
